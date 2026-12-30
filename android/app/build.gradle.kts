 flavorDimensions += "environment"

productFlavors {

        create("dev") {
            dimension = "environment"
            applicationIdSuffix = ".test"
        }

        create("staging") {
            dimension = "environment"
            applicationIdSuffix = ".staging"
        }

        create("prod") {
            dimension = "environment"
        }
  }


android {

    defaultConfig {
        applicationId = "com.example.my_app"
    }

    flavorDimensions += "environment"

    productFlavors {

        create("dev") {
            dimension = "environment"
            applicationIdSuffix = ".dev"
            versionNameSuffix = "-dev"
        }

        create("staging") {
            dimension = "environment"
            applicationIdSuffix = ".staging"
            versionNameSuffix = "-staging"
        }

        create("prod") {
            dimension = "environment"
        }
    }
}
