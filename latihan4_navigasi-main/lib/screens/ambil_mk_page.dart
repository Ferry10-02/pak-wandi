import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:http/http.dart' as http;

class AmbilMKPage extends StatefulWidget {
  const AmbilMKPage({super.key});

  @override
  State<AmbilMKPage> createState() => _AmbilMKPageState();
}

class _AmbilMKPageState extends State<AmbilMKPage> {
  List mkList = [];
  final String mahasiswaId = "2"; // GANTI dari user login

  Future<void> loadMK() async {
    final res = await http.get(
      Uri.parse('http://10.0.2.2/flutter_api/get_mk_all.php'),
    );
    final data = json.decode(res.body);
    if (data['success']) {
      setState(() => mkList = data['data']);
    }
  }

  Future<void> ambilMK(String mkId) async {
    final res = await http.post(
      Uri.parse('http://10.0.2.2/flutter_api/add_krs.php'),
      body: {
        'mahasiswa_id': mahasiswaId,
        'mk_id': mkId,
      },
    );
    final data = json.decode(res.body);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(data['message'])),
    );
  }

  @override
  void initState() {
    super.initState();
    loadMK();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ambil Mata Kuliah')),
      body: ListView.builder(
        itemCount: mkList.length,
        itemBuilder: (context, index) {
          final mk = mkList[index];
          return Card(
            child: ListTile(
              title: Text(mk['nama_mk']),
              subtitle: Text(
                'Kode: ${mk['kode_mk']} | SKS: ${mk['sks']}',
              ),
              trailing: ElevatedButton(
                onPressed: () => ambilMK(mk['id'].toString()),
                child: const Text('Ambil'),
              ),
            ),
          );
        },
      ),
    );
  }
}
