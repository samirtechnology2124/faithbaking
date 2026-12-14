import java.util.Properties
import org.gradle.api.execution.TaskExecutionGraph
import org.gradle.api.execution.TaskExecutionGraphListener

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val releaseKeyProperties = Properties()
val releaseKeyFile = rootProject.file("key.properties")
if (releaseKeyFile.exists()) {
    releaseKeyFile.inputStream().use(releaseKeyProperties::load)
}
val configuredStoreFile = releaseKeyProperties.getProperty("storeFile")
val hasReleaseKey = releaseKeyFile.exists() &&
    listOf("storePassword", "keyPassword", "keyAlias")
        .all { !releaseKeyProperties.getProperty(it).isNullOrBlank() } &&
    !configuredStoreFile.isNullOrBlank() &&
    rootProject.file(configuredStoreFile).isFile

// Refuse release packaging until the owner supplies an upload key. This keeps
// an unsigned or debug-signed artifact from being mistaken for a Play build.
gradle.taskGraph.addTaskExecutionGraphListener(object : TaskExecutionGraphListener {
    override fun graphPopulated(graph: TaskExecutionGraph) {
        val releasePackagingRequested = graph.allTasks.any { task ->
            task.project == project &&
                task.name.contains("release", ignoreCase = true) &&
                listOf("assemble", "bundle", "package", "sign", "validateSigning")
                    .any { marker -> task.name.contains(marker, ignoreCase = true) }
        }
        if (releasePackagingRequested && !hasReleaseKey) {
            throw GradleException(
                "Release packaging requires android/key.properties and android/app/upload-keystore.jks. " +
                    "No debug signing fallback is permitted.",
            )
        }
    }
})

android {
    namespace = "com.faithjj.bakingshop"
    compileSdk = 36
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.faithjj.bakingshop"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = 36
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    if (hasReleaseKey) {
        signingConfigs.create("upload") {
            storeFile = rootProject.file(configuredStoreFile!!)
            storePassword = releaseKeyProperties.getProperty("storePassword")
            keyAlias = releaseKeyProperties.getProperty("keyAlias")
            keyPassword = releaseKeyProperties.getProperty("keyPassword")
        }
    }

    buildTypes {
        release {
            // No release output is ever signed with the debug key.
            // If upload signing is unavailable, release output remains unsigned.
            signingConfig = signingConfigs.findByName("upload")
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
