class Jadwal {
  final int id;
  final String mataKuliah;
  final String tanggal;
  final String waktu;

  Jadwal({
    required this.id,
    required this.mataKuliah,
    required this.tanggal,
    required this.waktu,
  });

  factory Jadwal.fromJson(Map<String, dynamic> json) {
    return Jadwal(
      id: int.parse(json['id'].toString()),
      mataKuliah: json['mata_kuliah'],
      tanggal: json['tanggal'],
      waktu: json['waktu'],
    );
  }
}
