# In android/app/proguard-rules.pro
-dontwarn org.slf4j.**
-keep class com.hiennv.flutter_callkit_incoming.** { *; }
-dontwarn java.beans.ConstructorProperties
-dontwarn java.beans.Transient
-dontwarn org.conscrypt.Conscrypt
-dontwarn org.conscrypt.OpenSSLProvider
-dontwarn org.w3c.dom.bootstrap.DOMImplementationRegistry