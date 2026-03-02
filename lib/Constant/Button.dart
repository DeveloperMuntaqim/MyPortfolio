// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';

import '../Helper/Helpers.dart';
import 'MyText.dart';

class Button extends StatelessWidget {
  final String text;
  final double fontsize;
  final Color background;
  final Color color;
  final Function onTap;
  final bool isLoading;
  final bool shadow;
  final bool bold;
  final double? width;
  final String? keyName;

  bool IsBorder;
  Button(
      {super.key,
      this.IsBorder = false,
      required this.text,
      this.background = Colors.black87,
      this.fontsize = 18,
      required this.onTap,
      this.isLoading = false,
      this.shadow = false,
      this.bold = true,
      this.color = Colors.white,
      this.width = double.infinity,
      this.keyName});

  @override
  Widget build(BuildContext context) {
    return
        // CustomVisibilityButton(
        //   keyName: keyName ?? "btn_add",
        //   child:
        GestureDetector(
      onTap: () {
        if (!isLoading) {
          onTap();
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: background,
          gradient: LinearGradient(
            colors: [
              Color(Helpers.primaryColor), // Start color
              Colors.black,
            ],
            begin: Alignment.centerLeft,
            end: Alignment.centerRight,
          ),
          borderRadius: IsBorder == true
              ? BorderRadius.circular(10)
              : BorderRadius.circular(30),
        ),
        padding: EdgeInsets.symmetric(vertical: 14),
        width: width,
        child: MyText(
          color: color,
          text: isLoading ? "Please Wait..." : text,
          // text: text,
          fontWeight: bold ? FontWeight.bold : FontWeight.normal,
          fontSize: fontsize,
          align: TextAlign.center,
        ),
      ),
      // ),
    );
  }
}
