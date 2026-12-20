import 'package:pertemuan4/data/repositories/mahasiswa_repository.dart';
import 'package:pertemuan4/domain/entities/mahasiswa.dart';

class AddMahasiswa {
  final MahasiswaRepository repository;
  AddMahasiswa(this.repository);

  Future<void> call(Mahasiswa mahasiswa) async =>
      repository.addMahasiswa(mahasiswa);
}
