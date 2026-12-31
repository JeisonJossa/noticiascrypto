import 'package:flutter/material.dart';
import 'package:noticiascrypto/screens/home.dart'; // Importa el archivo home.dart

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false, // Oculta la marca de depuración
      title: 'Noticias Crypto App',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const HomeScreen(), // Muestra la pantalla de inicio de noticias
    );
  }
}
