import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class InputNilaiPage extends StatefulWidget {
  final List<Map<String, dynamic>>? mahasiswaList;

  const InputNilaiPage({
    super.key,
    this.mahasiswaList,
  });

  @override
  State<InputNilaiPage> createState() => _InputNilaiPageState();
}

class _InputNilaiPageState extends State<InputNilaiPage> {
  List<Map<String, dynamic>> mahasiswaList = [];
  bool isLoading = true;
  String? errorMessage;

  final String baseUrl = 'http://localhost/flutter_api'; // ganti ke 10.0.2.2 jika pakai emulator

  @override
  void initState() {
    super.initState();
    if (widget.mahasiswaList != null && widget.mahasiswaList!.isNotEmpty) {
      setState(() {
        mahasiswaList = widget.mahasiswaList!;
        isLoading = false;
      });
    } else {
      fetchNilai();
    }
  }

  // ================= GET DATA =================
  Future<void> fetchNilai() async {
    try {
      print('🔄 Loading dari: $baseUrl/get_nilai_dosen.php');
      final response =
          await http.get(Uri.parse('$baseUrl/get_nilai_dosen.php')).timeout(
        const Duration(seconds: 10),
        onTimeout: () {
          throw Exception('Timeout - Server tidak merespon');
        },
      );

      print('✅ Status Code: ${response.statusCode}');
      print('📄 Response: ${response.body}');

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        setState(() {
          mahasiswaList =
              List<Map<String, dynamic>>.from(decoded);
          isLoading = false;
          errorMessage = null;
          print('✅ Data berhasil dimuat: ${mahasiswaList.length} item');
        });
      } else {
        throw Exception('Error: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error: $e');
      setState(() {
        isLoading = false;
        errorMessage = 'Error: $e\n\nPastikan:\n1. Backend sudah running\n2. URL benar: $baseUrl/get_nilai_dosen.php\n3. Database sudah setup';
      });
    }
  }

  // ================= UPDATE NILAI =================
  Future<void> updateNilai(
    int idNilai,
    int tugas,
    int uts,
    int uas,
  ) async {
    await http.post(
      Uri.parse('$baseUrl/update_nilai.php'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'id_nilai': idNilai,
        'nilai_tugas': tugas,
        'nilai_uts': uts,
        'nilai_uas': uas,
      }),
    );

    fetchNilai();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Input Nilai'),
        backgroundColor: Colors.purple.shade600,
        actions: [
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () {
              setState(() {
                isLoading = true;
                errorMessage = null;
              });
              fetchNilai();
            },
          )
        ],
      ),
      body: isLoading
          ? const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircularProgressIndicator(),
                  SizedBox(height: 16),
                  Text('Loading data...'),
                ],
              ),
            )
          : errorMessage != null
              ? Center(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.error_outline,
                            size: 64, color: Colors.red),
                        const SizedBox(height: 16),
                        Text(
                          errorMessage!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontSize: 14),
                        ),
                        const SizedBox(height: 16),
                        ElevatedButton.icon(
                          onPressed: () {
                            setState(() {
                              isLoading = true;
                              errorMessage = null;
                            });
                            fetchNilai();
                          },
                          icon: const Icon(Icons.refresh),
                          label: const Text('Coba Lagi'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.purple.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
              : mahasiswaList.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Icon(Icons.inbox,
                              size: 64, color: Colors.grey),
                          const SizedBox(height: 16),
                          const Text('Belum ada data nilai'),
                          const SizedBox(height: 16),
                          ElevatedButton.icon(
                            onPressed: () {
                              setState(() {
                                isLoading = true;
                                errorMessage = null;
                              });
                              fetchNilai();
                            },
                            icon: const Icon(Icons.refresh),
                            label: const Text('Reload'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.purple.shade600,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: mahasiswaList.length,
              itemBuilder: (context, index) {
                final mhs = mahasiswaList[index];
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            CircleAvatar(
                              backgroundColor: Colors.purple.shade600,
                              child: Text(
                                mhs['nama'][0],
                                style: const TextStyle(color: Colors.white),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  mhs['nama'],
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                Text(
                                  'NIM: ${mhs['nim']}',
                                  style: const TextStyle(fontSize: 12),
                                ),
                              ],
                            )
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text(
                          mhs['mata_kuliah'],
                          style: const TextStyle(fontSize: 12),
                        ),
                        const SizedBox(height: 10),
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: Colors.orange.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                      color: Colors.orange.shade300),
                                ),
                                child: Text(
                                  'Nilai Akhir: ${mhs['nilai_akhir']} (${mhs['grade']})',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.orange.shade700,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton.icon(
                              onPressed: () {
                                showEditDialog(context, mhs);
                              },
                              icon: const Icon(Icons.edit, size: 16),
                              label: const Text('Edit'),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.purple.shade600,
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  // ================= DIALOG EDIT =================
  void showEditDialog(BuildContext context, Map<String, dynamic> mhs) {
    final tugasCtrl =
        TextEditingController(text: mhs['nilai_tugas'].toString());
    final utsCtrl =
        TextEditingController(text: mhs['nilai_uts'].toString());
    final uasCtrl =
        TextEditingController(text: mhs['nilai_uas'].toString());

    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text('Edit Nilai - ${mhs['nama']}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: tugasCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Nilai Tugas'),
            ),
            TextField(
              controller: utsCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Nilai UTS'),
            ),
            TextField(
              controller: uasCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Nilai UAS'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Batal'),
          ),
          ElevatedButton(
            onPressed: () {
              updateNilai(
                int.parse(mhs['id_nilai']),
                int.parse(tugasCtrl.text),
                int.parse(utsCtrl.text),
                int.parse(uasCtrl.text),
              );
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.purple.shade600,
            ),
            child: const Text('Simpan'),
          ),
        ],
      ),
    );
  }
}
