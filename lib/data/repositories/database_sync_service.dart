import 'package:pertemuan4/domain/entities/mahasiswa.dart';

import 'mahasiswa_repository.dart';

class DatabaseSyncService {
  final MahasiswaRepository localRepository;
  final MahasiswaRepository mysqlRepository;

  DatabaseSyncService({
    required this.localRepository,
    required this.mysqlRepository,
  });

  Future<void> sync() async {
    final localData = await localRepository.getAllMahasiswa();
    final mysqlData = await mysqlRepository.getAllMahasiswa();
    final localByNim = {for (final item in localData) item.nim: item};
    final mysqlByNim = {for (final item in mysqlData) item.nim: item};

    for (final entry in mysqlByNim.entries) {
      final localItem = localByNim[entry.key];
      if (localItem == null) {
        await localRepository.addMahasiswa(entry.value);
      } else if (!_isSame(localItem, entry.value)) {
        // MySQL menang jika data sama-sama ada namun berbeda.
        await localRepository.updateMahasiswa(entry.key, entry.value);
      }
    }

    for (final entry in localByNim.entries) {
      if (!mysqlByNim.containsKey(entry.key)) {
        await mysqlRepository.addMahasiswa(entry.value);
      }
    }
  }

  bool _isSame(Mahasiswa a, Mahasiswa b) {
    return a.nim == b.nim &&
        a.nama == b.nama &&
        a.email == b.email &&
        a.prodi == b.prodi &&
        a.ipk == b.ipk;
  }
}
