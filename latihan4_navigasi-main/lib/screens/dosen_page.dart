import 'package:flutter/material.dart';

class DosenPage extends StatefulWidget {
  const DosenPage({super.key});

  @override
  State<DosenPage> createState() => _DosenPageState();
}

class _DosenPageState extends State<DosenPage> {
  final List<Map<String, String>> dosenList = [
    {
      'nama': 'Dr. Budi Santoso',
      'mata_kuliah': 'Pemrograman Mobile',
      'email': 'budi.santoso@univ.ac.id',
      'telepon': '081234567890',
      'ruangan': 'A-204'
    },
    {
      'nama': 'Prof. Siti Nurhaliza',
      'mata_kuliah': 'Database Management',
      'email': 'siti.nurhaliza@univ.ac.id',
      'telepon': '081234567891',
      'ruangan': 'B-105'
    },
    {
      'nama': 'Dr. Ahmad Wijaya',
      'mata_kuliah': 'Web Development',
      'email': 'ahmad.wijaya@univ.ac.id',
      'telepon': '081234567892',
      'ruangan': 'C-301'
    },
    {
      'nama': 'Ir. Rina Suryani',
      'mata_kuliah': 'System Analysis',
      'email': 'rina.suryani@univ.ac.id',
      'telepon': '081234567893',
      'ruangan': 'A-105'
    },
    {
      'nama': 'Dr. Hendra Kusuma',
      'mata_kuliah': 'Network Security',
      'email': 'hendra.kusuma@univ.ac.id',
      'telepon': '081234567894',
      'ruangan': 'B-204'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Dosen'),
        backgroundColor: Colors.blue.shade600,
        elevation: 0,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
        itemCount: dosenList.length,
        itemBuilder: (context, index) {
          final dosen = dosenList[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 6.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: ExpansionTile(
              leading: CircleAvatar(
                backgroundColor: Colors.blue.shade600,
                child: Text(
                  dosen['nama']![0],
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                dosen['nama'] ?? '',
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
              subtitle: Text(
                dosen['mata_kuliah'] ?? '',
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontSize: 12,
                ),
              ),
              children: [
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildContactItem(
                        icon: Icons.email,
                        label: 'Email',
                        value: dosen['email'] ?? '-',
                        color: Colors.blue,
                      ),
                      const SizedBox(height: 10),
                      _buildContactItem(
                        icon: Icons.phone,
                        label: 'Telepon',
                        value: dosen['telepon'] ?? '-',
                        color: Colors.green,
                      ),
                      const SizedBox(height: 10),
                      _buildContactItem(
                        icon: Icons.room,
                        label: 'Ruangan',
                        value: dosen['ruangan'] ?? '-',
                        color: Colors.orange,
                      ),
                      const SizedBox(height: 12),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _buildActionButton(
                            icon: Icons.email_outlined,
                            label: 'Email',
                            color: Colors.blue,
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Email ${dosen['nama']}'),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                          ),
                          _buildActionButton(
                            icon: Icons.phone_outlined,
                            label: 'Hubungi',
                            color: Colors.green,
                            onTap: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('Hubungi ${dosen['nama']}'),
                                  duration: const Duration(seconds: 2),
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildContactItem({
    required IconData icon,
    required String label,
    required String value,
    required Color color,
  }) {
    return Row(
      children: [
        Icon(icon, size: 20, color: color),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildActionButton({
    required IconData icon,
    required String label,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: color.withOpacity(0.3)),
            color: color.withOpacity(0.05),
          ),
          child: Row(
            children: [
              Icon(icon, size: 16, color: color),
              const SizedBox(width: 6),
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: color,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
