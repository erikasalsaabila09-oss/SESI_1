
plugins {
    id("com.android.application")
    // Flutter Gradle Plugin harus setelah Android dan Kotlin Gradle Plugin.
    id("dev.flutter.flutter-gradle-plugin")
}

if (file("google-services.json").exists()) {
    apply(plugin = "com.google.gms.google-services")
}

android {
    namespace = "com.example.kantin_informatika"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    // Mengaktifkan custom resource values untuk Flavor.
    buildFeatures {
        resValues = true
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "com.example.kantin_informatika"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // Sementara menggunakan debug signing untuk praktikum.
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    // Konfigurasi Flavor DEV dan PROD.
    flavorDimensions += "lingkungan"

    productFlavors {
        create("dev") {
            dimension = "lingkungan"
            applicationIdSuffix = ".dev"
            resValue(
                type = "string",
                name = "app_name",
                value = "Kantin DEV"
            )
        }

        create("prod") {
            dimension = "lingkungan"
            resValue(
                type = "string",
                name = "app_name",
                value = "Kantin"
            )
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
