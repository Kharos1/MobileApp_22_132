// File: main.dart
import 'package:flutter/material.dart';
// ignore: depend_on_referenced_packages
import 'package:bigbike/screens/bike_list_screen.dart'; // Import หน้ารายการรถ

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BigBike Booking',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
        useMaterial3: true,
        fontFamily: 'Itim',
      ),
      home: const BikeListScreen(), // กำหนดให้หน้ารายการรถเป็นหน้าแรก
    );
  }
}
