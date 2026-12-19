import groovy.json.JsonOutput
import org.gradle.api.artifacts.component.ModuleComponentIdentifier
import java.util.Properties
import java.util.zip.ZipFile
import java.util.zip.ZipInputStream
import javax.xml.parsers.DocumentBuilderFactory
import org.w3c.dom.Element

plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "dev.vust.knowtrace"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "dev.vust.knowtrace"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        // Uses the version code from pubspec.yaml. When using split APKs, 1000 * ABI_VERSION
        // is added automatically by Flutter. (https://developer.android.com/studio/build/configure-apk-splits#configure-APK-versions)
        // You can force using the value of versionCode by specifying the `-P force-version-code-ignoring-abi=true`
        // flag during build.
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    // 仅正式构建使用外部密钥，日常调试和 IDE 同步不需要发布凭据。
    signingConfigs {
        create("release") {
            storeFile = System.getenv("ANDROID_KEYSTORE_PATH")?.takeIf { it.isNotBlank() }?.let { file(it) }
            storePassword = System.getenv("ANDROID_KEYSTORE_PASSWORD")
            keyAlias = System.getenv("ANDROID_KEY_ALIAS")
            keyPassword = System.getenv("ANDROID_KEY_PASSWORD")
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

// Android 插件允许生成未签名包，发布配置不完整时提前中止。
tasks.matching { it.name == "preReleaseBuild" }.configureEach {
    doFirst {
        for (key in listOf("ANDROID_KEYSTORE_PATH", "ANDROID_KEYSTORE_PASSWORD", "ANDROID_KEY_ALIAS", "ANDROID_KEY_PASSWORD")) {
            check(!System.getenv(key).isNullOrBlank()) { "Missing release signing variable: $key" }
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

/** 从当前变体的运行时制品读取声明，避免把 Gradle 插件和测试库计入 App。 */
abstract class NoticeAssets : DefaultTask() {
    @get:OutputDirectory abstract val destination: DirectoryProperty
}

/** 保留 AAR、JAR 及内嵌 classes.jar 中的许可和附加署名。 */
fun archiveNotices(file: File): List<String> {
    val names = Regex("""(?i)(.*/)?(license|copying|notice|copyright)([._-].*)?""")
    val result = linkedSetOf<String>()
    ZipFile(file).use { zip ->
        for (entry in zip.entries()) {
            if (entry.isDirectory) continue
            if (names.matches(entry.name)) {
                result.add(zip.getInputStream(entry).bufferedReader().use { it.readText() })
            } else if (entry.name.endsWith(".jar")) {
                ZipInputStream(zip.getInputStream(entry)).use { nested ->
                    while (true) {
                        val part = nested.nextEntry ?: break
                        if (!part.isDirectory && names.matches(part.name)) {
                            result.add(nested.readBytes().toString(Charsets.UTF_8))
                        }
                    }
                }
            }
        }
    }
    return result.toList()
}

androidComponents.onVariants { variant ->
    val runtime = variant.runtimeConfiguration
    val buildInfo = variant.outputs.first()
    val root = rootProject.projectDir.parentFile
    val sdk = File(Properties().apply {
        rootProject.file("local.properties").inputStream().use { load(it) }
    }.getProperty("flutter.sdk"))
    val notices = tasks.register<NoticeAssets>("generate${variant.name.replaceFirstChar { it.uppercase() }}Notices") {
        destination.set(layout.buildDirectory.dir("generated/notices/${variant.name}"))
        outputs.upToDateWhen { false }
        doLast {
            val factory = DocumentBuilderFactory.newInstance()
            factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", true)
            val modules = runtime.incoming.artifactView {
                componentFilter { it is ModuleComponentIdentifier }
            }.artifacts.artifacts.mapNotNull { artifact ->
                val id = artifact.id.componentIdentifier as? ModuleComponentIdentifier ?: return@mapNotNull null
                if (id.group == "io.flutter") return@mapNotNull null // Flutter 引擎由 NOTICES.Z 提供。
                val file = artifact.file
                val pom = file.parentFile.parentFile.walkTopDown().firstOrNull {
                    it.name == "${id.module}-${id.version}.pom"
                }?.let { factory.newDocumentBuilder().parse(it).documentElement }
                val licenses = pom?.getElementsByTagName("license")
                val labels = (0 until (licenses?.length ?: 0)).mapNotNull {
                    (licenses?.item(it) as? Element)?.getElementsByTagName("name")?.item(0)?.textContent
                }
                val url = pom?.getElementsByTagName("url")?.let { urls ->
                    (0 until urls.length).map { urls.item(it) }.firstOrNull { it.parentNode == pom }?.textContent
                }
                mapOf("name" to "${id.group}:${id.module}", "version" to id.version,
                    "url" to url, "labels" to labels, "texts" to archiveNotices(file))
            }
            val nativeFile = temporaryDir.resolve("native.json")
            nativeFile.writeText(JsonOutput.toJson(modules))
            val dart = sdk.resolve("bin/cache/dart-sdk/bin/" + if (File.separator == "\\") "dart.exe" else "dart")
            val target = destination.get().asFile.resolve("flutter_assets/knowtrace.json")
            val process = ProcessBuilder(dart.path, "tool/notices.dart", "android", target.path,
                buildInfo.versionName.get(), buildInfo.versionCode.get().toString(), nativeFile.path)
                .directory(root).redirectErrorStream(true).start()
            // Flutter 的安静构建模式会过滤 Gradle 警告，失败时将脚本异常一并上报。
            val output = process.inputStream.bufferedReader().use { it.readText() }.trim()
            val exitCode = process.waitFor()
            check(exitCode == 0) { "生成开源声明失败 (exit $exitCode)\n${output.takeLast(6000)}" }
            if (output.isNotEmpty()) logger.warn(output)
        }
    }
    variant.sources.assets?.addGeneratedSourceDirectory(notices, NoticeAssets::destination)
}
