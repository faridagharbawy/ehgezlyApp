plugins {
    id("com.android.application")
    id("kotlin-android")
    // 1. Add this line for Firebase:
    id("com.google.gms.google-services") 
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.example.ehgezly"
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
        applicationId = "com.example.ehgezly" // Make sure this matches your Firebase Console!
        minSdk = 23 // Firebase requires at least 21
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    ndkVersion = "27.0.12077973" 

    defaultConfig {
        applicationId = "com.example.ehgezly"
        
        // CHANGE THIS LINE: 
        // Use an equals sign and a hard number 23
        minSdk = 23 
        
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }
    
    // ADD THIS BLOCK if the CXX1110 error doesn't go away:
    experimentalProperties["android.ndk.suppressMinSdkVersionError"] = 21
}

flutter {
    source = "../.."
}