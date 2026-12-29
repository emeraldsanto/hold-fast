plugins {
    alias(libs.plugins.android.application)
}

android {
    enableKotlin = false
    namespace = "fyi.yan.holdfast"
    compileSdk = 37

    defaultConfig {
        applicationId = "fyi.yan.holdfast"
        minSdk = 37
        targetSdk = 37
        versionCode = 12
        versionName = "0.9.0"
    }

    buildTypes {
        // Watch faces can't contain code. Minifying strips the dex that AGP generates for the R class.
        debug {
            isMinifyEnabled = true
        }
        release {
            isMinifyEnabled = true
            isShrinkResources = false
        }
    }
}
