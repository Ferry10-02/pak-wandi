import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class NilaiHasilPage extends StatefulWidget {
  final String nim; // NIM mahasiswa (WAJIB DIKIRIM)

  const NilaiHasilPage({
    super.key,
    required this.nim,
  });

  @override
  State<NilaiHasilPage> createState() => _NilaiHasilPageState();
}

class _NilaiHasilPageState extends State<NilaiHasilPage> {
  List<Map<String, dynamic>> nilaiList = [];
  bool isLoading = true;

  // GANTI JIKA REAL DEVICE
  final String baseUrl = 'http://127.0.0.1/flutter_api';

  @override
  void initState() {
    super.initState();
    fetchNilaiMahasiswa();
  }

  // ================= FETCH DATA =================
  Future<void> fetchNilaiMahasiswa() async {
    try {
      final response = await http.get(
        Uri.parse(
          '$baseUrl/get_nilai_mahasiswa.php?nim=${widget.nim}',
        ),
      );

      if (response.statusCode == 200) {
        final decoded = json.decode(response.body);
        setState(() {
          nilaiList = List<Map<String, dynamic>>.from(decoded);
          isLoading = false;
        });
      } else {
        throw Exception('Gagal load data');
      }
    } catch (e) {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (isLoading) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    if (nilaiList.isEmpty) {
      return const Scaffold(
        body: Center(child: Text('Belum ada nilai')),
      );
    }

    double totalNilai =
        nilaiList.fold(0.0, (sum, n) => sum + double.parse(n['nilai_akhir'].toString()));
    double rataRata = totalNilai / nilaiList.length;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nilai Hasil'),
        backgroundColor: Colors.blue.shade600,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ================= SUMMARY =================
            Container(
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade600, Colors.blue.shade400],
                ),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Ringkasan Nilai',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _summaryItem(
                        rataRata.toStringAsFixed(2),
                        'Rata-Rata',
                      ),
                      _summaryItem(
                        nilaiList.length.toString(),
                        'Mata Kuliah',
                      ),
                      _summaryItem(
                        nilaiList
                            .where((n) =>
                                n['grade'] == 'A' || n['grade'] == 'A-')
                            .length
                            .toString(),
                        'Nilai A',
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ================= DETAIL =================
            Padding(
              padding: const EdgeInsets.all(12),
              child: ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: nilaiList.length,
                itemBuilder: (context, index) {
                  final nilai = nilaiList[index];
                  return Card(
                    elevation: 3,
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: ExpansionTile(
                      leading: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _getGradeColor(nilai['grade']),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          nilai['grade'],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                            fontSize: 12,
                          ),
                        ),
                      ),
                      title: Text(
                        nilai['mata_kuliah'],
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            children: [
                              _buildNilaiItem(
                                'Nilai Tugas',
                                nilai['nilai_tugas'].toString(),
                                Colors.blue,
                              ),
                              _buildNilaiItem(
                                'Nilai UTS',
                                nilai['nilai_uts'].toString(),
                                Colors.orange,
                              ),
                              _buildNilaiItem(
                                'Nilai UAS',
                                nilai['nilai_uas'].toString(),
                                Colors.purple,
                              ),
                              const SizedBox(height: 12),
                              Container(
                                padding: const EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.green.shade50,
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(
                                    color: Colors.green.shade300,
                                  ),
                                ),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text(
                                      'Nilai Akhir',
                                      style: TextStyle(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                    Text(
                                      double.parse(
                                              nilai['nilai_akhir'].toString())
                                          .toStringAsFixed(2),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        color: Colors.green.shade700,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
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
      ),
    );
  }

  // ================= HELPER =================
  Widget _summaryItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }

  Widget _buildNilaiItem(String label, String value, Color color) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: color,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Color _getGradeColor(String grade) {
    if (grade == 'A' || grade == 'A-') return Colors.green;
    if (grade == 'B+') return Colors.blue;
    if (grade == 'B') return Colors.orange;
    return Colors.red;
  }
}
