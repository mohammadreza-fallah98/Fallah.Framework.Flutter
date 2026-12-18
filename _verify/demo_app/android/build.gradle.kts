allprojects {
    repositories {
        // fallah:maven-mirror
        maven { url = uri("https://maven.aliyun.com/repository/google") }
        maven { url = uri("https://maven.aliyun.com/repository/public") }
        google()
        mavenCentral()
    }
}

val newBuildDir: Directory =
    rootProject.layout.buildDirectory
        .dir("../../build")
        .get()
rootProject.layout.buildDirectory.value(newBuildDir)

subprojects {
    val newSubprojectBuildDir: Directory = newBuildDir.dir(project.name)
    project.layout.buildDirectory.value(newSubprojectBuildDir)
}
subprojects {
    project.evaluationDependsOn(":app")
}

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}

// fallah:compileSdk - some plugins pin an older compileSdk whose platform is
// not installed; compile every module against the installed platform.
subprojects {
    val alignCompileSdk: Project.() -> Unit = {
        extensions.findByName("android")?.let { ext ->
            ext.javaClass
                .getMethod("compileSdkVersion", Int::class.javaPrimitiveType)
                .invoke(ext, 36)
        }
    }
    if (state.executed) alignCompileSdk() else afterEvaluate { alignCompileSdk() }
}

// fallah:maven-mirror-buildscript - plugin modules declare their own
// buildscript repositories (google()); mirror those too.
subprojects {
    buildscript {
        repositories {
            maven { url = uri("https://maven.aliyun.com/repository/google") }
            maven { url = uri("https://maven.aliyun.com/repository/public") }
            maven { url = uri("https://maven.aliyun.com/repository/gradle-plugin") }
        }
    }
}
