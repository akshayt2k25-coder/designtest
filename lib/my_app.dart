import 'package:design/features/authentication/screens/login_auth_screen.dart';

import 'package:design/utils/contstants/theme/theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get_navigation/src/root/get_material_app.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      darkTheme: UAppTheme.darkTheme,
      themeMode: ThemeMode.system,
      theme: UAppTheme.lightTheme,
      home: LoginAuthScreen(),
    );
  }
}
