// Mengimpor package sqflite untuk operasi database SQLite.
import 'package:sqflite/sqflite.dart';
// Mengimpor package path untuk menggabungkan path file database.
import 'package:path/path.dart';

// Mengimpor entity Mahasiswa (struktur data).
import '../../domain/entities/mahasiswa.dart';

// Kelas ini menjadi sumber data lokal (SQLite) untuk Mahasiswa.

class MahasiswaLocalDataSource {
  // Menyimpan instance database agar tidak dibuat berulang kali (singleton in class).
  static Database? _db;
  // Getter untuk mengambil database. Jika belum dibuat, panggil _initDb().
  Future<Database> get database async {
    if (_db != null) return _db!;
    _db = await _initDb(); // Inisialisasi database
    return _db!;
  }

  // Fungsi untuk inisialisasi database mahasiswa.db
  Future<Database> _initDb() async {
    // Mendapatkan lokasi folder database di device, lalu membuat path lengkap.
    final path = join(await getDatabasesPath(), 'mahasiswa.db');
    // Membuka database. Jika belum ada, jalankan onCreate untuk membuat tabel.
    return openDatabase(
      path,
      version: 1,
      onCreate: (db, version) async {
        // Membuat tabel mahasiswa dengan kolom-kolom nim, nama, email, prodi, ipk.
        await db.execute('''
CREATE TABLE mahasiswa(
nim TEXT PRIMARY KEY,
nama TEXT,
email TEXT,
prodi TEXT,
ipk REAL
)
''');
      },
    );
  }

  // Mengambil semua data mahasiswa dari tabel mahasiswa.
  Future<List<Mahasiswa>> getAllMahasiswa() async {
    final db = await database; // Membuka database
    final result = await db.query('mahasiswa'); // Query SELECT * FROM mahasiswa
    // Mapping setiap row (Map<String, dynamic>) ke object Mahasiswa.
    return result
        .map(
          (m) => Mahasiswa(
            nim: m['nim'] as String,
            nama: m['nama'] as String,
            email: m['email'] as String,
            prodi: m['prodi'] as String,
            ipk: (m['ipk'] as num).toDouble(),
          ),
        )
        .toList();
  }
  // Menambah data mahasiswa baru ke database.

  Future<void> addMahasiswa(Mahasiswa m) async {
    final db = await database;
    await db.insert(
      'mahasiswa', // Nama tabel
      {
        "nim": m.nim,
        "nama": m.nama,
        "email": m.email,
        "prodi": m.prodi,
        "ipk": m.ipk,
      },
    );
  }

  // Mengupdate data mahasiswa berdasarkan NIM.
  Future<void> updateMahasiswa(String nim, Mahasiswa m) async {
    final db = await database;
    await db.update(
      'mahasiswa', // tabel yg diupdate
      {
        "nim": m.nim,
        "nama": m.nama,
        "email": m.email,
        "prodi": m.prodi,
        "ipk": m.ipk,
      },
      where: 'nim = ?', // kondisi update
      whereArgs: [nim], // nim lama yg dicari
    );
  }

  // Menghapus data mahasiswa berdasarkan NIM.
  Future<void> deleteMahasiswa(String nim) async {
    final db = await database;
    await db.delete('mahasiswa', where: 'nim = ?', whereArgs: [nim]);
  }
}
