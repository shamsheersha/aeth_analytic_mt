import 'package:aeth_analytica_mt/providers/auth_provider.dart';
import 'package:aeth_analytica_mt/providers/product_provider.dart';
import 'package:aeth_analytica_mt/screens/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthProvider()),
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.white)),
        debugShowCheckedModeBanner: false,
        home: LoginScreen(),
      ),
    );
  }
}
