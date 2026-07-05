import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/match_provider.dart';
import 'home_page.dart';

void main() {
  runApp(const QiPencakSilatApp());
}

class QiPencakSilatApp extends StatelessWidget {
  const QiPencakSilatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => MatchProvider(),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Qi Pencak Silat',
        theme: ThemeData(
          useMaterial3: true,
          colorSchemeSeed: Colors.red,
        ),
        home: const HomePage(),
      ),
    );
  }
}