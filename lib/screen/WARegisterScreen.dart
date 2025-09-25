import 'dart:convert';

import 'package:devperstudio_user_app/utils/WAColors.dart';
import 'package:devperstudio_user_app/utils/WAWidgets.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:nb_utils/nb_utils.dart';

import '../app_config.dart';
import '../utils/progres_hud.dart';
import '../utils/show_toast.dart';
import 'WAVerificationScreen.dart';

class WARegisterScreen extends StatefulWidget {
  static String tag = '/WARegisterScreen';

  @override
  WARegisterScreenState createState() => WARegisterScreenState();
}

class WARegisterScreenState extends State<WARegisterScreen> {
  var fullNameController = TextEditingController();
  var emailController = TextEditingController();
  var passwordController = TextEditingController();
  var confirmPasswordController = TextEditingController();
  var contactNumberController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  FocusNode fullNameFocusNode = FocusNode();
  FocusNode emailFocusNode = FocusNode();
  FocusNode passWordFocusNode = FocusNode();
  FocusNode confirmPassWordFocusNode = FocusNode();
  FocusNode contactNumberFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    //
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  void onPressSignUp(fname, lname, email, phone, password) async {
    try {
      Response response =
          await post(Uri.parse("${AppConfig.baseUrl}/registration"), headers: {
        "Accept": "application/json"
      }, body: {
        "first_name": fname,
        "last_name": lname,
        "email": email,
        "phone": phone,
        "password": password,
      });

      print(response.body);
      var data = jsonDecode(response.body.toString());
      print(response.body);
      if (data['success'] == true) {
        print(data);
        showToast(context, data['message'].toString());
        setState(() {
          isApiCallProcess = false;
        });
        WAVerificationScreen().launch(context);
      } else {
        showToast(context, data['message'].toString());
        setState(() {
          isApiCallProcess = false;
        });
      }
    } catch (e) {
      setState(() {
        isApiCallProcess = false;
      });
    }
  }

  bool isApiCallProcess = false;
  @override
  Widget build(BuildContext context) {
    return ProgressHUD(
      inAsyncCall: isApiCallProcess,
      opacity: 0.3,
      child: _signup(context),
    );
  }

  @override
  Widget _signup(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Container(
          width: context.width(),
          height: context.height(),
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/green_bg.jpg'), fit: BoxFit.cover),
          ),
          child: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                20.height,
                Text("Register New Account", style: boldTextStyle(size: 24)),
                Container(
                  margin: EdgeInsets.all(16),
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: <Widget>[
                      Container(
                        width: context.width(),
                        padding:
                            EdgeInsets.only(left: 16, right: 16, bottom: 16),
                        margin: EdgeInsets.only(top: 55.0),
                        decoration: boxDecorationWithShadow(
                            borderRadius: BorderRadius.circular(30)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: <Widget>[
                            Container(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  50.height,
                                  Text("Full Name",
                                      style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: waInputDecoration(
                                        hint: 'Enter your full name here',
                                        prefixIcon:
                                            Icons.person_outline_outlined),
                                    textFieldType: TextFieldType.NAME,
                                    keyboardType: TextInputType.name,
                                    controller: fullNameController,
                                    focus: fullNameFocusNode,
                                    nextFocus: emailFocusNode,
                                  ),
                                  16.height,
                                  Text("Email", style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: waInputDecoration(
                                        hint: 'Enter your email here',
                                        prefixIcon: Icons.email_outlined),
                                    textFieldType: TextFieldType.EMAIL,
                                    keyboardType: TextInputType.emailAddress,
                                    controller: emailController,
                                    focus: emailFocusNode,
                                    nextFocus: passWordFocusNode,
                                  ),
                                  16.height,
                                  Text('Contact Number',
                                      style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: waInputDecoration(
                                      hint: 'Enter your phone number',
                                    ),
                                    textFieldType: TextFieldType.PHONE,
                                    keyboardType: TextInputType.phone,
                                    controller: contactNumberController,
                                    focus: contactNumberFocusNode,
                                  ),
                                  16.height,
                                  Text("Password",
                                      style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: waInputDecoration(
                                        hint: 'Enter your password here',
                                        prefixIcon: Icons.lock_outline),
                                    suffixIconColor: WAPrimaryColor,
                                    textFieldType: TextFieldType.PASSWORD,
                                    isPassword: true,
                                    keyboardType: TextInputType.visiblePassword,
                                    controller: passwordController,
                                    focus: passWordFocusNode,
                                    nextFocus: confirmPassWordFocusNode,
                                  ),
                                  16.height,
                                  Text("Pin", style: boldTextStyle(size: 14)),
                                  8.height,
                                  AppTextField(
                                    decoration: waInputDecoration(
                                        hint: '4 digit pin number',
                                        prefixIcon: Icons.lock_outline),
                                    suffixIconColor: WAPrimaryColor,
                                    textFieldType: TextFieldType.PASSWORD,
                                    isPassword: true,
                                    keyboardType: TextInputType.visiblePassword,
                                    controller: passwordController,
                                    focus: confirmPassWordFocusNode,
                                  ),
                                  30.height,
                                  AppButton(
                                          text: "Register Account",
                                          color: WAPrimaryColor,
                                          textColor: Colors.white,
                                          shapeBorder: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(30)),
                                          width: context.width(),
                                          onTap: () {
                                            WAVerificationScreen()
                                                .launch(context);
                                          })
                                      .paddingOnly(
                                          left: context.width() * 0.1,
                                          right: context.width() * 0.1),
                                  30.height,
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text('Already have an account?',
                                          style: primaryTextStyle(
                                              color: Colors.grey)),
                                      4.width,
                                      Text('Log In here',
                                          style: boldTextStyle(
                                              color: Colors.black)),
                                    ],
                                  ).onTap(() {
                                    finish(context);
                                  }).center(),
                                ],
                              ),
                            )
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
                SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
