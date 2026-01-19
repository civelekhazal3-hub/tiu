

# ============================================================
# ONLINE ALIŞVERİŞ UYGULAMASI - BACKEND SERVER
# Visual Studio Code'da server.py olarak kaydedin
# ============================================================

from fastapi import FastAPI, APIRouter, HTTPException, Depends, UploadFile, File, status
from fastapi.security import HTTPBearer, HTTPAuthorizationCredentials
from dotenv import load_dotenv
from starlette.middleware.cors import CORSMiddleware
from motor.motor_asyncio import AsyncIOMotorClient
import os
import logging
from pathlib import Path
from pydantic import BaseModel, Field, EmailStr, ConfigDict
from typing import List, Optional
import uuid
from datetime import datetime, timezone, timedelta
import jwt
import bcrypt
import base64
import smtplib
from email.mime.text import MIMEText
from email.mime.multipart import MIMEMultipart

ROOT_DIR = Path(__file__).parent
load_dotenv(ROOT_DIR / '.env')

# MongoDB connection
mongo_url = os.environ['MONGO_URL']
client = AsyncIOMotorClient(mongo_url)
db = client[os.environ['DB_NAME']]

# JWT Settings
JWT_SECRET = os.environ.get('JWT_SECRET', 'your-super-secret-key-change-in-production')
JWT_ALGORITHM = "HS256"
JWT_EXPIRATION_HOURS = 24

# Email Settings (SMTP)
SMTP_HOST = os.environ.get('SMTP_HOST', 'smtp.gmail.com')
SMTP_PORT = int(os.environ.get('SMTP_PORT', 587))
SMTP_USER = os.environ.get('SMTP_USER', '')
SMTP_PASSWORD = os.environ.get('SMTP_PASSWORD', '')
SMTP_FROM = os.environ.get('SMTP_FROM', '')

# Create the main app
app = FastAPI(title="Online Alışveriş API", version="1.0.0")

# Create a router with the /api prefix
api_router = APIRouter(prefix="/api")

# Security
security = HTTPBearer()

# Configure logging
logging.basicConfig(
    level=logging.INFO,
    format='%(asctime)s - %(name)s - %(levelname)s - %(message)s'
)
logger = logging.getLogger(__name__)

# ==================== EMAIL HELPER ====================

async def send_email(to_email: str, subject: str, body_html: str):
    """Email gönderme fonksiyonu"""
    if not SMTP_USER or not SMTP_PASSWORD:
        logger.warning("SMTP ayarları yapılmamış, email gönderilmedi")
        return False
    
    try:
        msg = MIMEMultipart('alternative')
        msg['Subject'] = subject
        msg['From'] = SMTP_FROM or SMTP_USER
        msg['To'] = to_email
        
        html_part = MIMEText(body_html, 'html', 'utf-8')
        msg.attach(html_part)
        
        with smtplib.SMTP(SMTP_HOST, SMTP_PORT) as server:
            server.starttls()
            server.login(SMTP_USER, SMTP_PASSWORD)
            server.sendmail(SMTP_FROM or SMTP_USER, to_email, msg.as_string())
        
        logger.info(f"Email gönderildi: {to_email}")
        return True
    except Exception as e:
        logger.error(f"Email gönderilemedi: {e}")
        return False

async def send_order_confirmation_email(user_email: str, user_name: str, order_id: str, tracking_number: str, total: float, items: list):
    """Sipariş onay emaili"""
    items_html = ""
    for item in items:
        items_html += f"<tr><td>{item['product_name']}</td><td>{item['quantity']}</td><td>{item['price']:.2f} TL</td></tr>"
    
    body = f"""
    <html>
    <body style="font-family: Arial, sans-serif; padding: 20px;">
        <h2 style="color: #2563eb;">Siparişiniz Alındı! 🎉</h2>
        <p>Merhaba <strong>{user_name}</strong>,</p>
        <p>Siparişiniz başarıyla oluşturuldu.</p>
        
        <div style="background: #f3f4f6; padding: 15px; border-radius: 8px; margin: 20px 0;">
            <p><strong>Sipariş No:</strong> {order_id[:8]}...</p>
            <p><strong>Takip No:</strong> {tracking_number}</p>
            <p><strong>Toplam:</strong> {total:.2f} TL</p>
        </div>
        
        <h3>Sipariş Detayları:</h3>
        <table style="width: 100%; border-collapse: collapse;">
            <tr style="background: #e5e7eb;">
                <th style="padding: 10px; text-align: left;">Ürün</th>
                <th style="padding: 10px;">Adet</th>
                <th style="padding: 10px;">Fiyat</th>
            </tr>
            {items_html}
        </table>
        
        <p style="margin-top: 20px;">Kargonuzu <strong>{tracking_number}</strong> numarası ile takip edebilirsiniz.</p>
        <p>Teşekkür ederiz! 🛒</p>
    </body>
    </html>
    """
    await send_email(user_email, f"Siparişiniz Alındı - {tracking_number}", body)

