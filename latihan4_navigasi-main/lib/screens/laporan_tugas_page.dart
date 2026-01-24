import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import '../models/data_models.dart';

class LaporanTugasPage extends StatefulWidget {
  const LaporanTugasPage({super.key});

  @override
  State<LaporanTugasPage> createState() => _LaporanTugasPageState();
}

class _LaporanTugasPageState extends State<LaporanTugasPage> {
  List<Tugas> _tugas = [];

  @override
  void initState() {
    super.initState();
    _loadTugas();
  }

  // ================= LOAD LAPORAN =================
  Future<void> _loadTugas() async {
    final response = await http.get(
      Uri.parse('http://10.0.2.2/flutter_api/get_laporan.php?user_id=2'),
    );

    final data = json.decode(response.body);

    if (data['success'] == true && mounted) {
      setState(() {
        _tugas = (data['data'] as List)
            .map((e) => Tugas.fromJson(e))
            .toList();
      });
    }
  }

  // ================= UPDATE SELESAI =================
  Future<void> _toggleSelesai(int index) async {
    final tugas = _tugas[index];
    final newValue = !tugas.selesai;

    final response = await http.post(
      Uri.parse('http://10.0.2.2/flutter_api/update_tugas_selesai.php'),
      body: {
        'tugas_id': tugas.id.toString(),
        'selesai': newValue ? '1' : '0',
      },
    );

    final data = json.decode(response.body);

    if (data['success'] == true && mounted) {
      setState(() {
        _tugas[index].selesai = newValue;
      });
    }
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Laporan Tugas'), centerTitle: true),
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
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Daftar Tugas:',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 20),
              Expanded(
                child: ListView.builder(
                  itemCount: _tugas.length,
                  itemBuilder: (context, index) {
                    final t = _tugas[index];
                    return Card(
                      color: t.selesai
                          ? Colors.green[800]
                          : const Color(0xFF7494EC),
                      child: ListTile(
                        title: Text(
                          t.deskripsi,
                          style: const TextStyle(color: Colors.white),
                        ),
                        subtitle: t.mataKuliah != null
                            ? Text(
                                'MK: ${t.mataKuliah}',
                                style:
                                    const TextStyle(color: Colors.white70),
                              )
                            : null,
                        leading: Checkbox(
                          value: t.selesai,
                          onChanged: (_) => _toggleSelesai(index),
                          activeColor: Colors.white,
                          checkColor: Colors.black,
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
