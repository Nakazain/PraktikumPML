import 'package:pertemuan4/data/repositories/mahasiswa_repository.dart';
import 'package:pertemuan4/domain/entities/mahasiswa.dart';

class GetAllMahasiswa {
  final MahasiswaRepository repository;
  GetAllMahasiswa(this.repository);
  Future<List<Mahasiswa>> call() async => repository.getAllMahasiswa();
}