async def send_shipment_update_email(user_email: str, user_name: str, tracking_number: str, status: str, location: str):
    """Kargo durum güncelleme emaili"""
    status_emoji = {
        "Sipariş Alındı": "📦",
        "Hazırlanıyor": "📋",
        "Kargoya Verildi": "🚚",
        "Dağıtımda": "🏃",
        "Teslim Edildi": "✅"
    }
    emoji = status_emoji.get(status, "📦")
    
    body = f"""
    <html>
    <body style="font-family: Arial, sans-serif; padding: 20px;">
        <h2 style="color: #2563eb;">Kargo Durumu Güncellendi {emoji}</h2>
        <p>Merhaba <strong>{user_name}</strong>,</p>
        
        <div style="background: #f3f4f6; padding: 15px; border-radius: 8px; margin: 20px 0;">
            <p><strong>Takip No:</strong> {tracking_number}</p>
            <p><strong>Yeni Durum:</strong> {status}</p>
            <p><strong>Konum:</strong> {location or 'Güncelleniyor'}</p>
        </div>
        
        <p>İyi alışverişler! 🛍️</p>
    </body>
    </html>
    """
    await send_email(user_email, f"Kargo Durumu: {status} - {tracking_number}", body)

# ==================== MODELS ====================

# User Models
class UserCreate(BaseModel):
    email: EmailStr
    password: str
    full_name: str
    phone: Optional[str] = None

class UserLogin(BaseModel):
    email: EmailStr
    password: str

class UserProfile(BaseModel):
    model_config = ConfigDict(extra="ignore")
    id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    email: str
    full_name: str
    phone: Optional[str] = None
    profile_photo: Optional[str] = None
    address: Optional[str] = None
    created_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

class UserProfileUpdate(BaseModel):
    full_name: Optional[str] = None
    phone: Optional[str] = None
    address: Optional[str] = None

class ProfilePhotoUpdate(BaseModel):
    photo_base64: str

# Product Models
class Product(BaseModel):
    model_config = ConfigDict(extra="ignore")
    id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    name: str
    description: str
    price: float
    category: str
    image_url: Optional[str] = None
    stock: int = 0
    created_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

class ProductCreate(BaseModel):
    name: str
    description: str
    price: float
    category: str
    image_url: Optional[str] = None
    stock: int = 0

# Cart Models
class CartItem(BaseModel):
    product_id: str
    quantity: int = 1

class Cart(BaseModel):
    model_config = ConfigDict(extra="ignore")
    id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    user_id: str
    items: List[CartItem] = []
    is_gift: bool = False
    gift_recipient: Optional[str] = None
    gift_message: Optional[str] = None
    updated_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

class AddToCartRequest(BaseModel):
    product_id: str
    quantity: int = 1

class GiftCartRequest(BaseModel):
    recipient_user_id: str
    message: Optional[str] = None
    items: List[CartItem]

# Favorites Models
class Favorite(BaseModel):
    model_config = ConfigDict(extra="ignore")
    id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    user_id: str
    product_id: str
    added_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

# Order/Shipment Models
class OrderItem(BaseModel):
    product_id: str
    product_name: str
    quantity: int
    price: float

class Order(BaseModel):
    model_config = ConfigDict(extra="ignore")
    id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    user_id: str
    items: List[OrderItem]
    total_amount: float
    shipping_address: str
    status: str = "pending"
    tracking_number: Optional[str] = None
    created_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))
    updated_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

class OrderCreate(BaseModel):
    shipping_address: str
    is_gift_cart: bool = False

class ShipmentTracking(BaseModel):
    model_config = ConfigDict(extra="ignore")
    id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    order_id: str
    tracking_number: str
    carrier: str = "Kargo Firması"
    status: str = "Hazırlanıyor"
    status_history: List[dict] = []
    estimated_delivery: Optional[datetime] = None
    created_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

# Friend Request Models
class FriendRequest(BaseModel):
    model_config = ConfigDict(extra="ignore")
    id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    from_user_id: str
    to_user_id: str
    status: str = "pending"
    created_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

class FriendRequestCreate(BaseModel):
    to_user_id: str

class Friendship(BaseModel):
    model_config = ConfigDict(extra="ignore")
    id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    user1_id: str
    user2_id: str
    created_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

# Notification Models
class Notification(BaseModel):
    model_config = ConfigDict(extra="ignore")
    id: str = Field(default_factory=lambda: str(uuid.uuid4()))
    user_id: str
    title: str
    message: str
    type: str  # order, shipment, friend, system
    is_read: bool = False
    created_at: datetime = Field(default_factory=lambda: datetime.now(timezone.utc))

# ==================== AUTH HELPERS ====================

def hash_password(password: str) -> str:
    return bcrypt.hashpw(password.encode('utf-8'), bcrypt.gensalt()).decode('utf-8')

def verify_password(password: str, hashed: str) -> bool:
    return bcrypt.checkpw(password.encode('utf-8'), hashed.encode('utf-8'))

def create_token(user_id: str, email: str) -> str:
    payload = {
        "user_id": user_id,
        "email": email,
        "exp": datetime.now(timezone.utc) + timedelta(hours=JWT_EXPIRATION_HOURS)
    }
    return jwt.encode(payload, JWT_SECRET, algorithm=JWT_ALGORITHM)

