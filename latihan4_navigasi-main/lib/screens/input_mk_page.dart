import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/data_models.dart';

class InputMKPage extends StatefulWidget {
  final User user; // ✅ USER DOSEN DARI LOGIN

  const InputMKPage({
    super.key,
    required this.user,
  });

  @override
  State<InputMKPage> createState() => _InputMKPageState();
}

class _InputMKPageState extends State<InputMKPage> {
  final TextEditingController _mkController = TextEditingController();
  List<MataKuliah> _mataKuliah = [];

  @override
  void initState() {
    super.initState();
    _loadMataKuliah();
  }

  // ================= LOAD MK =================
  Future<void> _loadMataKuliah() async {
    final response = await http.get(
      Uri.parse(
        'http://10.0.2.2/flutter_api/get_mata_kuliah.php?user_id=${widget.user.id}',
      ),
    );

    final data = json.decode(response.body);

    if (data['success'] == true && mounted) {
      setState(() {
        _mataKuliah = (data['data'] as List)
            .map((e) => MataKuliah.fromJson(e))
            .toList();
      });
    }
  }

  // ================= ADD MK =================
  Future<void> _addMK() async {
    if (_mkController.text.isEmpty) return;

    final response = await http.post(
      Uri.parse('http://10.0.2.2/flutter_api/add_mata_kuliah.php'),
      body: {
        'user_id': widget.user.id.toString(), // ✅ DOSEN LOGIN
        'kode_mk': '-',
        'nama_mk': _mkController.text,
        'sks': '3',
      },
    );

    final data = json.decode(response.body);

    if (data['success'] == true && mounted) {
      _mkController.clear();
      _loadMataKuliah();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data['message'])),
      );
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    // 🔒 PROTEKSI ROLE
    if (widget.user.role != 'dosen') {
      return const Scaffold(
        body: Center(child: Text('Akses ditolak')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Mata Kuliah'),
        centerTitle: true,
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
          child: Column(
            children: [
              TextField(
                controller: _mkController,
                decoration: const InputDecoration(
                  labelText: 'Nama Mata Kuliah',
                  prefixIcon: Icon(Icons.book, color: Color(0xFF7494EC)),
                ),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: _addMK,
                child: const Text('Tambah MK'),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: _mataKuliah.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: const Color(0xFF7494EC),
                      child: ListTile(
                        title: Text(
                          _mataKuliah[index].namaMk,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
