import '../../app_config.dart';

class Urls {
  static String get baseUrlApi {
    return AppConfig.baseUrl;
  }

  static String get signInUrl => "$baseUrlApi/customer/login";

  static String get passwordChange => "$baseUrlApi/employee/password-change";

  static String get findService =>
      "$baseUrlApi/field-service-manager/job-list-by-support-engineer";

  static String get profilePage => "$baseUrlApi/employee/info";

  static String get dashboard => "$baseUrlApi/employee/dashboard";

  static String jobDetails(String id) =>
      "$baseUrlApi/field-service-manager/job/details-by-support-engineer/$id";

  static String get jobList =>
      "$baseUrlApi/field-service-manager/job/list-by-support-engineer";

  static String get jobListReadyForBillClaim =>
      "$baseUrlApi/field-service-manager/job/support-engineer-ready-to-bill-claim-job-list";
}
