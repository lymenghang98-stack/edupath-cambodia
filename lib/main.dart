import 'package:flutter/material.dart';

import 'package:mobile_app/app.dart';

import 'package:mobile_app/core/themes/theme_provider.dart';

import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (context) => ThemeProvider(),
      child: const EduPathApp(),
    ),
  );
}
