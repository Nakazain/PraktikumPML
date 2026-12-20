import 'package:pertemuan4/data/data_source/mahasiswa_data_source.dart';
import 'package:pertemuan4/data/models/mahasiswa_model.dart';
import 'package:pertemuan4/data/repositories/mahasiswa_repository.dart';
import 'package:pertemuan4/domain/entities/mahasiswa.dart';

class MahasiswaRepositoryImpl implements MahasiswaRepository {
  final MahasiswaDataSource dataSource;
  MahasiswaRepositoryImpl({required this.dataSource});
  @override
  Future<List<Mahasiswa>> getAllMahasiswa() async {
    final models = await dataSource.getAllMahasiswa();
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> addMahasiswa(Mahasiswa mahasiswa) async {
    await dataSource.addMahasiswa(MahasiswaModel.fromEntity(mahasiswa));
  }

  @override
  Future<void> updateMahasiswa(String nim, Mahasiswa mahasiswa) async {
    await dataSource.updateMahasiswa(nim, MahasiswaModel.fromEntity(mahasiswa));
  }

  @override
  Future<void> deleteMahasiswa(String nim) async {
    await dataSource.deleteMahasiswa(nim);
  }
}
