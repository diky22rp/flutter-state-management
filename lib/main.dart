import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter_state_management/data/repositories/province_repository.dart';
import 'package:flutter_state_management/features/home/pages/home_page.dart';
import 'package:flutter_state_management/features/provinces/pages/province_page.dart';
import 'package:flutter_state_management/features/provinces/provider/province_controller.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        /// Repository injection (optional but recommended)
        Provider(create: (_) => ProvinceRepository()),

        /// Controllers (state management)
        ChangeNotifierProvider(
          create: (context) =>
              ProvinceController(context.read<ProvinceRepository>()),
        ),

        //isi disini kalau ada controller lain yang pakai provider
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter State Management',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      routes: {
        '/': (context) => const MyHomePage(title: "Home"),
        '/province': (context) => const ProvincePage(),
        // '/city': (context) => const CityPage(),
      },
    );
  }
}
