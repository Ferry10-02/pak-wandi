// ================= USER =================
class User {
  final int id;
  final String name;
  final String email;
  final String role;
  final String? nim;
  final String? jurusan;
  final int? semester;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.nim,
    this.jurusan,
    this.semester,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      name: json['name']?.toString() ?? '',
      email: json['email']?.toString() ?? '',
      role: json['role']?.toString() ?? '',
      nim: json['nim']?.toString(),
      jurusan: json['jurusan']?.toString(),
      semester: int.tryParse(json['semester']?.toString() ?? ''),
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'email': email,
        'role': role,
        'nim': nim,
        'jurusan': jurusan,
        'semester': semester,
      };
}

// ================= MATA KULIAH =================
class MataKuliah {
  final int id;
  final String kodeMk;
  final String namaMk;
  final int sks;

  MataKuliah({
    required this.id,
    required this.kodeMk,
    required this.namaMk,
    required this.sks,
  });

  factory MataKuliah.fromJson(Map<String, dynamic> json) {
    return MataKuliah(
      id: int.parse(json['id'].toString()),
      kodeMk: json['kode_mk'].toString(),
      namaMk: json['nama_mk'].toString(),
      sks: int.parse(json['sks'].toString()),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'kode_mk': kodeMk,
      'nama_mk': namaMk,
      'sks': sks,
    };
  }
}


// ================= JADWAL =================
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
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      mataKuliah: json['mata_kuliah']?.toString() ?? '',
      tanggal: json['tanggal']?.toString() ?? '',
      waktu: json['waktu']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'mata_kuliah': mataKuliah,
        'tanggal': tanggal,
        'waktu': waktu,
      };
}

// ================= TUGAS =================
class Tugas {
  final int id;
  final String deskripsi;
  final String? mataKuliah;
  bool selesai;
  final String? deadline;

  Tugas({
    required this.id,
    required this.deskripsi,
    this.mataKuliah,
    required this.selesai,
    this.deadline,
  });

  factory Tugas.fromJson(Map<String, dynamic> json) {
    return Tugas(
      id: int.tryParse(json['id']?.toString() ?? '0') ?? 0,
      deskripsi: json['deskripsi']?.toString() ?? '',
      mataKuliah: json['mata_kuliah']?.toString(),
      deadline: json['deadline']?.toString(),
      selesai: json['selesai'] == 1 ||
          json['selesai'] == '1' ||
          json['selesai'] == true,
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'deskripsi': deskripsi,
        'mata_kuliah': mataKuliah,
        'deadline': deadline,
        'selesai': selesai ? 1 : 0,
      };
}

// ================= PROFIL =================
class Profil {
  final int userId;
  final String nama;
  final String nim;
  final String jurusan;
  final String semester;

  Profil({
    required this.userId,
    required this.nama,
    required this.nim,
    required this.jurusan,
    required this.semester,
  });

  factory Profil.fromJson(Map<String, dynamic> json) {
    return Profil(
      userId: int.tryParse(json['user_id']?.toString() ?? '0') ?? 0,
      nama: json['nama']?.toString() ?? '',
      nim: json['nim']?.toString() ?? '',
      jurusan: json['jurusan']?.toString() ?? '',
      semester: json['semester']?.toString() ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'nama': nama,
        'nim': nim,
        'jurusan': jurusan,
        'semester': semester,
      };
}
