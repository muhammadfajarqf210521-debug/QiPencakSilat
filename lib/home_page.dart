import 'package:flutter/material.dart';

import 'juri_page.dart';
import 'dewan_page.dart';
import 'operator_page.dart';
import 'scoreboard_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget menuButton(
      BuildContext context,
      String text,
      IconData icon,
      Color color,
      Widget page,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SizedBox(
        width: double.infinity,
        height: 60,
        child: ElevatedButton.icon(
          style: ElevatedButton.styleFrom(
            backgroundColor: color,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 5,
          ),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => page,
              ),
            );
          },
          icon: Icon(icon),
          label: Text(
            text,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Qi Pencak Silat"),
        centerTitle: true,
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [
              const SizedBox(height: 20),

              const Icon(
                Icons.sports_martial_arts,
                size: 100,
                color: Colors.red,
              ),

              const SizedBox(height: 20),

              const Text(
                "DIGITAL SCORING\nPENCAK SILAT",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              menuButton(
                context,
                "JURI 1",
                Icons.person,
                Colors.blue,
                const JuriPage(),
              ),

              menuButton(
                context,
                "JURI 2",
                Icons.person,
                Colors.green,
                const JuriPage(),
              ),

              menuButton(
                context,
                "JURI 3",
                Icons.person,
                Colors.orange,
                const JuriPage(),
              ),

              menuButton(
                context,
                "KETUA DEWAN",
                Icons.gavel,
                Colors.red,
                const DewanPage(),
              ),

              menuButton(
                context,
                "OPERATOR",
                Icons.admin_panel_settings,
                Colors.black,
                const OperatorPage(),
              ),

              menuButton(
                context,
                "SCOREBOARD",
                Icons.scoreboard,
                Colors.purple,
                const ScoreboardPage(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}