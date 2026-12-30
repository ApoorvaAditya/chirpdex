import com.android.build.gradle.AppExtension

val android = project.extensions.getByType(AppExtension::class.java)

android.apply {
    flavorDimensions("flavor-type")

    productFlavors {
        create("development") {
            dimension = "flavor-type"
            applicationId = "com.apoorvaaditya.chirpdex.development"
            resValue(type = "string", name = "app_name", value = "Chirpdex Dev")
        }
        create("staging") {
            dimension = "flavor-type"
            applicationId = "com.apoorvaaditya.chirpdex.staging"
            resValue(type = "string", name = "app_name", value = "Chirpdex Staging")
        }
        create("production") {
            dimension = "flavor-type"
            applicationId = "com.apoorvaaditya.chirpdex"
            resValue(type = "string", name = "app_name", value = "Chirpdex")
        }
    }

    buildFeatures.resValues = true
}