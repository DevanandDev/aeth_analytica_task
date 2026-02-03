import 'package:flutter/material.dart';
import 'package:productlist/provider/auth_provider.dart';
import 'package:productlist/provider/product_provider.dart';
import 'package:productlist/screens/login_screen.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: MyLoginPage(), debugShowCheckedModeBanner: false);
  }
}
