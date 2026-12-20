import 'package:pertemuan4/domain/entities/mahasiswa.dart';

abstract class MahasiswaRepository {
  Future<List<Mahasiswa>> getAllMahasiswa();
  Future<void> addMahasiswa(Mahasiswa mahasiswa);
  Future<void> updateMahasiswa(String nim, Mahasiswa mahasiswa);
  Future<void> deleteMahasiswa(String nim);
}