async def get_current_user(credentials: HTTPAuthorizationCredentials = Depends(security)):
    try:
        token = credentials.credentials
        payload = jwt.decode(token, JWT_SECRET, algorithms=[JWT_ALGORITHM])
        user_id = payload.get("user_id")
        if not user_id:
            raise HTTPException(status_code=401, detail="Geçersiz token")
        
        user = await db.users.find_one({"id": user_id}, {"_id": 0, "password": 0})
        if not user:
            raise HTTPException(status_code=401, detail="Kullanıcı bulunamadı")
        return user
    except jwt.ExpiredSignatureError:
        raise HTTPException(status_code=401, detail="Token süresi dolmuş")
    except jwt.InvalidTokenError:
        raise HTTPException(status_code=401, detail="Geçersiz token")

# ==================== NOTIFICATION HELPER ====================

async def create_notification(user_id: str, title: str, message: str, notif_type: str):
    """Bildirim oluştur ve kaydet"""
    notification = {
        "id": str(uuid.uuid4()),
        "user_id": user_id,
        "title": title,
        "message": message,
        "type": notif_type,
        "is_read": False,
        "created_at": datetime.now(timezone.utc).isoformat()
    }
    await db.notifications.insert_one(notification)
    return notification

# ==================== AUTH ENDPOINTS ====================

@api_router.post("/auth/register", response_model=dict)
async def register(user_data: UserCreate):
    """Yeni kullanıcı kaydı"""
    existing = await db.users.find_one({"email": user_data.email})
    if existing:
        raise HTTPException(status_code=400, detail="Bu email zaten kayıtlı")
    
    user_id = str(uuid.uuid4())
    user_doc = {
        "id": user_id,
        "email": user_data.email,
        "password": hash_password(user_data.password),
        "full_name": user_data.full_name,
        "phone": user_data.phone,
        "profile_photo": None,
        "address": None,
        "created_at": datetime.now(timezone.utc).isoformat()
    }
    await db.users.insert_one(user_doc)
    
    # Create empty carts for user
    await db.carts.insert_one({
        "id": str(uuid.uuid4()),
        "user_id": user_id,
        "items": [],
        "is_gift": False,
        "updated_at": datetime.now(timezone.utc).isoformat()
    })
    await db.gift_carts.insert_one({
        "id": str(uuid.uuid4()),
        "user_id": user_id,
        "items": [],
        "is_gift": True,
        "gift_recipient": None,
        "gift_message": None,
        "updated_at": datetime.now(timezone.utc).isoformat()
    })
    
    # Hoşgeldin bildirimi
    await create_notification(user_id, "Hoş Geldiniz! 🎉", "Alışveriş uygulamasına hoş geldiniz!", "system")
    
    token = create_token(user_id, user_data.email)
    return {"message": "Kayıt başarılı", "token": token, "user_id": user_id}

@api_router.post("/auth/login", response_model=dict)
async def login(credentials: UserLogin):
    """Kullanıcı girişi"""
    user = await db.users.find_one({"email": credentials.email})
    if not user or not verify_password(credentials.password, user["password"]):
        raise HTTPException(status_code=401, detail="Email veya şifre hatalı")
    
    token = create_token(user["id"], user["email"])
    return {"message": "Giriş başarılı", "token": token, "user_id": user["id"]}

# ==================== PROFILE ENDPOINTS ====================

@api_router.get("/profile", response_model=dict)
async def get_profile(current_user: dict = Depends(get_current_user)):
    """Kullanıcı profilini getir"""
    return current_user

@api_router.put("/profile", response_model=dict)
async def update_profile(update_data: UserProfileUpdate, current_user: dict = Depends(get_current_user)):
    """Profil bilgilerini güncelle"""
    update_dict = {k: v for k, v in update_data.model_dump().items() if v is not None}
    if update_dict:
        await db.users.update_one(
            {"id": current_user["id"]},
            {"$set": update_dict}
        )
    updated_user = await db.users.find_one({"id": current_user["id"]}, {"_id": 0, "password": 0})
    return {"message": "Profil güncellendi", "user": updated_user}

@api_router.post("/profile/photo", response_model=dict)
async def update_profile_photo(photo_data: ProfilePhotoUpdate, current_user: dict = Depends(get_current_user)):
    """Profil fotoğrafını güncelle (base64)"""
    await db.users.update_one(
        {"id": current_user["id"]},
        {"$set": {"profile_photo": photo_data.photo_base64}}
    )
    return {"message": "Profil fotoğrafı güncellendi"}

@api_router.delete("/profile/photo", response_model=dict)
async def delete_profile_photo(current_user: dict = Depends(get_current_user)):
    """Profil fotoğrafını sil"""
    await db.users.update_one(
        {"id": current_user["id"]},
        {"$set": {"profile_photo": None}}
    )
    return {"message": "Profil fotoğrafı silindi"}

# ==================== NOTIFICATIONS ENDPOINTS ====================

