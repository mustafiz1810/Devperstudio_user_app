var thisYear = DateTime.now().year.toString();

class AppConfig {
  static String copyrightText = "@ Belmore $thisYear";
  static String appName = "BosSsend";
  static String defaultLanguage = "en";
  static String mobileAppCode = "en";
  static bool appLanguageRtl = false;
  static const bool https = true;
  static const String domainPath = "srv590228.hstgr.cloud";
  static const String apiEndPath = "api";
  static const String protocol = https ? "https://" : "http://";
  static const String rawBaseUrl = "$protocol$domainPath";
  static const String baseUrl = "$rawBaseUrl/$apiEndPath";
}
