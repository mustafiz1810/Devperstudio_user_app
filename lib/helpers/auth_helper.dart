import 'package:devperstudio_user_app/helpers/shared_value_helper.dart';

class AuthHelper {
  setUserData(loginResponse) {
    if (loginResponse['success'] == true) {
      is_logged_in.$ = true;
      is_logged_in.save();
      access_token.$ = loginResponse['data']['token'];
      access_token.save();
      user_role.$ = loginResponse['data']['role'];
      user_role.save();
      user_name.$ = (loginResponse['data']['first_name'] ?? "") +
          " " +
          (loginResponse['data']['last_name'] ?? "");
      user_name.save();
      user_email.$ = loginResponse['data']['email'].toString();
      user_email.save();
      user_phone.$ = loginResponse['data']['phone'].toString();
      user_phone.save();
      print(user_phone.$);
      avatar_original.$ = loginResponse['data']['image'];
      avatar_original.save();
    }
  }

  // setUser_phone(String selectedValue) {
  //   user_phone.$ = selectedValue;
  //   user_phone.save();
  // }
  //
  // setUser_email(String selectedValue) {
  //   user_email.$ = selectedValue;
  //   user_email.save();
  // }

  clearUserData() {
    is_logged_in.$ = false;
    is_logged_in.save();
    access_token.$ = "";
    access_token.save();
    user_role.$ = "";
    user_role.save();
    user_name.$ = "";
    user_name.save();
    user_email.$ = "";
    user_email.save();
    user_phone.$ = "";
    user_phone.save();
    avatar_original.$ = "";
    avatar_original.save();
  }
}

