import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'app.dart';

void main() {
  runApp(
    LayoutBuilder(
      builder: (context, constraints) {
        Size designSize;
        if (constraints.maxWidth > 800) {
          designSize = const Size(1700, 1080);
        } else {
          designSize = const Size(375, 812); // Mobile
        }

        return ScreenUtilInit(
          designSize: designSize,
          minTextAdapt: true,
          builder: (context, child) => const MyApp(),
        );
      },
    ),
  );
}
