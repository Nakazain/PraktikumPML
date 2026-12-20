import 'package:pertemuan4/data/data_source/mahasiswa_data_source.dart';
import 'package:pertemuan4/data/models/mahasiswa_model.dart';

abstract class MahasiswaLocalDataSource implements MahasiswaDataSource {}

class MahasiswaLocalDataSourceImpl implements MahasiswaLocalDataSource {
  final List<MahasiswaModel> _storage = [
    const MahasiswaModel(
      nim: "220101",
      nama: "Ahmad Dahlan (Local)",
      email: "ahmad@kampus.ac.id",
      prodi: "Teknik Informatika",
      ipk: 3.85,
    ),
    const MahasiswaModel(
      nim: "220102",
      nama: "Siti Nurhaliza (Local)",
      email: "siti@kampus.ac.id",
      prodi: "Sistem Informasi",
      ipk: 3.90,
    ),
  ];
  @override
  Future<List<MahasiswaModel>> getAllMahasiswa() async {
    await Future.delayed(const Duration(milliseconds: 50));
    return List.unmodifiable(_storage);
  }

  @override
  Future<void> addMahasiswa(MahasiswaModel mahasiswa) async {
    _storage.add(mahasiswa);
  }

  @override
  Future<void> updateMahasiswa(String nim, MahasiswaModel mahasiswa) async {
    final index = _storage.indexWhere((m) => m.nim == nim);
    if (index != -1) _storage[index] = mahasiswa;
  }

  @override
  Future<void> deleteMahasiswa(String nim) async {
    _storage.removeWhere((m) => m.nim == nim);
  }
}
