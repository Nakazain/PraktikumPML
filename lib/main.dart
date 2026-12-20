import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// import 'package:pertemuan4/data/data_source/mahasiswa_local_data_source.dart';
import 'package:pertemuan4/data/repositories/mahasiswa_repository_impl.dart';
import 'package:pertemuan4/data/repositories/mahasiswa_repository.dart';
import 'package:pertemuan4/domain/usecases/add_mahasiswa.dart';
import 'package:pertemuan4/domain/usecases/delete_mahasiswa.dart';
import 'package:pertemuan4/domain/usecases/get_all_mahasiswa.dart';
// import 'package:pertemuan4/domain/usecases/search_mahasiswa.dart';
import 'package:pertemuan4/domain/usecases/update_mahasiswa.dart';
import 'package:pertemuan4/presentation/bloc/mahasiswa_bloc.dart';
import 'package:pertemuan4/presentation/bloc/mahasiswa_event.dart';
import 'package:pertemuan4/presentation/pages/mahasiswa_page.dart';
import 'package:pertemuan4/data/data_source/mahasiswa_remote_data_source.dart';

void main() {
  // ===========================================================================
  // CARA MEMILIH SUMBER DATA:
  // Cukup aktifkan salah satu baris di bawah ini:
  // ===========================================================================
  // OPSI 1: Gunakan Data Lokal (In-Memory List seperti Pertemuan 04)
  // final dataSource = MahasiswaLocalDataSourceImpl();
  // OPSI 2: Gunakan REST API Server (seperti Pertemuan 06)
  final dataSource = MahasiswaRemoteDataSourceImpl();
  // ===========================================================================
  final MahasiswaRepository repo = MahasiswaRepositoryImpl(
    dataSource: dataSource,
  );
  runApp(MyApp(repo: repo));
}

class MyApp extends StatelessWidget {
  final MahasiswaRepository repo;
  const MyApp({super.key, required this.repo});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Clean Architecture + BLoC',
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        create: (_) => MahasiswaBloc(
          getAllMahasiswa: GetAllMahasiswa(repo),
          addMahasiswa: AddMahasiswa(repo),
          updateMahasiswa: UpdateMahasiswa(repo),
          deleteMahasiswa: DeleteMahasiswa(repo),
        )..add(LoadMahasiswaEvent()),

        child: const MahasiswaPage(),
      ),
    );
  }
}
