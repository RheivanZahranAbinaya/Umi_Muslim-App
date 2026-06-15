import 'package:flutter/material.dart';
import 'shalat_page.dart'; // File ShalatPage yang sudah ada
import 'quran/quran_list_page.dart';
import 'doa/doa_list_page.dart';
import 'about_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Muslim App'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          children: [
            _buildMenuCard(
              context,
              'Jadwal Shalat',
              Icons.access_time_filled,
              Colors.orange,
              const ShalatPage(),
            ),
            _buildMenuCard(
              context,
              'Al-Quran',
              Icons.menu_book,
              Colors.green,
              const QuranListPage(),
            ),
            _buildMenuCard(
              context,
              'Doa Harian',
              Icons.volunteer_activism,
              Colors.blue,
              const DoaListPage(),
            ),
            _buildMenuCard(
              context,
              'Arah Kiblat',
              Icons.explore,
              Colors.purple,
              const KiblatPagePlaceholder(), // Optional Placeholder
            ),
            _buildMenuCard(
              context,
              'Tentang Aplikasi',
              Icons.info,
              Colors.grey,
              const AboutPage(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, String title, IconData icon, Color color, Widget page) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => page),
        ),
        borderRadius: BorderRadius.circular(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 30,
              backgroundColor: color.withOpacity(0.2),
              child: Icon(icon, size: 30, color: color),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

// Placeholder untuk Kiblat (Optional)
class KiblatPagePlaceholder extends StatelessWidget {
  const KiblatPagePlaceholder({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Arah Kiblat')),
      body: const Center(child: Text('Fitur Arah Kiblat (Segera Hadir)')),
    );
  }
}