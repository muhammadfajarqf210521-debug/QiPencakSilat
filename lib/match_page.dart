import 'dart:async';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'providers/match_provider.dart';

class MatchPage extends StatefulWidget {
  const MatchPage({super.key});

  @override
  State<MatchPage> createState() => _MatchPageState();
}

class _MatchPageState extends State<MatchPage> {

Timer? _timer;

late int menit;
late int detik;

bool berjalan = false;
bool selesai = false;

@override
void initState() {
super.initState();

final match = Provider.of<MatchProvider>(
context,
listen: false,
);

menit = match.durasiMenit;
detik = match.durasiDetik;
}

void startTimer() {

if (berjalan) return;

berjalan = true;

final match = Provider.of<MatchProvider>(
context,
listen: false,
);

match.setStatus("PERTANDINGAN BERLANGSUNG");

_timer = Timer.periodic(
const Duration(seconds: 1),
(timer) {

if (!mounted) return;

setState(() {

if (detik == 0) {

if (menit == 0) {

timer.cancel();

berjalan = false;

selesai = true;

match.setStatus("BABAK SELESAI");

return;

}

menit--;

detik = 59;

} else {

detik--;

}

});

},
);
}

void pauseTimer() {

_timer?.cancel();

berjalan = false;

Provider.of<MatchProvider>(
context,
listen: false,
).setStatus("PAUSE");

setState(() {});
}

void resetTimer() {

_timer?.cancel();

final match = Provider.of<MatchProvider>(
context,
listen: false,
);

setState(() {

berjalan = false;

selesai = false;

menit = match.durasiMenit;

detik = match.durasiDetik;

});

match.setStatus("SIAP");
}

void nextRound() {

final match = Provider.of<MatchProvider>(
context,
listen: false,
);

if (match.babak >= match.jumlahBabak) return;

match.nextBabak();

setState(() {

menit = match.durasiMenit;

detik = match.durasiDetik;

selesai = false;

berjalan = false;

});

match.setStatus("SIAP");
}

@override
void dispose() {
_timer?.cancel();
super.dispose();
}
@override
Widget build(BuildContext context) {

final match = Provider.of<MatchProvider>(context);

return Scaffold(

backgroundColor: Colors.grey.shade100,

appBar: AppBar(
backgroundColor: Colors.red,
foregroundColor: Colors.white,
centerTitle: true,
title: const Text("MATCH CONTROL"),
),

body: SingleChildScrollView(

padding: const EdgeInsets.all(16),

child: Column(

children: [

Card(

elevation: 4,

child: Padding(

padding: const EdgeInsets.all(16),

child: Column(

children: [

Text(
"PARTAI ${match.nomorPartai}",
style: const TextStyle(
fontSize: 28,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 8),

Text(
"ARENA ${match.arena}",
style: const TextStyle(fontSize: 18),
),

const SizedBox(height: 4),

Text(
match.kelas,
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.w600,
),
),

],

),

),

),

const SizedBox(height: 20),

Row(

children: [

Expanded(

child: Card(

color: Colors.red.shade100,

child: Padding(

padding: const EdgeInsets.all(16),

child: Column(

children: [

const Text(
"MERAH",
style: TextStyle(
color: Colors.red,
fontSize: 22,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 10),

Text(
match.atletMerah,
textAlign: TextAlign.center,
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 5),

Text(
match.kontingenMerah,
textAlign: TextAlign.center,
),

],

),

),

),

),

const SizedBox(width: 12),

Expanded(

child: Card(

color: Colors.blue.shade100,

child: Padding(

padding: const EdgeInsets.all(16),

child: Column(

children: [

const Text(
"BIRU",
style: TextStyle(
color: Colors.blue,
fontSize: 22,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 10),

Text(
match.atletBiru,
textAlign: TextAlign.center,
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 5),

Text(
match.kontingenBiru,
textAlign: TextAlign.center,
),

],

),

),

),

),

],

),