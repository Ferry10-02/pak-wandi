import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:http/http.dart' as http;

import '../models/data_models.dart';

class AturJadwalPage extends StatefulWidget {
  final User user;

  const AturJadwalPage({
    super.key,
    required this.user,
  });

  @override
  State<AturJadwalPage> createState() => _AturJadwalPageState();
}

class _AturJadwalPageState extends State<AturJadwalPage> {
  List<Jadwal> _jadwal = [];
  List<MataKuliah> _mataKuliah = [];

  String? _selectedMK;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  // ================= INIT =================
  @override
  void initState() {
    super.initState();
    _loadMataKuliah();
    _loadJadwal();
  }

  // ================= API GET =================
  Future<void> _loadMataKuliah() async {
    final response = await http.get(
      Uri.parse('http://10.0.2.2/flutter_api/get_mata_kuliah.php'),
    );

    final data = json.decode(response.body);

    if (data['success'] == true) {
      setState(() {
        _mataKuliah = (data['data'] as List)
            .map((e) => MataKuliah.fromJson(e))
            .toList();
      });
    }
  }

  Future<void> _loadJadwal() async {
    final response = await http.get(
      Uri.parse('http://10.0.2.2/flutter_api/get_jadwal.php?user_id=2'),
    );

    final data = json.decode(response.body);

    if (data['success'] == true) {
      setState(() {
        _jadwal = (data['data'] as List)
            .map((e) => Jadwal.fromJson(e))
            .toList();
      });
    }
  }

  // ================= DATE & TIME =================
  Future<void> _selectDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );

    if (picked != null) {
      setState(() => _selectedDate = picked);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialTime: _selectedTime ?? TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() => _selectedTime = picked);
    }
  }

  // ================= ADD JADWAL =================
  Future<void> _addJadwal() async {
    if (_selectedMK == null || _selectedDate == null || _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi semua field')),
      );
      return;
    }

    final mk = _mataKuliah.firstWhere((e) => e.nama == _selectedMK);

    final response = await http.post(
      Uri.parse('http://10.0.2.2/flutter_api/add_jadwal.php'),
      body: {
        'user_id': '2', // nanti ambil dari login
        'mata_kuliah_id': mk.id.toString(),
        'tanggal': DateFormat('yyyy-MM-dd').format(_selectedDate!),
        'waktu': _selectedTime!.format(context),
      },
    );

    final data = json.decode(response.body);

    if (data['success'] == true) {
      _resetForm();
      _loadJadwal();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data['message'])),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(data['message'])),
      );
    }
  }

  void _resetForm() {
    setState(() {
      _selectedMK = null;
      _selectedDate = null;
      _selectedTime = null;
    });
  }

  // ================= UI =================
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Atur Jadwal'), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: _selectedMK,
              hint: const Text('Pilih Mata Kuliah'),
              items: _mataKuliah.map((mk) {
                return DropdownMenuItem(
                  value: mk.nama,
                  child: Text(mk.nama),
                );
              }).toList(),
              onChanged: (val) => setState(() => _selectedMK = val),
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _selectDate(context),
                    child: Text(
                      _selectedDate == null
                          ? 'Pilih Tanggal'
                          : DateFormat('yyyy-MM-dd').format(_selectedDate!),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _selectTime(context),
                    child: Text(
                      _selectedTime == null
                          ? 'Pilih Waktu'
                          : _selectedTime!.format(context),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _addJadwal,
                    child: const Text('Tambah'),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: ListView.builder(
                itemCount: _jadwal.length,
                itemBuilder: (context, i) {
                  final j = _jadwal[i];
                  return ListTile(
                    title: Text(j.mataKuliah),
                    subtitle: Text('${j.tanggal} • ${j.waktu}'),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
