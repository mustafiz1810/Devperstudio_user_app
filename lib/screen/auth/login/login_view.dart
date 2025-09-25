import 'package:devperstudio_user_app/screen/WARegisterScreen.dart';
import 'package:devperstudio_user_app/utils/WAColors.dart';
import 'package:devperstudio_user_app/utils/WAWidgets.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/simple/get_state.dart';
import 'package:nb_utils/nb_utils.dart';

import 'login_logic.dart';

class LoginScreen extends StatefulWidget {
  @override
  LoginScreenState createState() => LoginScreenState();
}

class LoginScreenState extends State<LoginScreen> {
  final _emailFocusNode = FocusNode();
  final _passFocusNode = FocusNode();
  final _formKey = GlobalKey<FormState>();
  late double sizeBetween;

  _finalHandleLogin() async {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      await LoginLogic.to.login();
    }
    // AppNavigator.push(const HomeBottomNavView());
  }
  // void onPressedLogin(email, password) async {
  //   try {
  //     Response response = await post(
  //         Uri.parse("${AppConfig.BASE_URL}/customer/login"),
  //         headers: {
  //           "Accept": "application/json"
  //         },
  //         body: {
  //           "email": email,
  //           "password": password,
  //         });
  //     var data = jsonDecode(response.body.toString());
  //     print(data);
  //     if (data['success'] == true) {
  //       setState(() {
  //         isApiCallProcess = false;
  //       });
  //       AuthHelper().setUserData(data);
  //       print(is_logged_in.$);
  //       showToast(context, data['message']);
  //       WADashboardScreen().launch(context);
  //     } else {
  //       setState(() {
  //         isApiCallProcess = false;
  //       });
  //       showToast(context, data['message']);
  //     }
  //   } catch (e) {
  //     setState(() {
  //       isApiCallProcess = false;
  //       print(e.toString());
  //     });
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<LoginLogic>(
      builder: (logic) {
        final state = logic.state;
        return SafeArea(
          child: Scaffold(
            resizeToAvoidBottomInset: false,
            body: Container(
              width: context.width(),
              height: context.height(),
              decoration: BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage('assets/green_bg.jpg'),
                      fit: BoxFit.cover)),
              child: SingleChildScrollView(
                child: Column(
                  children: <Widget>[
                    50.height,
                    Text("Log In", style: boldTextStyle(size: 24)),
                    Container(
                      margin: EdgeInsets.all(16),
                      child: Stack(
                        alignment: Alignment.topCenter,
                        children: <Widget>[
                          Container(
                            width: context.width(),
                            padding: EdgeInsets.only(
                                left: 16, right: 16, bottom: 16),
                            margin: EdgeInsets.only(top: 55.0),
                            decoration: boxDecorationWithShadow(
                                borderRadius: BorderRadius.circular(30)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Form(
                                  key: _formKey,
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        height: 50,
                                      ),
                                      Text("Email",
                                          style: boldTextStyle(size: 14)),
                                      8.height,
                                      AppTextField(
                                        decoration: waInputDecoration(
                                            hint: 'Enter your email here',
                                            prefixIcon: Icons.email_outlined),
                                        textFieldType: TextFieldType.EMAIL,
                                        keyboardType:
                                            TextInputType.emailAddress,
                                        controller:
                                            logic.emailEditingController,
                                        focus: _emailFocusNode,
                                        nextFocus: _passFocusNode,
                                      ),
                                      16.height,
                                      Text("Password",
                                          style: boldTextStyle(size: 14)),
                                      8.height,
                                      AppTextField(
                                        decoration: waInputDecoration(
                                            hint: 'Enter your password here',
                                            prefixIcon: Icons.lock_outline),
                                        obscureText: state.obscurePassword,
                                        suffix: IconButton(
                                          color: WAPrimaryColor,
                                          icon: Icon(state.obscurePassword
                                              ? Icons.visibility_off
                                              : Icons.visibility),
                                          onPressed:
                                              logic.toggleObscurePassword,
                                        ),
                                        textFieldType: TextFieldType.PASSWORD,
                                        isPassword: true,
                                        keyboardType:
                                            TextInputType.visiblePassword,
                                        controller:
                                            logic.passwordEditingController,
                                        focus: _passFocusNode,
                                      ),
                                      16.height,
                                      Align(
                                        alignment: Alignment.centerRight,
                                        child: Text("Forgot password?",
                                            style: primaryTextStyle()),
                                      ),
                                      30.height,
                                      AppButton(
                                        text: "Log In",
                                        color: WAPrimaryColor,
                                        textColor: Colors.white,
                                        shapeBorder: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(30)),
                                        width: context.width(),
                                        onTap: () async {
                                          _finalHandleLogin();
                                        },
                                      ).paddingOnly(
                                          left: context.width() * 0.1,
                                          right: context.width() * 0.1),
                                      30.height,
                                      // Container(
                                      //   width: 200,
                                      //   child: Row(
                                      //     children: [
                                      //       Divider(thickness: 2).expand(),
                                      //       8.width,
                                      //       Text('or', style: boldTextStyle(size: 16, color: Colors.grey)),
                                      //       8.width,
                                      //       Divider(thickness: 2).expand(),
                                      //     ],
                                      //   ),
                                      // ).center(),
                                      // 30.height,
                                      // Row(
                                      //   mainAxisSize: MainAxisSize.min,
                                      //   mainAxisAlignment: MainAxisAlignment.center,
                                      //   children: [
                                      //     Container(
                                      //       decoration: boxDecorationRoundedWithShadow(16),
                                      //       padding: EdgeInsets.all(16),
                                      //       child: Image.asset('assets/wa_facebook.png', width: 40, height: 40),
                                      //     ),
                                      //     30.width,
                                      //     Container(
                                      //       decoration: boxDecorationRoundedWithShadow(16),
                                      //       padding: EdgeInsets.all(16),
                                      //       child: Image.asset('assets/wa_google_logo.png', width: 40, height: 40),
                                      //     ),
                                      //   ],
                                      // ).center(),
                                      30.height,
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Text('Don\'t have an account?',
                                              style: primaryTextStyle(
                                                  color: Colors.grey)),
                                          4.width,
                                          Text('Register here',
                                              style: boldTextStyle(
                                                  color: Colors.black)),
                                        ],
                                      ).onTap(() {
                                        WARegisterScreen().launch(context);
                                      }).center(),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            alignment: Alignment.center,
                            height: 100,
                            width: 100,
                            decoration: boxDecorationRoundedWithShadow(30),
                            child: Image.asset(
                              'assets/wa_app_logo.png',
                              height: 60,
                              width: 60,
                              fit: BoxFit.cover,
                            ),
                          )
                        ],
                      ),
                    ),
                    16.height,
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
