import 'package:flutter/material.dart';

class Config {
  static MediaQueryData? mediaQueryData;
  static double? screenWidth;
  static double? screenHeight;

  void init(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);

    screenWidth = mediaQueryData!.size.width;

    screenHeight = mediaQueryData!.size.height;
  }

  static get WidthSize {
    return screenWidth;
  }

  static get HeightSize {
    return screenHeight;
  }

  static const spaceSmall = SizedBox(height: 25);


  static final spaceMedium = SizedBox(height: screenHeight! * 0.05);


  static final spaceBig = SizedBox(height: screenHeight! * 0.08);

}