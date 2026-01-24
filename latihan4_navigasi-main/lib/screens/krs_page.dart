import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class KRSPage extends StatefulWidget {
  const KRSPage({super.key});

  @override
  State<KRSPage> createState() => _KRSPageState();
}

class _KRSPageState extends State<KRSPage> {
  List<dynamic> krsList = [];
  final String mahasiswaId = "2"; // nanti ganti dari user login

  Future<void> loadKRS() async {
    try {
      final response = await http.get(
        Uri.parse(
          'http://10.0.2.2/flutter_api/get_krs.php?mahasiswa_id=$mahasiswaId',
        ),
      );

      final data = json.decode(response.body);

      if (data['success'] == true && mounted) {
        setState(() {
          krsList = data['data'];
        });
      }
    } catch (e) {
      debugPrint('ERROR KRS: $e');
    }
  }

  @override
  void initState() {
    super.initState();
    loadKRS();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KRS Saya'),
      ),
      body: krsList.isEmpty
          ? const Center(child: Text('Belum ada mata kuliah diambil'))
          : ListView.builder(
              itemCount: krsList.length,
              itemBuilder: (context, index) {
                final mk = krsList[index];
                return Card(
                  child: ListTile(
                    title: Text(mk['nama_mk']),
                    subtitle: Text(
                      'Kode: ${mk['kode_mk']} | SKS: ${mk['sks']}',
                    ),
                  ),
                );
              },
            ),
    );
  }
}
