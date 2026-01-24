import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'form_mahasiswa_page.dart';

class LihatMahasiswaPage extends StatefulWidget {
  const LihatMahasiswaPage({super.key});

  @override
  State<LihatMahasiswaPage> createState() => _LihatMahasiswaPageState();
}

class _LihatMahasiswaPageState extends State<LihatMahasiswaPage> {
  List<Map<String, dynamic>> mahasiswaList = [];
  bool isLoading = true;
  String searchQuery = '';

  final String baseUrl = "http://localhost/flutter_api";

  @override
  void initState() {
    super.initState();
    fetchMahasiswa();
  }

  Future<void> fetchMahasiswa() async {
    try {
      final response =
          await http.get(Uri.parse("$baseUrl/get_mahasiswa.php"));
      final jsonData = jsonDecode(response.body);

      if (jsonData['status'] == true) {
        setState(() {
          mahasiswaList =
              List<Map<String, dynamic>>.from(jsonData['data']);
          isLoading = false;
        });
      } else {
        setState(() => isLoading = false);
      }
    } catch (_) {
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final filteredList = mahasiswaList
        .where((mhs) =>
            (mhs['nama'] ?? '').toString().isNotEmpty &&
            (mhs['nim'] ?? '').toString().isNotEmpty)
        .where((mhs) {
          final nama = mhs['nama'].toString().toLowerCase();
          final nim = mhs['nim'].toString().toLowerCase();
          return nama.contains(searchQuery.toLowerCase()) ||
              nim.contains(searchQuery.toLowerCase());
        })
        .toList();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Lihat Mahasiswa'),
        backgroundColor: Colors.purple.shade600,
      ),

      // ➕ TOMBOL TAMBAH (BAWAH)
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.purple,
        child: const Icon(Icons.add),
        onPressed: () async {
          final res = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const FormMahasiswaPage(),
            ),
          );
          if (res == true) fetchMahasiswa();
        },
      ),

      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => searchQuery = v),
              decoration: InputDecoration(
                hintText: 'Cari nama atau NIM...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: searchQuery.isNotEmpty
                    ? IconButton(
                        icon: const Icon(Icons.clear),
                        onPressed: () => setState(() => searchQuery = ''),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
            ),
          ),
          Expanded(
            child: isLoading
                ? const Center(child: CircularProgressIndicator())
                : filteredList.isEmpty
                    ? const Center(child: Text("Mahasiswa tidak ditemukan"))
                    : ListView.builder(
                        itemCount: filteredList.length,
                        itemBuilder: (context, index) {
                          final mhs = filteredList[index];
                          final nama = mhs['nama'].toString();

                          return Card(
                            margin: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 6),
                            child: ExpansionTile(
                              leading: CircleAvatar(
                                backgroundColor: Colors.purple,
                                child: Text(
                                  nama.characters.first.toUpperCase(),
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                              title: Text(nama),
                              subtitle: Text("NIM: ${mhs['nim']}"),
                              children: [
                                ListTile(
                                  leading: const Icon(Icons.school),
                                  title: Text(mhs['jurusan'] ?? '-'),
                                ),
                                ListTile(
                                  leading: const Icon(Icons.email),
                                  title: Text(mhs['email'] ?? '-'),
                                ),
                                ListTile(
                                  leading: const Icon(Icons.book),
                                  title: Text(mhs['mata_kuliah'] ?? '-'),
                                ),

                                // ✏️ TOMBOL EDIT
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton.icon(
                                    icon: const Icon(Icons.edit),
                                    label: const Text("Edit"),
                                    onPressed: () async {
                                      final res = await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              FormMahasiswaPage(data: mhs),
                                        ),
                                      );
                                      if (res == true) fetchMahasiswa();
                                    },
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
          ),
        ],
      ),
    );
  }
}
