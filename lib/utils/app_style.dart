import 'package:flutter/material.dart';

import 'app_color.dart';

class AppStyle {
  static const TextStyle semibold18blackColor = TextStyle(
    color:AppColor.blackColor,
    fontSize: 18,
    fontWeight: FontWeight.w600,


  );
  static const TextStyle white18Bold = TextStyle(
    color: AppColor.whiteColor,
    fontSize: 18,
    fontWeight: FontWeight.w200,
  );
  static const TextStyle blackBrown15Bold = TextStyle(
    fontSize: 15,
    fontWeight: FontWeight.bold,
    color: AppColor.blackColor,
  );
  static const TextStyle whiteColorBold = TextStyle(
    fontSize: 20,
    fontWeight: FontWeight.bold,
    color: AppColor.whiteColor,
  );
  static const TextStyle blackBrown18Bold = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColor.blackColor,
  );
  static const TextStyle darkChocolateBrown18Bold = TextStyle(
    fontSize: 18,
    fontWeight: FontWeight.bold,
    color: AppColor.darkChocolateBrown,
  );
}