@api_router.get("/notifications", response_model=List[dict])
async def get_notifications(current_user: dict = Depends(get_current_user)):
    """Bildirimleri listele"""
    notifications = await db.notifications.find(
        {"user_id": current_user["id"]},
        {"_id": 0}
    ).sort("created_at", -1).to_list(50)
    return notifications

@api_router.get("/notifications/unread-count", response_model=dict)
async def get_unread_count(current_user: dict = Depends(get_current_user)):
    """Okunmamış bildirim sayısı"""
    count = await db.notifications.count_documents({"user_id": current_user["id"], "is_read": False})
    return {"unread_count": count}

@api_router.put("/notifications/{notification_id}/read", response_model=dict)
async def mark_notification_read(notification_id: str, current_user: dict = Depends(get_current_user)):
    """Bildirimi okundu işaretle"""
    await db.notifications.update_one(
        {"id": notification_id, "user_id": current_user["id"]},
        {"$set": {"is_read": True}}
    )
    return {"message": "Bildirim okundu olarak işaretlendi"}

@api_router.put("/notifications/read-all", response_model=dict)
async def mark_all_notifications_read(current_user: dict = Depends(get_current_user)):
    """Tüm bildirimleri okundu işaretle"""
    await db.notifications.update_many(
        {"user_id": current_user["id"], "is_read": False},
        {"$set": {"is_read": True}}
    )
    return {"message": "Tüm bildirimler okundu olarak işaretlendi"}

# ==================== PRODUCTS ENDPOINTS ====================

@api_router.get("/products", response_model=List[dict])
async def get_products(category: Optional[str] = None, search: Optional[str] = None):
    """Ürünleri listele"""
    query = {}
    if category:
        query["category"] = category
    if search:
        query["name"] = {"$regex": search, "$options": "i"}
    
    products = await db.products.find(query, {"_id": 0}).to_list(100)
    return products

@api_router.get("/products/{product_id}", response_model=dict)
async def get_product(product_id: str):
    """Tek ürün detayı"""
    product = await db.products.find_one({"id": product_id}, {"_id": 0})
    if not product:
        raise HTTPException(status_code=404, detail="Ürün bulunamadı")
    return product

@api_router.post("/products", response_model=dict)
async def create_product(product_data: ProductCreate, current_user: dict = Depends(get_current_user)):
    """Yeni ürün ekle (Admin)"""
    product = Product(**product_data.model_dump())
    doc = product.model_dump()
    doc['created_at'] = doc['created_at'].isoformat()
    await db.products.insert_one(doc)
    return {"message": "Ürün eklendi", "product_id": product.id}

# ==================== CART ENDPOINTS ====================

@api_router.get("/cart", response_model=dict)
async def get_cart(current_user: dict = Depends(get_current_user)):
    """Normal sepeti getir"""
    cart = await db.carts.find_one({"user_id": current_user["id"], "is_gift": False}, {"_id": 0})
    if not cart:
        cart = {"items": [], "total": 0}
    
    total = 0
    items_with_details = []
    for item in cart.get("items", []):
        product = await db.products.find_one({"id": item["product_id"]}, {"_id": 0})
        if product:
            item_total = product["price"] * item["quantity"]
            total += item_total
            items_with_details.append({
                "product": product,
                "quantity": item["quantity"],
                "item_total": item_total
            })
    
    return {"items": items_with_details, "total": total}

@api_router.post("/cart/add", response_model=dict)
async def add_to_cart(request: AddToCartRequest, current_user: dict = Depends(get_current_user)):
    """Sepete ürün ekle"""
    product = await db.products.find_one({"id": request.product_id})
    if not product:
        raise HTTPException(status_code=404, detail="Ürün bulunamadı")
    
    cart = await db.carts.find_one({"user_id": current_user["id"], "is_gift": False})
    if not cart:
        cart = {
            "id": str(uuid.uuid4()),
            "user_id": current_user["id"],
            "items": [],
            "is_gift": False,
            "updated_at": datetime.now(timezone.utc).isoformat()
        }
        await db.carts.insert_one(cart)
    
    items = cart.get("items", [])
    found = False
    for item in items:
        if item["product_id"] == request.product_id:
            item["quantity"] += request.quantity
            found = True
            break
    
    if not found:
        items.append({"product_id": request.product_id, "quantity": request.quantity})
    
    await db.carts.update_one(
        {"user_id": current_user["id"], "is_gift": False},
        {"$set": {"items": items, "updated_at": datetime.now(timezone.utc).isoformat()}}
    )
    return {"message": "Ürün sepete eklendi"}

@api_router.put("/cart/update", response_model=dict)
async def update_cart_item(request: AddToCartRequest, current_user: dict = Depends(get_current_user)):
    """Sepetteki ürün miktarını güncelle"""
    cart = await db.carts.find_one({"user_id": current_user["id"], "is_gift": False})
    if not cart:
        raise HTTPException(status_code=404, detail="Sepet bulunamadı")
    
    items = cart.get("items", [])
    for item in items:
        if item["product_id"] == request.product_id:
            if request.quantity <= 0:
                items.remove(item)
            else:
                item["quantity"] = request.quantity
            break
    
    await db.carts.update_one(
        {"user_id": current_user["id"], "is_gift": False},
        {"$set": {"items": items, "updated_at": datetime.now(timezone.utc).isoformat()}}
    )
    return {"message": "Sepet güncellendi"}

