// Mengimpor entity Mahasiswa agar bisa digunakan sebagai tipe data.

import '../../domain/entities/mahasiswa.dart';
// Mengimpor abstraksi (kontrak) Repository Mahasiswa.

// Repository berisi definisi fungsi-fungsi CRUD yang harus diimplementasikan.
import 'package:pertemuan4/data/repositories/mahasiswa_repository.dart';

// Mengimpor data source lokal (SQLite) yang akan dipakai untuk operasi database.
import '../data_source/mahasiswa_local_data_source.dart';

// Kelas ini adalah implementasi konkret dari MahasiswaRepository.
// Tujuannya: menghubungkan layer domain (repository) dengan data source SQLite.
class MahasiswaLocalRepositoryImpl extends MahasiswaRepository {
  // Menyimpan dataSource lokal (SQLite), disediakan melalui constructor (dependency injection).
  final MahasiswaLocalDataSource localDataSource;
  // Constructor menerima objek MahasiswaLocalDataSource.
  // Jadi saat membuat repository, Anda wajib memberikan data source yang akan dipakai.
  MahasiswaLocalRepositoryImpl(this.localDataSource);
  // ----------------------------------------------------
  // Implementasi fungsi getAllMahasiswa() dari repository
  // Mengambil seluruh data dari SQLite lewat localDataSource.
  // ----------------------------------------------------
  @override
  Future<List<Mahasiswa>> getAllMahasiswa() async {
    return await localDataSource.getAllMahasiswa();
  }

  // ----------------------------------------------------
  // Implementasi fungsi addMahasiswa().
  // Menambah data mahasiswa baru ke SQLite lewat data source.
  // ----------------------------------------------------
  @override
  Future<void> addMahasiswa(Mahasiswa mahasiswa) async {
    await localDataSource.addMahasiswa(mahasiswa);
  }

  // ----------------------------------------------------
  // Implementasi fungsi updateMahasiswa().
  // Mengupdate data mahasiswa berdasarkan NIM tertentu.
  // ----------------------------------------------------
  @override
  Future<void> updateMahasiswa(String nim, Mahasiswa mahasiswa) async {
    await localDataSource.updateMahasiswa(nim, mahasiswa);
  }

  // ----------------------------------------------------
  // Implementasi fungsi deleteMahasiswa().
  // Menghapus data mahasiswa berdasarkan NIM dari SQLite.
  // ----------------------------------------------------
  @override
  Future<void> deleteMahasiswa(String nim) async {
    await localDataSource.deleteMahasiswa(nim);
  }
}
