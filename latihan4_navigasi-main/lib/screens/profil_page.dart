import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/data_models.dart';
import '../models/data_manager.dart';

class ProfilPage extends StatefulWidget {
  final User user;

  const ProfilPage({
    super.key,
    required this.user,
  });

  @override
  State<ProfilPage> createState() => _ProfilPageState();
}

class _ProfilPageState extends State<ProfilPage> {
  bool _isLoading = true;

  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _jurusanController = TextEditingController();
  final TextEditingController _semesterController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  // ================= LOAD PROFIL =================
  Future<void> _loadData() async {
    try {
      final baseUrl = 'http://127.0.0.1/flutter_api';
      final response = await http.get(
        Uri.parse('$baseUrl/get_user_profile.php?user_id=${widget.user.id}'),
      ).timeout(const Duration(seconds: 5));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success']) {
          final user = data['user'];
          setState(() {
            _namaController.text = user['name'] ?? '';
            _emailController.text = user['email'] ?? '';
            _nimController.text = user['nip'] ?? '';
            _jurusanController.text = user['jurusan'] ?? '';
            _semesterController.text = user['semester'] ?? '';
            _isLoading = false;
          });
          return;
        }
      }
      
      // Fallback: load local data if API fails
      _loadLocalData();
    } catch (e) {
      // Fallback: load local data if API fails
      _loadLocalData();
    }
  }

  // ================= LOAD LOCAL DATA (FALLBACK) =================
  void _loadLocalData() async {
    try {
      final data = await DataManager.loadProfil();

      setState(() {
        _namaController.text = widget.user.name;
        _emailController.text = widget.user.email;
        _nimController.text = data.nim;
        _jurusanController.text = data.jurusan;
        _semesterController.text = data.semester;
        _isLoading = false;
      });
    } catch (e) {
      setState(() => _isLoading = false);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Gagal memuat profil')),
        );
      }
    }
  }

  // ================= SAVE PROFIL =================
  Future<void> _saveData() async {
    try {
      final baseUrl = 'http://127.0.0.1/flutter_api';
      
      final response = await http.post(
        Uri.parse('$baseUrl/update_user_profile.php'),
        body: {
          'user_id': widget.user.id.toString(),
          'name': _namaController.text,
          'nip': _nimController.text,
          'jurusan': _jurusanController.text,
          'semester': _semesterController.text,
        },
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success']) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Profil berhasil disimpan')),
          );
        }
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan profil: $e')),
      );
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _emailController.dispose();
    _nimController.dispose();
    _jurusanController.dispose();
    _semesterController.dispose();
    super.dispose();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.user.role == 'dosen'
              ? 'Profil Dosen'
              : 'Profil Mahasiswa',
        ),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.save),
            onPressed: _saveData,
          ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.white, Color(0xFFE3F2FD)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const CircleAvatar(
                  radius: 50,
                  backgroundColor: Color(0xFF7494EC),
                  child: Icon(Icons.person, size: 50, color: Colors.white),
                ),
                const SizedBox(height: 20),

                TextField(
                  controller: _namaController,
                  decoration: const InputDecoration(
                    labelText: 'Nama',
                    prefixIcon: Icon(Icons.person),
                  ),
                ),
                const SizedBox(height: 10),

                TextField(
                  controller: _emailController,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email),
                  ),
                  readOnly: true,
                ),
                const SizedBox(height: 10),

                TextField(
                  controller: _nimController,
                  decoration: InputDecoration(
                    labelText:
                        widget.user.role == 'dosen' ? 'NIP' : 'NIM',
                    prefixIcon: const Icon(Icons.badge),
                  ),
                ),
                const SizedBox(height: 10),

                TextField(
                  controller: _jurusanController,
                  decoration: const InputDecoration(
                    labelText: 'Jurusan',
                    prefixIcon: Icon(Icons.school),
                  ),
                ),
                const SizedBox(height: 10),

                TextField(
                  controller: _semesterController,
                  decoration: const InputDecoration(
                    labelText: 'Semester',
                    prefixIcon: Icon(Icons.calendar_today),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
