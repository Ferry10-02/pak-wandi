import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FormMahasiswaPage extends StatefulWidget {
  final Map<String, dynamic>? data;
  const FormMahasiswaPage({super.key, this.data});

  @override
  State<FormMahasiswaPage> createState() => _FormMahasiswaPageState();
}

class _FormMahasiswaPageState extends State<FormMahasiswaPage> {
  final nim = TextEditingController();
  final nama = TextEditingController();
  final jurusan = TextEditingController();
  final email = TextEditingController();
  final mk = TextEditingController();

  final String baseUrl = "http://localhost/flutter_api";

  @override
  void initState() {
    super.initState();
    if (widget.data != null) {
      nim.text = widget.data!['nim'];
      nama.text = widget.data!['nama'];
      jurusan.text = widget.data!['jurusan'] ?? '';
      email.text = widget.data!['email'] ?? '';
      mk.text = widget.data!['mata_kuliah'] ?? '';
    }
  }

  Future<void> submit() async {
    final isEdit = widget.data != null;
    final url = isEdit
        ? "$baseUrl/update_mahasiswa.php"
        : "$baseUrl/add_mahasiswa.php";

    await http.post(
      Uri.parse(url),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "nim": nim.text,
        "nama": nama.text,
        "jurusan": jurusan.text,
        "email": email.text,
        "mata_kuliah": mk.text,
      }),
    );

    Navigator.pop(context, true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title:
            Text(widget.data == null ? "Tambah Mahasiswa" : "Edit Mahasiswa"),
        backgroundColor: Colors.purple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: nim,
              enabled: widget.data == null,
              decoration: const InputDecoration(labelText: "NIM"),
            ),
            TextField(
              controller: nama,
              decoration: const InputDecoration(labelText: "Nama"),
            ),
            TextField(
              controller: jurusan,
              decoration: const InputDecoration(labelText: "Jurusan"),
            ),
            TextField(
              controller: email,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            TextField(
              controller: mk,
              decoration: const InputDecoration(labelText: "Mata Kuliah"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
              ),
              onPressed: submit,
              child: const Text("Simpan"),
            ),
          ],
        ),
      ),
    );
  }
}