@api_router.delete("/cart/{product_id}", response_model=dict)
async def remove_from_cart(product_id: str, current_user: dict = Depends(get_current_user)):
    """Sepetten ürün çıkar"""
    await db.carts.update_one(
        {"user_id": current_user["id"], "is_gift": False},
        {"$pull": {"items": {"product_id": product_id}}, "$set": {"updated_at": datetime.now(timezone.utc).isoformat()}}
    )
    return {"message": "Ürün sepetten çıkarıldı"}

@api_router.delete("/cart", response_model=dict)
async def clear_cart(current_user: dict = Depends(get_current_user)):
    """Sepeti temizle"""
    await db.carts.update_one(
        {"user_id": current_user["id"], "is_gift": False},
        {"$set": {"items": [], "updated_at": datetime.now(timezone.utc).isoformat()}}
    )
    return {"message": "Sepet temizlendi"}

# ==================== GIFT CART ENDPOINTS ====================

@api_router.get("/gift-cart", response_model=dict)
async def get_gift_cart(current_user: dict = Depends(get_current_user)):
    """Hediye sepetini getir"""
    cart = await db.gift_carts.find_one({"user_id": current_user["id"]}, {"_id": 0})
    if not cart:
        cart = {"items": [], "total": 0}
    
    total = 0
    items_with_details = []
    for item in cart.get("items", []):
        product = await db.products.find_one({"id": item["product_id"]}, {"_id": 0})
        if product:
            item_total = product["price"] * item["quantity"]
            total += item_total
            items_with_details.append({
                "product": product,
                "quantity": item["quantity"],
                "item_total": item_total
            })
    
    return {
        "items": items_with_details, 
        "total": total,
        "gift_recipient": cart.get("gift_recipient"),
        "gift_message": cart.get("gift_message")
    }

@api_router.post("/gift-cart/add", response_model=dict)
async def add_to_gift_cart(request: AddToCartRequest, current_user: dict = Depends(get_current_user)):
    """Hediye sepetine ürün ekle"""
    product = await db.products.find_one({"id": request.product_id})
    if not product:
        raise HTTPException(status_code=404, detail="Ürün bulunamadı")
    
    cart = await db.gift_carts.find_one({"user_id": current_user["id"]})
    if not cart:
        cart = {
            "id": str(uuid.uuid4()),
            "user_id": current_user["id"],
            "items": [],
            "is_gift": True,
            "gift_recipient": None,
            "gift_message": None,
            "updated_at": datetime.now(timezone.utc).isoformat()
        }
        await db.gift_carts.insert_one(cart)
    
    items = cart.get("items", [])
    found = False
    for item in items:
        if item["product_id"] == request.product_id:
            item["quantity"] += request.quantity
            found = True
            break
    
    if not found:
        items.append({"product_id": request.product_id, "quantity": request.quantity})
    
    await db.gift_carts.update_one(
        {"user_id": current_user["id"]},
        {"$set": {"items": items, "updated_at": datetime.now(timezone.utc).isoformat()}}
    )
    return {"message": "Ürün hediye sepetine eklendi"}

@api_router.put("/gift-cart/recipient", response_model=dict)
async def set_gift_recipient(request: GiftCartRequest, current_user: dict = Depends(get_current_user)):
    """Hediye alıcısını belirle"""
    recipient = await db.users.find_one({"id": request.recipient_user_id})
    if not recipient:
        raise HTTPException(status_code=404, detail="Alıcı bulunamadı")
    
    await db.gift_carts.update_one(
        {"user_id": current_user["id"]},
        {"$set": {
            "gift_recipient": request.recipient_user_id,
            "gift_message": request.message,
            "updated_at": datetime.now(timezone.utc).isoformat()
        }}
    )
    return {"message": "Hediye alıcısı belirlendi"}

@api_router.delete("/gift-cart", response_model=dict)
async def clear_gift_cart(current_user: dict = Depends(get_current_user)):
    """Hediye sepetini temizle"""
    await db.gift_carts.update_one(
        {"user_id": current_user["id"]},
        {"$set": {"items": [], "gift_recipient": None, "gift_message": None, "updated_at": datetime.now(timezone.utc).isoformat()}}
    )
    return {"message": "Hediye sepeti temizlendi"}

# ==================== FAVORITES ENDPOINTS ====================

@api_router.get("/favorites", response_model=List[dict])
async def get_favorites(current_user: dict = Depends(get_current_user)):
    """Favorileri listele"""
    favorites = await db.favorites.find({"user_id": current_user["id"]}, {"_id": 0}).to_list(100)
    
    result = []
    for fav in favorites:
        product = await db.products.find_one({"id": fav["product_id"]}, {"_id": 0})
        if product:
            result.append({
                "favorite_id": fav["id"],
                "product": product,
                "added_at": fav["added_at"]
            })
    return result

