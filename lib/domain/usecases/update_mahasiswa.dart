import 'package:pertemuan4/data/repositories/mahasiswa_repository.dart';
import 'package:pertemuan4/domain/entities/mahasiswa.dart';

class UpdateMahasiswa {
  final MahasiswaRepository repository;
  UpdateMahasiswa(this.repository);
  Future<void> call(String nim, Mahasiswa mahasiswa) async =>
      repository.updateMahasiswa(nim, mahasiswa);
}
