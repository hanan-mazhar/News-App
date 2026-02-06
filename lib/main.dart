import 'package:flutter/material.dart';
import 'package:khabarnama/Screens/HomeScreen.dart';


void main(){
  runApp(Khabarnama());
}

class Khabarnama extends StatelessWidget{
  const Khabarnama({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
  primaryColor: Color(0xFF0F9D58),
  appBarTheme: AppBarThemeData(
    backgroundColor: Color(0xFF0F9D58),
    foregroundColor: Colors.white,
    centerTitle: false
  )
),

      title: 'Khabarnama App',
      home: Homescreen(),
    );
  }


}