@api_router.post("/favorites/{product_id}", response_model=dict)
async def add_to_favorites(product_id: str, current_user: dict = Depends(get_current_user)):
    """Favorilere ekle"""
    product = await db.products.find_one({"id": product_id})
    if not product:
        raise HTTPException(status_code=404, detail="Ürün bulunamadı")
    
    existing = await db.favorites.find_one({"user_id": current_user["id"], "product_id": product_id})
    if existing:
        raise HTTPException(status_code=400, detail="Ürün zaten favorilerde")
    
    favorite = Favorite(user_id=current_user["id"], product_id=product_id)
    doc = favorite.model_dump()
    doc['added_at'] = doc['added_at'].isoformat()
    await db.favorites.insert_one(doc)
    return {"message": "Favorilere eklendi"}

@api_router.delete("/favorites/{product_id}", response_model=dict)
async def remove_from_favorites(product_id: str, current_user: dict = Depends(get_current_user)):
    """Favorilerden çıkar"""
    result = await db.favorites.delete_one({"user_id": current_user["id"], "product_id": product_id})
    if result.deleted_count == 0:
        raise HTTPException(status_code=404, detail="Favori bulunamadı")
    return {"message": "Favorilerden çıkarıldı"}

# ==================== ORDERS & SHIPMENTS ENDPOINTS ====================

@api_router.post("/orders", response_model=dict)
async def create_order(order_data: OrderCreate, current_user: dict = Depends(get_current_user)):
    """Sipariş oluştur"""
    if order_data.is_gift_cart:
        cart = await db.gift_carts.find_one({"user_id": current_user["id"]})
    else:
        cart = await db.carts.find_one({"user_id": current_user["id"], "is_gift": False})
    
    if not cart or not cart.get("items"):
        raise HTTPException(status_code=400, detail="Sepet boş")
    
    order_items = []
    total = 0
    for item in cart["items"]:
        product = await db.products.find_one({"id": item["product_id"]})
        if product:
            item_total = product["price"] * item["quantity"]
            total += item_total
            order_items.append({
                "product_id": product["id"],
                "product_name": product["name"],
                "quantity": item["quantity"],
                "price": product["price"]
            })
    
    order_id = str(uuid.uuid4())
    tracking_number = f"TR{uuid.uuid4().hex[:10].upper()}"
    
    order_doc = {
        "id": order_id,
        "user_id": current_user["id"],
        "items": order_items,
        "total_amount": total,
        "shipping_address": order_data.shipping_address,
        "status": "confirmed",
        "tracking_number": tracking_number,
        "is_gift": order_data.is_gift_cart,
        "gift_recipient": cart.get("gift_recipient") if order_data.is_gift_cart else None,
        "gift_message": cart.get("gift_message") if order_data.is_gift_cart else None,
        "created_at": datetime.now(timezone.utc).isoformat(),
        "updated_at": datetime.now(timezone.utc).isoformat()
    }
    await db.orders.insert_one(order_doc)
    
    estimated_delivery = datetime.now(timezone.utc) + timedelta(days=5)
    tracking_doc = {
        "id": str(uuid.uuid4()),
        "order_id": order_id,
        "tracking_number": tracking_number,
        "carrier": "Hızlı Kargo",
        "status": "Sipariş Alındı",
        "status_history": [
            {"status": "Sipariş Alındı", "timestamp": datetime.now(timezone.utc).isoformat(), "location": "Sipariş Merkezi"}
        ],
        "estimated_delivery": estimated_delivery.isoformat(),
        "created_at": datetime.now(timezone.utc).isoformat()
    }
    await db.shipments.insert_one(tracking_doc)
    
    if order_data.is_gift_cart:
        await db.gift_carts.update_one(
            {"user_id": current_user["id"]},
            {"$set": {"items": [], "gift_recipient": None, "gift_message": None}}
        )
    else:
        await db.carts.update_one(
            {"user_id": current_user["id"], "is_gift": False},
            {"$set": {"items": []}}
        )
    
    # Bildirim oluştur
    await create_notification(
        current_user["id"],
        "Siparişiniz Alındı! 📦",
        f"Sipariş #{order_id[:8]} oluşturuldu. Takip No: {tracking_number}",
        "order"
    )
    
    # Email gönder
    await send_order_confirmation_email(
        current_user["email"],
        current_user["full_name"],
        order_id,
        tracking_number,
        total,
        order_items
    )
    
    return {
        "message": "Sipariş oluşturuldu",
        "order_id": order_id,
        "tracking_number": tracking_number,
        "total": total
    }

@api_router.get("/orders", response_model=List[dict])
async def get_orders(current_user: dict = Depends(get_current_user)):
    """Siparişleri listele"""
    orders = await db.orders.find({"user_id": current_user["id"]}, {"_id": 0}).sort("created_at", -1).to_list(100)
    return orders

@api_router.get("/orders/{order_id}", response_model=dict)
async def get_order(order_id: str, current_user: dict = Depends(get_current_user)):
    """Sipariş detayı"""
    order = await db.orders.find_one({"id": order_id, "user_id": current_user["id"]}, {"_id": 0})
    if not order:
        raise HTTPException(status_code=404, detail="Sipariş bulunamadı")
    return order

