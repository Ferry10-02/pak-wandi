import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class FormMahasiswaPage extends StatefulWidget {
  final Map<String, dynamic>? data;

  const FormMahasiswaPage({
    super.key,
    this.data,
  });

  @override
  State<FormMahasiswaPage> createState() => _FormMahasiswaPageState();
}

class _FormMahasiswaPageState extends State<FormMahasiswaPage> {
  final TextEditingController nimController = TextEditingController();
  final TextEditingController namaController = TextEditingController();
  final TextEditingController jurusanController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController mkController = TextEditingController();

  bool isLoading = false;

  final String baseUrl = "http://localhost/flutter_api";

  @override
  void initState() {
    super.initState();

    // MODE EDIT → isi form
    if (widget.data != null) {
      nimController.text = widget.data!['nim'] ?? '';
      namaController.text = widget.data!['nama'] ?? '';
      jurusanController.text = widget.data!['jurusan'] ?? '';
      emailController.text = widget.data!['email'] ?? '';
      mkController.text = widget.data!['mata_kuliah'] ?? '';
    }
  }

  Future<void> submit() async {
    if (nimController.text.isEmpty || namaController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("NIM dan Nama wajib diisi")),
      );
      return;
    }

    setState(() => isLoading = true);

    final bool isEdit = widget.data != null;
    final String url = isEdit
        ? "$baseUrl/update_mahasiswa.php"
        : "$baseUrl/add_mahasiswa.php";

    try {
      await http.post(
        Uri.parse(url),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "nim": nimController.text,
          "nama": namaController.text,
          "jurusan": jurusanController.text,
          "email": emailController.text,
          "mata_kuliah": mkController.text,
        }),
      );

      if (!mounted) return;
      Navigator.pop(context, true);
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Gagal menyimpan data")),
      );
    } finally {
      if (mounted) setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bool isEdit = widget.data != null;

    return Scaffold(
      appBar: AppBar(
        title: Text(isEdit ? "Edit Mahasiswa" : "Tambah Mahasiswa"),
        backgroundColor: Colors.purple.shade600,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            TextField(
              controller: nimController,
              enabled: !isEdit, // NIM tidak boleh diubah saat edit
              decoration: const InputDecoration(
                labelText: "NIM",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: namaController,
              decoration: const InputDecoration(
                labelText: "Nama",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: jurusanController,
              decoration: const InputDecoration(
                labelText: "Jurusan",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                labelText: "Email",
              ),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: mkController,
              decoration: const InputDecoration(
                labelText: "Mata Kuliah",
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.purple,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              onPressed: isLoading ? null : submit,
              child: isLoading
                  ? const CircularProgressIndicator(color: Colors.white)
                  : const Text(
                      "Simpan",
                      style: TextStyle(fontSize: 16),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
