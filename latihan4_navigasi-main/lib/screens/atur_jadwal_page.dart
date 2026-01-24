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

  MataKuliah? _selectedMK;
  DateTime? _selectedDate;
  TimeOfDay? _selectedTime;

  // ================= INIT =================
  @override
  void initState() {
    super.initState();
    _loadMataKuliah();
    _loadJadwal();
  }

  // ================= LOAD MATA KULIAH (SAMA DENGAN INPUT MK DOSEN) =================
  Future<void> _loadMataKuliah() async {
  final response = await http.get(
    Uri.parse(
      'http://10.0.2.2/flutter_api/get_mk.php?user_id=${widget.user.id}',
    ),
  );

  debugPrint('RAW RESPONSE: ${response.body}'); // 🔥 PENTING

  final data = json.decode(response.body);

  debugPrint('SUCCESS: ${data['success']}');
  debugPrint('DATA: ${data['data']}');

  if (data['success'] == true) {
    setState(() {
      _mataKuliah = (data['data'] as List)
          .map((e) => MataKuliah.fromJson(e))
          .toList();
    });

    debugPrint('JUMLAH MK: ${_mataKuliah.length}');
  }
}


  // ================= LOAD JADWAL =================
  Future<void> _loadJadwal() async {
    final response = await http.get(
      Uri.parse(
        'http://10.0.2.2/flutter_api/get_jadwal.php?user_id=${widget.user.id}',
      ),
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

  // ================= DATE =================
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

  // ================= TIME =================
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
    if (_selectedMK == null ||
        _selectedDate == null ||
        _selectedTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Isi semua field')),
      );
      return;
    }

    final response = await http.post(
      Uri.parse('http://10.0.2.2/flutter_api/add_jadwal.php'),
      body: {
        'user_id': widget.user.id.toString(),
        'mata_kuliah_id': _selectedMK!.id.toString(),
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
      appBar: AppBar(
        title: const Text('Atur Jadwal'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // ===== DROPDOWN MK =====
            DropdownButtonFormField<MataKuliah>(
              value: _selectedMK,
              hint: const Text('Pilih Mata Kuliah'),
              items: _mataKuliah.map((mk) {
                return DropdownMenuItem<MataKuliah>(
                  value: mk,
                  child: Text('${mk.namaMk} (${mk.sks} SKS)'),
                );
              }).toList(),
              onChanged: (val) => setState(() => _selectedMK = val),
            ),

            const SizedBox(height: 12),

            // ===== DATE TIME =====
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () => _selectDate(context),
                    child: Text(
                      _selectedDate == null
                          ? 'Pilih Tanggal'
                          : DateFormat('yyyy-MM-dd')
                              .format(_selectedDate!),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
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
                const SizedBox(width: 8),
                Expanded(
                  child: ElevatedButton(
                    onPressed: _addJadwal,
                    child: const Text('Tambah'),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // ===== LIST JADWAL =====
            Expanded(
              child: _jadwal.isEmpty
                  ? const Center(child: Text('Belum ada jadwal'))
                  : ListView.builder(
                      itemCount: _jadwal.length,
                      itemBuilder: (context, i) {
                        final j = _jadwal[i];
                        return Card(
                          child: ListTile(
                            title: Text(j.mataKuliah),
                            subtitle:
                                Text('${j.tanggal} • ${j.waktu}'),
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
}
