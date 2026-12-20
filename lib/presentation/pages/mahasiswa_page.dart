import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:pertemuan4/domain/entities/mahasiswa.dart';
import 'package:pertemuan4/presentation/bloc/mahasiswa_bloc.dart';
import 'package:pertemuan4/presentation/bloc/mahasiswa_event.dart';
import 'package:pertemuan4/presentation/bloc/mahasiswa_state.dart';

class MahasiswaPage extends StatefulWidget {
  final String selectedDatabase;
  final ValueChanged<String?> onDatabaseChanged;
  final Future<void> Function() onSync;

  const MahasiswaPage({
    super.key,
    required this.selectedDatabase,
    required this.onDatabaseChanged,
    required this.onSync,
  });

  @override
  State<MahasiswaPage> createState() => _MahasiswaPageState();
}

class _MahasiswaPageState extends State<MahasiswaPage> {
  bool isSyncing = false;

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<MahasiswaBloc>();
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Mahasiswa"),
        actions: [
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: widget.selectedDatabase,
              dropdownColor:
                  Theme.of(context).appBarTheme.backgroundColor ??
                  Theme.of(context).colorScheme.primary,
              style: const TextStyle(color: Colors.black),
              items: const [
                DropdownMenuItem(value: "sqlite", child: Text("SQLite")),
                DropdownMenuItem(value: "mysql", child: Text("MySQL")),
              ],
              onChanged: widget.onDatabaseChanged,
            ),
          ),
          const SizedBox(width: 8),
          isSyncing
              ? const Padding(
                  padding: EdgeInsets.all(16),
                  child: SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  ),
                )
              : IconButton(
                  tooltip: "Sinkronkan MySQL dan SQLite",
                  icon: const Icon(Icons.sync),
                  onPressed: _sync,
                ),
        ],
      ),
      body: BlocBuilder<MahasiswaBloc, MahasiswaState>(
        builder: (context, state) {
          if (state is MahasiswaInitial || state is MahasiswaLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MahasiswaLoaded) {
            final data = state.mahasiswaList;
            if (data.isEmpty) {
              return const Center(
                child: Text("Belum ada data. Tekan + untuk menambah."),
              );
            }
            return ListView.builder(
              itemCount: data.length,
              itemBuilder: (context, i) {
                final mhs = data[i];
                return ListTile(
                  title: Text("${mhs.nama} (${mhs.nim})"),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Prodi: ${mhs.prodi}"),
                      Text("Email: ${mhs.email}"),
                      Text("IPK: ${mhs.ipk}"),
                    ],
                  ),
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit),
                        onPressed: () => _showForm(context, bloc, mhs: mhs),
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete),

                        onPressed: () =>
                            bloc.add(DeleteMahasiswaEvent(mhs.nim)),
                      ),
                    ],
                  ),
                );
              },
            );
          } else if (state is MahasiswaError) {
            return Center(child: Text(state.message));
          }
          return const SizedBox();
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showForm(context, bloc),
        child: const Icon(Icons.add),
      ),
    );
  }

  Future<void> _sync() async {
    setState(() {
      isSyncing = true;
    });
    try {
      await widget.onSync();
      if (!mounted) return;
      context.read<MahasiswaBloc>().add(LoadMahasiswaEvent());
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Sinkronisasi SQLite dan MySQL selesai")),
      );
    } catch (e) {
      if (!mounted) return;
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.toString())));
    } finally {
      if (mounted) {
        setState(() {
          isSyncing = false;
        });
      }
    }
  }

  void _showForm(BuildContext context, MahasiswaBloc bloc, {Mahasiswa? mhs}) {
    final nimCtrl = TextEditingController(text: mhs?.nim ?? '');
    final namaCtrl = TextEditingController(text: mhs?.nama ?? '');
    final emailCtrl = TextEditingController(text: mhs?.email ?? '');
    final prodiCtrl = TextEditingController(text: mhs?.prodi ?? '');
    final ipkCtrl = TextEditingController(text: mhs?.ipk.toString() ?? '');
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(mhs == null ? "Tambah Mahasiswa" : "Edit Mahasiswa"),
        content: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: nimCtrl,
                decoration: const InputDecoration(labelText: "NIM"),
              ),

              TextField(
                controller: namaCtrl,
                decoration: const InputDecoration(labelText: "Nama"),
              ),

              TextField(
                controller: emailCtrl,
                decoration: const InputDecoration(labelText: "Email"),
              ),

              TextField(
                controller: prodiCtrl,
                decoration: const InputDecoration(labelText: "Prodi"),
              ),

              TextField(
                controller: ipkCtrl,
                decoration: const InputDecoration(labelText: "IPK"),
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Batal"),
          ),

          ElevatedButton(
            onPressed: () {
              final mahasiswa = Mahasiswa(
                nim: nimCtrl.text,
                nama: namaCtrl.text,
                email: emailCtrl.text,
                prodi: prodiCtrl.text,
                ipk: double.tryParse(ipkCtrl.text) ?? 0,
              );
              if (mhs == null) {
                bloc.add(AddMahasiswaEvent(mahasiswa));
              } else {
                bloc.add(UpdateMahasiswaEvent(mhs.nim, mahasiswa));
              }
              Navigator.pop(context);
            },
            child: const Text("Simpan"),
          ),
        ],
      ),
    );
  }
}
