import 'package:provider/provider.dart';
import 'providers/match_provider.dart';
import 'match_page.dart';
import 'package:flutter/material.dart';

class OperatorPage extends StatefulWidget {
  const OperatorPage({super.key});

  @override
  State<OperatorPage> createState() => _OperatorPageState();
}

class _OperatorPageState extends State<OperatorPage> {

  final nomorPartai = TextEditingController();
  final arena = TextEditingController();
  final kelas = TextEditingController();

  final atletMerah = TextEditingController();
  final kontingenMerah = TextEditingController();

  final atletBiru = TextEditingController();
  final kontingenBiru = TextEditingController();

  Widget input(TextEditingController controller, String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(
          labelText: label,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }

  @override
  void dispose() {
    nomorPartai.dispose();
    arena.dispose();
    kelas.dispose();
    atletMerah.dispose();
    kontingenMerah.dispose();
    atletBiru.dispose();
    kontingenBiru.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
        title: const Text("Operator Pertandingan"),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            input(nomorPartai, "Nomor Partai"),

            input(arena, "Arena"),

            input(kelas, "Kelas"),


            const SizedBox(height:20),

            input(atletMerah,"Nama Atlet Merah"),

            input(kontingenMerah,"Kontingen Merah"),

            input(atletBiru,"Nama Atlet Biru"),

            input(kontingenBiru,"Kontingen Biru"),

            const SizedBox(height:30),

            SizedBox(

              width: double.infinity,
              height:60,

              child: ElevatedButton(

                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),

                onPressed: () {

                  Provider.of<MatchProvider>(
                    context,
                    listen: false,
                  ).setData(
                    nomorPartai: nomorPartai.text,
                    arena: arena.text,
                    gelanggang: "A",
                    kelas: kelas.text,
                    atletMerah: atletMerah.text,
                    kontingenMerah: kontingenMerah.text,
                    atletBiru: atletBiru.text,
                    kontingenBiru: kontingenBiru.text,
                    durasiMenit: 2,
                    durasiDetik: 0,
                    istirahatMenit: 1,
                    istirahatDetik: 0,
                    jumlahBabak: 3,
                  );

                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const MatchPage(),
                    ),
                  );

                },
                child: const Text(
                  "MULAI PERTANDINGAN",
                  style: TextStyle(
                    fontSize:20,
                    fontWeight: FontWeight.bold,
                  ),
                ),

              ),

            )

          ],

        ),

      ),

    );

  }

}