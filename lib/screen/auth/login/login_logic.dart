import 'package:bot_toast/bot_toast.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/exception_message_utils.dart';
import '../../../core/logger.dart';
import '../../../core/services/api_client.dart';
import '../../../core/services/urls.dart';
import 'login_state.dart';

class LoginLogic extends GetxController {
  static LoginLogic get to => Get.find();
  final state = LoginState();
  final emailEditingController =
      TextEditingController(text: kDebugMode ? "tester3@gmail.com" : null);
  final passwordEditingController =
      TextEditingController(text: kDebugMode ? "12345678" : null);

  toggleObscurePassword() {
    state.obscurePassword = !state.obscurePassword;
    update();
  }

  Future<void> logout() async {
    await AuthService.removeSubdomain();
    await AuthService.removeAuthData();
    // AppNavigator.pushAndRemoveUntil(const RootPage(), name: 'RootPage');
    return;
  }

  Future<void> login() async {
    try {
      logger.d(Urls.signInUrl);
      BotToast.showLoading();
      final res = await ApiClient().post(
        Urls.signInUrl,
        data: {
          "email": emailEditingController.text.trim(),
          "password": passwordEditingController.text.trim(),
        },
      );
      if (res.statusCode == 200 && res.data['success'] == true) {
        logger.d(res.data);
        // final auth = AuthModel.fromJson(res.data);
        // await AuthService.saveAuthData(auth);
        // AppNavigator.pushAndRemoveUntil(const RootPage());
      }
      BotToast.showText(text: res.data['message']);
      BotToast.closeAllLoading();
    } catch (e, s) {
      final message = ExceptionMessageUtils.getMessage(e);
      BotToast.showText(text: message);
      BotToast.closeAllLoading();
      logger.d(e, stackTrace: s);
    }
    return;
  }
}

class AuthService {
  // static Future<String?> getAuthId() async {
  //   final auth = await getAuthData();
  //   return auth?.data?.access;
  // }

  // static Future<AuthModel?> getAuthData() async {
  //   final prf = await SharedPreferences.getInstance();
  //   final data = prf.getString('authUser');
  //   if (data != null) {
  //     final savedData = AuthModel.fromJson(jsonDecode(data));
  //     logger.d(savedData);
  //     return savedData;
  //   }
  //   return null;
  // }

  // static Future<bool> saveAuthData(AuthModel auth) async {
  //   final prf = await SharedPreferences.getInstance();
  //
  //   return prf.setString('authUser', jsonEncode(auth.toJson()));
  // }

  static Future<void> removeAuthData() async {
    final prf = await SharedPreferences.getInstance();
    prf.remove("authUser");
    return;
  }

  static Future<String?> getAuthToken() async {
    // final auth = await getAuthData();
    // return auth?.data?.access;
  }

  static Future<String?> getSubDomain() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('subDomain');
  }

  static setUrlSubDomain(String subDomain) async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    prefs.setString('subDomain', subDomain);
  }

  static Future<bool> removeSubdomain() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.remove('subDomain');
  }
}
