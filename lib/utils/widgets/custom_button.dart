import 'package:auto_size_text/auto_size_text.dart';
import 'package:devperstudio_user_app/utils/WAColors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import '../my_theme.dart';


class CustomButton {
  /// **Custom Elevated Button**
  static Widget customElevatedButton({
    required String text,
    required VoidCallback onPressed,
    double? height = 40,
    double? width,
    Color? backgroundColor,
    Color? textColor = Colors.white,
    double? fontSize,
    FontWeight? fontWeight = FontWeight.w700,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? WAPrimaryColor,
        fixedSize: Size(width ?? MyTheme.width, height!),
        minimumSize: Size(width ?? MyTheme.width, height),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5.0),
        ),
        elevation: 0,
      ),
      onPressed: onPressed,
      child: AutoSizeText(
        text,
        minFontSize: 10,
        overflow: TextOverflow.ellipsis,
        maxLines: 1,
        style: TextStyle(
          color: textColor,
          fontSize: fontSize,
          fontWeight: fontWeight,

        ),
      ),
    );
  }

  /// **Custom Elevated Button with Image Icon**
  static Widget customElevatedButtonWithIcon({
    required String text,
    required VoidCallback onPressed,
    double? height = 40,
    double? width,
    Color? backgroundColor,
    Color? textColor,
    double? fontSize = 14,
    FontWeight? fontWeight = FontWeight.w700,
    required String iconPath,
    double? iconSize = 20,
    double? spacing = 8,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? MyTheme.white,
        fixedSize: Size(width ?? MyTheme.width, height!),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5.0),
        ),
        elevation: 0,
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (iconPath.endsWith('.svg'))
            SvgPicture.asset(iconPath, height: iconSize, width: iconSize)
          else
            Image.asset(iconPath, height: iconSize, width: iconSize),
          SizedBox(width: spacing),
          Text(
            text,
            style: TextStyle(
              color: textColor ?? Colors.black,
              fontSize: fontSize,
              fontWeight: fontWeight,
            ),
          ),
        ],
      ),
    );
  }

  /// **Custom Elevated Button with Prefix Icon**
  static Widget customElevatedButtonWithPrefixIcon({
    required String text,
    required VoidCallback onPressed,
    double? height = 40,
    double? width,
    Color? backgroundColor,
    Color? textColor,
    Color? iconColor,
    double? fontSize = 14,
    FontWeight? fontWeight = FontWeight.w700,
    required IconData icon,
    double? iconSize = 20,
    double? spacing = 8,
  }) {
    return ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor ?? MyTheme.white,
        fixedSize: Size(width ?? MyTheme.width, height!),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(5.0),
        ),
        elevation: 0,
      ),
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            text,
            style: TextStyle(
              color: textColor ?? Colors.black,
              fontSize: fontSize,
              fontWeight: fontWeight,
            ),
          ),
          Icon(icon,color: iconColor,)
        ],
      ),
    );
  }
}
