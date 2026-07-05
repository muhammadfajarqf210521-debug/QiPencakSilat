import 'package:flutter/material.dart';

class JuriPage extends StatelessWidget {
  const JuriPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Juri")),
      body: const Center(
        child: Text(
          "Halaman Juri",
          style: TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}