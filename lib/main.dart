import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import Repository
import 'repository/shalat_repository.dart';
import 'repository/quran_repository.dart';
import 'repository/doa_repository.dart';

// Import ViewModel
import 'viewmodel/shalat_view_model.dart';
import 'viewmodel/quran_view_model.dart';
import 'viewmodel/doa_view_model.dart';

// Import View
import 'view/splash_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // 1. Providers untuk Repository
        Provider<ShalatRepository>(create: (_) => ShalatRepository()),
        Provider<QuranRepository>(create: (_) => QuranRepository()),
        Provider<DoaRepository>(create: (_) => DoaRepository()),

        // 2. Providers untuk ViewModel (Dependency Injection Repository ke ViewModel)
        ChangeNotifierProvider<ShalatViewModel>(
          create: (context) => ShalatViewModel(context.read<ShalatRepository>()),
        ),
        ChangeNotifierProvider<QuranViewModel>(
          create: (_) => QuranViewModel(),
        ),
        ChangeNotifierProvider<DoaViewModel>(
          create: (_) => DoaViewModel(),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Muslim App',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        ),
        home: const SplashPage(),
      ),
    );
  }
}