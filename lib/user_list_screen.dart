import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'user_model.dart';
import 'dart:developer';

// Stateless vs Stateful Widget:
// UserListScreen adalah StatefulWidget karena 'state' (data user dan judul) akan berubah.
class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  // State 1: Daftar pengguna (Dart Collection: List)
  List<User> _users = [];
  // State 2: Judul halaman yang bisa diubah (Dart Fundamental: String)
  String _pageTitle = 'Daftar Pengguna (Original)';
  // State 3: Status loading
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchUsers();
  }

  // Dart Async: Fungsi Asinkron untuk mengambil data dari API
  Future<void> _fetchUsers() async {
    setState(() {
      _isLoading = true;
    });

    final uri = Uri.parse('https://jsonplaceholder.typicode.com/users');

    try {
      // Menggunakan await untuk menunggu hasil HTTP request
      final response = await http.get(uri);

      if (response.statusCode == 200) {
        // Data berhasil diambil.
        // Dart Collection: Menggunakan jsonDecode untuk mengubah JSON string menjadi List<Map<String, dynamic>>
        final List<dynamic> jsonList = jsonDecode(response.body);

        // Map setiap item di List JSON menjadi objek User (menggunakan User.fromJson)
        final List<User> loadedUsers = jsonList.map((json) => User.fromJson(json)).toList();

        // Memperbarui State, yang akan memicu pembangunan ulang (rebuild) Widget.
        // Stateful: Memanggil setState()
        setState(() {
          _users = loadedUsers;
          _isLoading = false;
        });

      } else {
        log('Gagal memuat pengguna: Status Code ${response.statusCode}');
        setState(() {
          _isLoading = false;
        });
      }
    } catch (e) {
      log('Terjadi error saat fetch: $e');
      setState(() {
        _isLoading = false;
      });
    }
  }

  // Fungsi untuk mengubah judul halaman
  void _changeTitle() {
    // Stateful: Memanggil setState() untuk mengubah State dan memperbarui UI.
    setState(() {
      if (_pageTitle == 'Daftar Pengguna (Original)') {
        _pageTitle = 'Judul Sudah Diubah!';
      } else {
        _pageTitle = 'Daftar Pengguna (Original)';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Judul halaman menggunakan State (_pageTitle)
      appBar: AppBar(
        title: Text(_pageTitle),
        actions: [
          // Tombol untuk memicu perubahan State.
          IconButton(
            icon: const Icon(Icons.change_circle),
            onPressed: _changeTitle, // Panggil fungsi yang menggunakan setState
            tooltip: 'Ganti Judul',
          ),
        ],
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : _users.isEmpty
          ? const Center(child: Text('Tidak ada pengguna ditemukan.'))
          : ListView.builder(
        // 6. Widget Tree: ListView.builder adalah widget yang efisien.
        itemCount: _users.length,
        itemBuilder: (context, index) {
          final user = _users[index];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text(user.id.toString())),
              // Menampilkan data user (Dart Fundamental: String, Int)
              title: Text(user.name),
              subtitle: Text(user.email),
              // Dart Fundamental: Control Flow (if - dalam bentuk ternary operator)
              trailing: user.id.isEven ? const Icon(Icons.check) : null,
            ),
          );
        },
      ),
      // Floating Action Button untuk memicu perubahan state atau memuat ulang.
      floatingActionButton: FloatingActionButton(
        onPressed: _fetchUsers,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}