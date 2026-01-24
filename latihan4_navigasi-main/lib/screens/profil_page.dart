import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/data_models.dart';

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

  final String baseUrl = 'http://127.0.0.1/flutter_api';

  @override
  void initState() {
    super.initState();
    _loadProfil();
  }

  // ================= LOAD PROFIL =================
  Future<void> _loadProfil() async {
    try {
      final response = await http.get(
        Uri.parse(
          '$baseUrl/get_user_profile.php?user_id=${widget.user.id}&role=${widget.user.role}',
        ),
      );

      if (response.statusCode == 200) {
        final json = jsonDecode(response.body);

        if (json['success'] == true && json['data'] != null) {
          final data = json['data'];

          setState(() {
            _namaController.text = data['nama'] ?? '';
            _emailController.text = widget.user.email;
            _nimController.text = data['nim'] ?? '';
            _jurusanController.text = data['jurusan'] ?? '';
            _semesterController.text = data['semester'] ?? '';
            _isLoading = false;
          });
        } else {
          _isLoading = false;
        }
      }
    } catch (e) {
      _isLoading = false;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Gagal memuat profil')),
      );
    }
  }

  // ================= SAVE PROFIL =================
  Future<void> _saveProfil() async {
    try {
      final response = await http.post(
        Uri.parse('$baseUrl/update_user_profile.php'),
        body: {
          'user_id': widget.user.id.toString(),
          'role': widget.user.role,
          'nama': _namaController.text,
          'nim': _nimController.text,
          'jurusan': _jurusanController.text,
          'semester': _semesterController.text,
        },
      );

      final json = jsonDecode(response.body);

      if (json['success'] == true) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Profil berhasil disimpan')),
        );
      } else {
        throw Exception('Gagal menyimpan');
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Gagal menyimpan profil')),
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
            onPressed: _saveProfil,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              const CircleAvatar(
                radius: 50,
                backgroundColor: Colors.blue,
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
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  prefixIcon: Icon(Icons.email),
                ),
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
                  labelText: 'Jurusan / Prodi',
                  prefixIcon: Icon(Icons.school),
                ),
              ),
              const SizedBox(height: 10),

              if (widget.user.role == 'mahasiswa')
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
    );
  }
}
