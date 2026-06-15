import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/doa_view_model.dart';
import 'doa_detail_page.dart';

class DoaListPage extends StatefulWidget {
  const DoaListPage({super.key});

  @override
  State<DoaListPage> createState() => _DoaListPageState();
}

class _DoaListPageState extends State<DoaListPage> {
  @override
  void initState() {
    super.initState();
    // Meminta data setelah frame pertama dirender
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<DoaViewModel>().fetchListDoa();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Gunakan watch agar widget rebuild saat notifyListeners() dipanggil
    final vm = context.watch<DoaViewModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kumpulan Doa Harian'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator(color: Colors.teal))
          : vm.doaList.isEmpty
              ? const Center(child: Text("Data doa tidak ditemukan."))
              : ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  itemCount: vm.doaList.length,
                  itemBuilder: (context, index) {
                    final doa = vm.doaList[index];
                    return Card(
                      margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                      elevation: 2,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      child: ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.teal.shade50,
                          child: Text("${index + 1}", style: const TextStyle(color: Colors.teal)),
                        ),
                        title: Text(
                          doa.judul,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => DoaDetailPage(doa: doa),
                            ),
                          );
                        },
                      ),
                    );
                  },
                ),
    );
  }
}