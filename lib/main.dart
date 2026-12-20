import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:sqflite/sqflite.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';

import 'data/data_source/mahasiswa_remote_data_source.dart';
import 'data/data_source/mahasiswa_local_data_source.dart';
import 'data/repositories/mahasiswa_repository_impl.dart';
import 'data/repositories/mahasiswa_local_repository_impl.dart';
import 'data/repositories/database_sync_service.dart';
import 'domain/usecases/add_mahasiswa.dart';
import 'domain/usecases/delete_mahasiswa.dart';
import 'domain/usecases/get_all_mahasiswa.dart';
import 'domain/usecases/update_mahasiswa.dart';
import 'presentation/bloc/mahasiswa_bloc.dart';
import 'presentation/bloc/mahasiswa_event.dart';
import 'presentation/pages/mahasiswa_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  String selectedDatabase = "sqlite";

  Future<void> _syncDatabase() async {
    final localRepository =
        MahasiswaLocalRepositoryImpl(MahasiswaLocalDataSource());
    final mysqlRepository = MahasiswaRepositoryImpl(
      dataSource: MahasiswaRemoteDataSourceImpl(),
    );
    final syncService = DatabaseSyncService(
      localRepository: localRepository,
      mysqlRepository: mysqlRepository,
    );

    await syncService.sync();
  }

  @override
  Widget build(BuildContext context) {
    final repo = selectedDatabase == "sqlite"
        ? MahasiswaLocalRepositoryImpl(MahasiswaLocalDataSource())
        : MahasiswaRepositoryImpl(
            dataSource: MahasiswaRemoteDataSourceImpl(),
          );

    return MaterialApp(
      title: 'Clean Architecture + BLoC',
      debugShowCheckedModeBanner: false,
      home: BlocProvider(
        key: ValueKey(selectedDatabase),
        create: (_) => MahasiswaBloc(
          getAllMahasiswa: GetAllMahasiswa(repo),
          addMahasiswa: AddMahasiswa(repo),
          updateMahasiswa: UpdateMahasiswa(repo),
          deleteMahasiswa: DeleteMahasiswa(repo),
        )..add(LoadMahasiswaEvent()),
        child: MahasiswaPage(
          selectedDatabase: selectedDatabase,
          onDatabaseChanged: (database) {
            if (database == null || database == selectedDatabase) return;
            setState(() {
              selectedDatabase = database;
            });
          },
          onSync: _syncDatabase,
        ),
      ),
    );
  }
}
