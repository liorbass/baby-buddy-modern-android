# R8 rules for release builds.

# Moshi reads these classes by reflection (KotlinJsonAdapterFactory): the server DTOs, the offline
# queue/cache in filesDir/offline/ (which holds the data/model events) and the GitHub release check.
# Their names, fields, constructors and Kotlin metadata must survive shrinking and renaming.
-keep class com.example.data.api.** { *; }
-keep class com.example.data.model.** { *; }
-keep class com.example.data.repository.QueuedWrite { *; }
-keep class com.example.data.repository.TodayCache { *; }
-keep class com.example.update.GitHubRelease { *; }
-keep class com.example.update.GitHubAsset { *; }
-keep class kotlin.Metadata { *; }
-keepattributes Signature, InnerClasses, EnclosingMethod, RuntimeVisibleAnnotations, RuntimeVisibleParameterAnnotations, AnnotationDefault

# Readable stack traces in bug reports.
-keepattributes SourceFile, LineNumberTable
