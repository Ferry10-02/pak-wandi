class Tugas {
  final int id;
  final String deskripsi;
  final String? mataKuliah;
  bool selesai;

  Tugas({
    required this.id,
    required this.deskripsi,
    this.mataKuliah,
    required this.selesai,
  });

  factory Tugas.fromJson(Map<String, dynamic> json) {
    final rawSelesai = json['selesai'];

    return Tugas(
      id: int.parse(json['id'].toString()),
      deskripsi: json['deskripsi'].toString(),
      mataKuliah: json['mataKuliah'],
      selesai: rawSelesai == true ||
               rawSelesai == 1 ||
               rawSelesai == '1',
    );
  }
}
