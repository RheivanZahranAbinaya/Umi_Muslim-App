import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../model/quran_model.dart';
import '../../viewmodel/quran_view_model.dart';

class QuranDetailPage extends StatefulWidget {
  final QuranSurah surah;
  const QuranDetailPage({super.key, required this.surah});

  @override
  State<QuranDetailPage> createState() => _QuranDetailPageState();
}

class _QuranDetailPageState extends State<QuranDetailPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<QuranViewModel>().fetchDetailSurah(widget.surah.nomor);
    });
  }

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<QuranViewModel>();
    return Scaffold(
      appBar: AppBar(title: Text(widget.surah.namaLatin)),
      body: vm.isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: vm.detailAyat.length,
              separatorBuilder: (context, index) => const Divider(height: 30),
              itemBuilder: (context, index) {
                final ayat = vm.detailAyat[index];
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                      decoration: BoxDecoration(
                        color: Colors.teal.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        'Ayat ${ayat.nomorAyat}',
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      ayat.teksArab,
                      textAlign: TextAlign.right,
                      style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold, fontFamily: 'Amiri'),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      ayat.teksLatin,
                      style: const TextStyle(fontSize: 14, color: Colors.green, fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      ayat.teksIndonesia,
                      style: const TextStyle(fontSize: 16),
                    ),
                  ],
                );
              },
            ),
    );
  }
}