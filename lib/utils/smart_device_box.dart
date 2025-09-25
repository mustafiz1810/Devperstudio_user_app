import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SmartDeviceBox extends StatelessWidget {
  final String name;
  final String iconPath;
  final bool value;
  void Function(bool)? onChanged;

  SmartDeviceBox({required this.name,required this.iconPath,required this.value,this.onChanged,super.key});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(15.0),
      child: Container(
        decoration: BoxDecoration(
            color:  value?Colors.black.withOpacity(0.7):Colors.grey[200],
        borderRadius: BorderRadius.circular(24)),
        padding: EdgeInsets.symmetric(vertical: 25),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Image.asset(iconPath,scale: 8,color:  value?Colors.white:Colors.black,),
            Row(
              children: [
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 25.0),
                    child: Text(name,style: TextStyle(
                        fontSize: 20,fontWeight: FontWeight.bold,
                      color: value?Colors.white:Colors.black,
                    ),),
                  ),
                ),
                Transform.rotate(
                  angle: pi/2,
                  child: CupertinoSwitch(
                      value: value, onChanged: onChanged),
                )
              ],
            ),
          ],
        ),),
    );
  }
}
