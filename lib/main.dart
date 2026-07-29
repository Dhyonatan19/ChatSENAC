import 'package:flutter/material.dart';
import 'package:primeiro_app/Utilitarios/TiposFontes.dart';
import 'package:primeiro_app/paginas/login.dart' show Login;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(child: Login()),
      ),
    );
  }
}