# ==================== SHIPMENT TRACKING ENDPOINTS ====================

@api_router.get("/shipments", response_model=List[dict])
async def get_shipments(current_user: dict = Depends(get_current_user)):
    """Tüm kargoları listele"""
    orders = await db.orders.find({"user_id": current_user["id"]}, {"_id": 0, "id": 1}).to_list(100)
    order_ids = [o["id"] for o in orders]
    
    shipments = await db.shipments.find({"order_id": {"$in": order_ids}}, {"_id": 0}).to_list(100)
    return shipments

@api_router.get("/shipments/{tracking_number}", response_model=dict)
async def track_shipment(tracking_number: str, current_user: dict = Depends(get_current_user)):
    """Kargo takibi"""
    shipment = await db.shipments.find_one({"tracking_number": tracking_number}, {"_id": 0})
    if not shipment:
        raise HTTPException(status_code=404, detail="Kargo bulunamadı")
    
    order = await db.orders.find_one({"id": shipment["order_id"]})
    if not order or order["user_id"] != current_user["id"]:
        raise HTTPException(status_code=403, detail="Bu kargoya erişim yetkiniz yok")
    
    return shipment

@api_router.put("/shipments/{tracking_number}/status", response_model=dict)
async def update_shipment_status(tracking_number: str, status: str, location: str = ""):
    """Kargo durumunu güncelle (Simülasyon için)"""
    shipment = await db.shipments.find_one({"tracking_number": tracking_number})
    if not shipment:
        raise HTTPException(status_code=404, detail="Kargo bulunamadı")
    
    new_status = {
        "status": status,
        "timestamp": datetime.now(timezone.utc).isoformat(),
        "location": location
    }
    
    await db.shipments.update_one(
        {"tracking_number": tracking_number},
        {
            "$set": {"status": status},
            "$push": {"status_history": new_status}
        }
    )
    
    order_status_map = {
        "Kargoya Verildi": "shipped",
        "Dağıtımda": "shipped",
        "Teslim Edildi": "delivered"
    }
    if status in order_status_map:
        await db.orders.update_one(
            {"id": shipment["order_id"]},
            {"$set": {"status": order_status_map[status], "updated_at": datetime.now(timezone.utc).isoformat()}}
        )
    
    # Kullanıcıya bildirim ve email gönder
    order = await db.orders.find_one({"id": shipment["order_id"]})
    if order:
        user = await db.users.find_one({"id": order["user_id"]})
        if user:
            await create_notification(
                user["id"],
                f"Kargo Durumu: {status}",
                f"Takip No: {tracking_number} - {location or 'Güncelleniyor'}",
                "shipment"
            )
            await send_shipment_update_email(
                user["email"],
                user["full_name"],
                tracking_number,
                status,
                location
            )
    
    return {"message": "Kargo durumu güncellendi"}

# ==================== FRIEND REQUESTS ENDPOINTS ====================

@api_router.get("/friends", response_model=List[dict])
async def get_friends(current_user: dict = Depends(get_current_user)):
    """Arkadaş listesi"""
    friendships = await db.friendships.find({
        "$or": [
            {"user1_id": current_user["id"]},
            {"user2_id": current_user["id"]}
        ]
    }, {"_id": 0}).to_list(100)
    
    friends = []
    for f in friendships:
        friend_id = f["user2_id"] if f["user1_id"] == current_user["id"] else f["user1_id"]
        friend = await db.users.find_one({"id": friend_id}, {"_id": 0, "password": 0})
        if friend:
            friends.append(friend)
    
    return friends

@api_router.post("/friends/request", response_model=dict)
async def send_friend_request(request: FriendRequestCreate, current_user: dict = Depends(get_current_user)):
    """Arkadaşlık isteği gönder"""
    if request.to_user_id == current_user["id"]:
        raise HTTPException(status_code=400, detail="Kendinize istek gönderemezsiniz")
    
    target_user = await db.users.find_one({"id": request.to_user_id})
    if not target_user:
        raise HTTPException(status_code=404, detail="Kullanıcı bulunamadı")
    
    existing_friendship = await db.friendships.find_one({
        "$or": [
            {"user1_id": current_user["id"], "user2_id": request.to_user_id},
            {"user1_id": request.to_user_id, "user2_id": current_user["id"]}
        ]
    })
    if existing_friendship:
        raise HTTPException(status_code=400, detail="Zaten arkadaşsınız")
    
    existing_request = await db.friend_requests.find_one({
        "$or": [
            {"from_user_id": current_user["id"], "to_user_id": request.to_user_id, "status": "pending"},
            {"from_user_id": request.to_user_id, "to_user_id": current_user["id"], "status": "pending"}
        ]
    })
    if existing_request:
        raise HTTPException(status_code=400, detail="Bekleyen istek zaten var")
    
    friend_request = FriendRequest(from_user_id=current_user["id"], to_user_id=request.to_user_id)
    doc = friend_request.model_dump()
    doc['created_at'] = doc['created_at'].isoformat()
    await db.friend_requests.insert_one(doc)
    
    # Alıcıya bildirim gönder
    await create_notification(
        request.to_user_id,
        "Yeni Arkadaşlık İsteği! 👋",
        f"{current_user['full_name']} size arkadaşlık isteği gönderdi.",
        "friend"
    )
    
    return {"message": "Arkadaşlık isteği gönderildi", "request_id": friend_request.id}

