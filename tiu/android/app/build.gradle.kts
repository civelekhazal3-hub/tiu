 // android/app/build.gradle.kts
plugins {
    id("com.android.application")
    id("org.jetbrains.kotlin.android")
    // Flutter
    id("dev.flutter.flutter-plugin-loader")
    id("dev.flutter.flutter-android")
}

android {
    // Manifest'teki package ile AYNI olsun
    namespace = "com.example.tiu"

    // Flutter plugin'inin sağladığı değerleri kullan
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_11
        targetCompatibility = JavaVersion.VERSION_11
    }
    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_11.toString()
    }

    defaultConfig {
        // Uygulama kimliği (Play Console'da gözükecek paket adı)
        applicationId = "com.example.tiu"

        // Rehber paketleri için minSdk EN AZ 21 olmalı.
        // Projenin varsaylan değeri 21'den düşükse 21'e yükselt.
        minSdk = maxOf(21, flutter.minSdkVersion)

        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // İmzalamayı sonra ekleyeceksen şimdilik minify kapalı kalsın
            isMinifyEnabled = false
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro"
            )
            // Geçici: debug anahtarıyla imzala (dev/test için yeterli)
            signingConfig = signingConfigs.getByName("debug")
        }
        debug { /* isteğe bağlı */ }
    }
}

flutter {
    // Proje kökünü gösterir (genelde ../.. doğrudur)
    source = "../.."
}