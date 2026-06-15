import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../viewmodel/quran_view_model.dart';
import 'quran_detail_page.dart';

class QuranListPage extends StatefulWidget {
  const QuranListPage({super.key});

  @override
  State<QuranListPage> createState() => _QuranListPageState();
}

class _QuranListPageState extends State<QuranListPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuranViewModel>().fetchListSurah();
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<QuranViewModel>();
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Surat')),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: vm.surahList.length,
              itemBuilder: (context, index) {
                final surah = vm.surahList[index];
                return ListTile(
                  leading: CircleAvatar(
                    child: Text('${surah.nomor}'),
                  ),
                  title: Text(surah.namaLatin, style: const TextStyle(fontWeight: FontWeight.bold)),
                  subtitle: Text('${surah.arti} - ${surah.jumlahAyat} Ayat'),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => QuranDetailPage(surah: surah),
                      ),
                    );
                  },
                );
              },
            ),
    );
  }
}