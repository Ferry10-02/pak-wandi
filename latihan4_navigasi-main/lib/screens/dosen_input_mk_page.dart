import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/data_models.dart';

class DosenInputMKPage extends StatefulWidget {
  final User user;
  
  DosenInputMKPage({super.key, required this.user});

  @override
  State<DosenInputMKPage> createState() => _DosenInputMKPageState();
}

class _DosenInputMKPageState extends State<DosenInputMKPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _kodeMKController = TextEditingController();
  final TextEditingController _sksController = TextEditingController();

  List<dynamic> mkList = [];
  late String userId;

  @override
  void initState() {
    super.initState();
    userId = widget.user.id.toString();
    loadMK();
  }

  @override
  void dispose() {
    _namaController.dispose();
    _kodeMKController.dispose();
    _sksController.dispose();
    super.dispose();
  }

  // ================= LOAD DATA =================
  Future<void> loadMK() async {
    final response = await http.get(
      Uri.parse(
        'http://localhost/flutter_api/get_mk.php?user_id=$userId',
      ),
    );

    final data = json.decode(response.body);

    if (data['success']) {
      setState(() {
        mkList = data['data'];
      });
    }
  }

  // ================= ADD DATA =================
  Future<void> addMK() async {
    if (_namaController.text.isEmpty ||
        _kodeMKController.text.isEmpty ||
        _sksController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Semua field wajib diisi')),
      );
      return;
    }

    final response = await http.post(
      Uri.parse('http://localhost/flutter_api/add_mk.php'),
      body: {
        'user_id': userId,
        'kode_mk': _kodeMKController.text,
        'nama_mk': _namaController.text,
        'sks': _sksController.text,
      },
    );

    final data = json.decode(response.body);

    if (data['success']) {
      _namaController.clear();
      _kodeMKController.clear();
      _sksController.clear();

      loadMK();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mata kuliah berhasil ditambahkan')),
      );
    }
  }

  // ================= DELETE DATA =================
  Future<void> deleteMK(String id) async {
    await http.post(
      Uri.parse('http://localhost/flutter_api/delete_mk.php'),
      body: {'id': id},
    );
    loadMK();
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Mata Kuliah'),
        backgroundColor: Colors.purple.shade600,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _buildTextField(
                      controller: _namaController,
                      label: 'Nama Mata Kuliah',
                      icon: Icons.book,
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      controller: _kodeMKController,
                      label: 'Kode MK',
                      icon: Icons.code,
                    ),
                    const SizedBox(height: 12),
                    _buildTextField(
                      controller: _sksController,
                      label: 'SKS',
                      icon: Icons.numbers,
                      keyboardType: TextInputType.number,
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: addMK,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.purple.shade600,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Tambah MK'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Daftar Mata Kuliah',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: mkList.length,
              itemBuilder: (context, index) {
                final mk = mkList[index];
                return Card(
                  child: ListTile(
                    title: Text(mk['nama_mk']),
                    subtitle: Text(
                      'Kode: ${mk['kode_mk']} | SKS: ${mk['sks']}',
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => deleteMK(mk['id'].toString()),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.purple),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    );
  }
}
