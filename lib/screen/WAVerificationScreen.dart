import 'dart:convert';

import 'package:devperstudio_user_app/utils/WAColors.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart';
import 'package:nb_utils/nb_utils.dart';
import 'package:otp_text_field/otp_field.dart' as otp;
import 'package:otp_text_field/otp_field_style.dart';
import 'package:otp_text_field/style.dart';

import '../app_config.dart';
import '../utils/show_toast.dart';
import 'WADashboardScreen.dart';

class WAVerificationScreen extends StatefulWidget {
  static String tag = '/WAVerificationScreen';

  @override
  WAVerificationScreenState createState() => WAVerificationScreenState();
}

class WAVerificationScreenState extends State<WAVerificationScreen> {
  bool isApiCallProcess = false;
  @override
  void initState() {
    super.initState();
    init();
  }

  Future<void> init() async {
    //
  }

  @override
  void setState(fn) {
    if (mounted) super.setState(fn);
  }

  void otpVerify(String otp) async {
    try {
      Response response = await post(
          Uri.parse('${AppConfig.baseUrl}/customer/verify-otp'),
          headers: {
            "Accept": "application/json"
          },
          body: {
            'otp': otp,
          });
      var data = jsonDecode(response.body.toString());
      if (data["success"] == true) {
        print(data);
        print("successful otp---------");
        // print('created');
        setState(() {
          isApiCallProcess = false;
        });
        showToast(context, data['message']);
        // Navigator.of(context).pushAndRemoveUntil(
        //     MaterialPageRoute(builder: (context) => SignInScreen()),
        //         (Route<dynamic> route) => false);
      } else {
        setState(() {
          isApiCallProcess = false;
        });
        showToast(context, data['message']);
      }
    } catch (e) {
      setState(() {
        isApiCallProcess = false;
      });
    }
  }

  resendCode(selectedValue) async {
    try {
      Response response = await post(
          Uri.parse('${AppConfig.baseUrl}/customer/resend-otp'),
          body: {
            'user_input': selectedValue,
          });
      if (response.statusCode == 200) {
        var data = jsonDecode(response.body.toString());
        print(data);
      } else {
        var data = jsonDecode(response.body.toString());
        showToast(context, data['message']);
      }
    } catch (e) {
      setState(() {
        isApiCallProcess = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        extendBodyBehindAppBar: true,
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: Container(
            margin: EdgeInsets.all(8),
            decoration: boxDecorationWithRoundedCorners(
              backgroundColor: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.withOpacity(0.2)),
            ),
            child: Icon(Icons.arrow_back),
          ).onTap(() {
            finish(context);
          }),
        ),
        body: Container(
          height: context.height(),
          width: context.width(),
          decoration: BoxDecoration(
            image: DecorationImage(
                image: AssetImage('assets/green_bg.jpg'), fit: BoxFit.cover),
          ),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                30.height,
                Image.asset(
                  'assets/wa_verification.png',
                ),
                8.height,
                Text(
                  'Verification',
                  style: boldTextStyle(size: 20),
                  textAlign: TextAlign.center,
                ),
                16.height,
                Text(
                  'We have send a 4 digit verification code to your mail. Please enter the code below to verify it\'s you',
                  style: secondaryTextStyle(),
                  textAlign: TextAlign.center,
                ),
                30.height,
                Wrap(
                  children: [
                    SizedBox(
                      height: 60,
                      child: otp.OTPTextField(
                        length: 4,
                        width: context.width(),
                        fieldWidth: 60,
                        style: boldTextStyle(size: 24),
                        textFieldAlignment: MainAxisAlignment.spaceBetween,
                        fieldStyle: FieldStyle.box,
                        otpFieldStyle: OtpFieldStyle(
                          focusBorderColor: WAPrimaryColor,
                          backgroundColor: Colors.grey.withOpacity(0.1),
                          enabledBorderColor: Colors.transparent,
                        ),
                        onChanged: (value) {},
                        onCompleted: (value) {},
                      ),
                    ),
                  ],
                ),
                16.height,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('I didn\'t get the Code.',
                        style: secondaryTextStyle()),
                    4.width,
                    Text('Resend Code',
                        style: boldTextStyle(color: WAPrimaryColor)),
                  ],
                ),
                16.height,
                SizedBox(
                  width: context.width() * 0.5,
                  child: AppButton(
                      text: "Verify Me",
                      color: WAPrimaryColor,
                      textColor: Colors.white,
                      shapeBorder: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                      width: context.width(),
                      onTap: () {
                        WADashboardScreen().launch(context);
                      }),
                ),
              ],
            ).paddingAll(30),
          ),
        ),
      ),
    );
  }
}
