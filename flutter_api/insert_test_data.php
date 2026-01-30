<?php
// ================= INSERT TEST DATA =================
include "koneksi.php";

$user_id = 25; // Sesuai dengan user yang login

// Insert Mata Kuliah
$mk_data = [
    ['kode' => 'CS101', 'nama' => 'Pemrograman Dasar'],
    ['kode' => 'CS201', 'nama' => 'Struktur Data'],
    ['kode' => 'CS301', 'nama' => 'Database'],
];

foreach ($mk_data as $mk) {
    $stmt = mysqli_prepare($conn, 
        "INSERT INTO mata_kuliah (user_id, kode_mk, nama_mk, sks) VALUES (?, ?, ?, ?)"
    );
    mysqli_stmt_bind_param($stmt, "issi", $user_id, $mk['kode'], $mk['nama'], $sks);
    $sks = 3;
    mysqli_stmt_execute($stmt);
    $mk_id = mysqli_insert_id($conn);
    echo "✅ Mata Kuliah: {$mk['nama']} (ID: $mk_id)\n";
}

// Get Mata Kuliah IDs
$result = mysqli_query($conn, "SELECT id FROM mata_kuliah WHERE user_id = $user_id");
$mk_ids = [];
while ($row = mysqli_fetch_assoc($result)) {
    $mk_ids[] = $row['id'];
}

// Insert Jadwal
if (!empty($mk_ids)) {
    $jadwal_data = [
        ['mk_id' => $mk_ids[0] ?? 1, 'tanggal' => '2026-01-26', 'waktu' => '08:00:00'],
        ['mk_id' => $mk_ids[0] ?? 1, 'tanggal' => '2026-01-27', 'waktu' => '10:00:00'],
        ['mk_id' => $mk_ids[1] ?? 2, 'tanggal' => '2026-01-28', 'waktu' => '13:00:00'],
    ];
    
    foreach ($jadwal_data as $j) {
        $stmt = mysqli_prepare($conn,
            "INSERT INTO jadwal_kuliah (user_id, mata_kuliah_id, tanggal, waktu) VALUES (?, ?, ?, ?)"
        );
        mysqli_stmt_bind_param($stmt, "iiss", $user_id, $j['mk_id'], $j['tanggal'], $j['waktu']);
        mysqli_stmt_execute($stmt);
        echo "✅ Jadwal: {$j['tanggal']} {$j['waktu']}\n";
    }
}

echo "\n✅ Data test untuk user_id=$user_id sudah diinsert!\n";

mysqli_close($conn);
?>