@api_router.get("/friends/requests/incoming", response_model=List[dict])
async def get_incoming_requests(current_user: dict = Depends(get_current_user)):
    """Gelen arkadaşlık istekleri"""
    requests = await db.friend_requests.find(
        {"to_user_id": current_user["id"], "status": "pending"},
        {"_id": 0}
    ).to_list(100)
    
    result = []
    for req in requests:
        from_user = await db.users.find_one({"id": req["from_user_id"]}, {"_id": 0, "password": 0})
        if from_user:
            result.append({
                "request_id": req["id"],
                "from_user": from_user,
                "created_at": req["created_at"]
            })
    return result

@api_router.get("/friends/requests/outgoing", response_model=List[dict])
async def get_outgoing_requests(current_user: dict = Depends(get_current_user)):
    """Gönderilen arkadaşlık istekleri"""
    requests = await db.friend_requests.find(
        {"from_user_id": current_user["id"], "status": "pending"},
        {"_id": 0}
    ).to_list(100)
    
    result = []
    for req in requests:
        to_user = await db.users.find_one({"id": req["to_user_id"]}, {"_id": 0, "password": 0})
        if to_user:
            result.append({
                "request_id": req["id"],
                "to_user": to_user,
                "created_at": req["created_at"]
            })
    return result

@api_router.put("/friends/requests/{request_id}/accept", response_model=dict)
async def accept_friend_request(request_id: str, current_user: dict = Depends(get_current_user)):
    """Arkadaşlık isteğini kabul et"""
    request = await db.friend_requests.find_one({"id": request_id, "to_user_id": current_user["id"], "status": "pending"})
    if not request:
        raise HTTPException(status_code=404, detail="İstek bulunamadı")
    
    await db.friend_requests.update_one({"id": request_id}, {"$set": {"status": "accepted"}})
    
    friendship = Friendship(user1_id=request["from_user_id"], user2_id=current_user["id"])
    doc = friendship.model_dump()
    doc['created_at'] = doc['created_at'].isoformat()
    await db.friendships.insert_one(doc)
    
    # Gönderene bildirim
    await create_notification(
        request["from_user_id"],
        "Arkadaşlık İsteği Kabul Edildi! 🎉",
        f"{current_user['full_name']} arkadaşlık isteğinizi kabul etti.",
        "friend"
    )
    
    return {"message": "Arkadaşlık isteği kabul edildi"}

@api_router.put("/friends/requests/{request_id}/reject", response_model=dict)
async def reject_friend_request(request_id: str, current_user: dict = Depends(get_current_user)):
    """Arkadaşlık isteğini reddet"""
    request = await db.friend_requests.find_one({"id": request_id, "to_user_id": current_user["id"], "status": "pending"})
    if not request:
        raise HTTPException(status_code=404, detail="İstek bulunamadı")
    
    await db.friend_requests.update_one({"id": request_id}, {"$set": {"status": "rejected"}})
    return {"message": "Arkadaşlık isteği reddedildi"}

@api_router.delete("/friends/{friend_id}", response_model=dict)
async def remove_friend(friend_id: str, current_user: dict = Depends(get_current_user)):
    """Arkadaşı sil"""
    result = await db.friendships.delete_one({
        "$or": [
            {"user1_id": current_user["id"], "user2_id": friend_id},
            {"user1_id": friend_id, "user2_id": current_user["id"]}
        ]
    })
    if result.deleted_count == 0:
        raise HTTPException(status_code=404, detail="Arkadaşlık bulunamadı")
    return {"message": "Arkadaş silindi"}

# ==================== USER SEARCH ====================

@api_router.get("/users/search", response_model=List[dict])
async def search_users(query: str, current_user: dict = Depends(get_current_user)):
    """Kullanıcı ara (arkadaş eklemek için)"""
    users = await db.users.find(
        {
            "$and": [
                {"id": {"$ne": current_user["id"]}},
                {"$or": [
                    {"full_name": {"$regex": query, "$options": "i"}},
                    {"email": {"$regex": query, "$options": "i"}}
                ]}
            ]
        },
        {"_id": 0, "password": 0}
    ).to_list(20)
    return users

# ==================== HEALTH CHECK ====================

@api_router.get("/health")
async def health_check():
    """Sağlık kontrolü"""
    return {"status": "healthy", "timestamp": datetime.now(timezone.utc).isoformat()}

# Include the router in the main app
app.include_router(api_router)

app.add_middleware(
    CORSMiddleware,
    allow_credentials=True,
    allow_origins=os.environ.get('CORS_ORIGINS', '*').split(','),
    allow_methods=["*"],
    allow_headers=["*"],
)

@app.on_event("shutdown")
async def shutdown_db_client():
    client.close()