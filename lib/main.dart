import 'package:flutter/material.dart';
import 'user_list_screen.dart';

// Fungsi utama (main function)
void main() {
  runApp(const MyApp());
}

// Pengenalan Widget Tree: MyApp adalah StatelessWidget root.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Workshop Fullstack Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      // UserListScreen adalah Stateful Widget utama yang akan kita tampilkan.
      home: const UserListScreen(),
    );
  }
}