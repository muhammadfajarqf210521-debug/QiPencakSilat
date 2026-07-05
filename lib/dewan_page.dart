import 'package:flutter/material.dart';

class DewanPage extends StatelessWidget {
  const DewanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Ketua Dewan"),
      ),
      body: const Center(
        child: Text(
          "Halaman Ketua Dewan",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}