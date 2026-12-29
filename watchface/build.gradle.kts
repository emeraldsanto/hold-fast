plugins {
    alias(libs.plugins.android.application)
}

android {
    enableKotlin = false
    namespace = "fyi.yan.holdfast"
    compileSdk = 36

    defaultConfig {
        applicationId = "fyi.yan.holdfast"
        minSdk = 36
        targetSdk = 36
        versionCode = 6
        versionName = "0.5.1"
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
