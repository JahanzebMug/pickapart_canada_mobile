# Keep Flutter and plugin entry points
-keep class io.flutter.** { *; }
-keep class io.flutter.plugins.** { *; }
-keep class com.google.firebase.** { *; }
-keep class androidx.** { *; }
-keep class com.mr.flutter.plugin.filepicker.** { *; }

# Do not warn about Kotlin metadata
-dontwarn kotlin.**
-dontwarn org.jetbrains.annotations.**

