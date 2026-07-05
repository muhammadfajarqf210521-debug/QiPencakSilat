import 'package:flutter/material.dart';

class MatchProvider extends ChangeNotifier {
  // Informasi Pertandingan
  String nomorPartai = "";
  String arena = "";
  String gelanggang = "";
  String kelas = "";

  // Atlet Merah
  String atletMerah = "";
  String kontingenMerah = "";

  // Atlet Biru
  String atletBiru = "";
  String kontingenBiru = "";

  // Pengaturan
  int durasiMenit = 2;
  int durasiDetik = 0;

  int istirahatMenit = 1;
  int istirahatDetik = 0;

  int jumlahBabak = 3;
  int babak = 1;

  // Skor
  int skorMerah = 0;
  int skorBiru = 0;

  // Status
  String status = "SIAP";
  bool pertandinganDimulai = false;

  void setData({
    required String nomorPartai,
    required String arena,
    required String gelanggang,
    required String kelas,
    required String atletMerah,
    required String kontingenMerah,
    required String atletBiru,
    required String kontingenBiru,
    required int durasiMenit,
    required int durasiDetik,
    required int istirahatMenit,
    required int istirahatDetik,
    required int jumlahBabak,
  }) {
    this.nomorPartai = nomorPartai;
    this.arena = arena;
    this.gelanggang = gelanggang;
    this.kelas = kelas;

    this.atletMerah = atletMerah;
    this.kontingenMerah = kontingenMerah;

    this.atletBiru = atletBiru;
    this.kontingenBiru = kontingenBiru;

    this.durasiMenit = durasiMenit;
    this.durasiDetik = durasiDetik;

    this.istirahatMenit = istirahatMenit;
    this.istirahatDetik = istirahatDetik;

    this.jumlahBabak = jumlahBabak;

    babak = 1;
    skorMerah = 0;
    skorBiru = 0;
    status = "SIAP";
    pertandinganDimulai = false;

    notifyListeners();
  }

  void setStatus(String value) {
    status = value;
    notifyListeners();
  }

  void mulaiPertandingan() {
    pertandinganDimulai = true;
    status = "PERTANDINGAN BERLANGSUNG";
    notifyListeners();
  }

  void pausePertandingan() {
    status = "PAUSE";
    notifyListeners();
  }

  void selesaiBabak() {
    status = "BABAK SELESAI";
    notifyListeners();
  }

  void nextBabak() {
    if (babak < jumlahBabak) {
      babak++;
      status = "SIAP";
      notifyListeners();
    }
  }

  void tambahSkorMerah(int nilai) {
    skorMerah += nilai;
    notifyListeners();
  }

  void tambahSkorBiru(int nilai) {
    skorBiru += nilai;
    notifyListeners();
  }

  void kurangSkorMerah(int nilai) {
    skorMerah -= nilai;
    if (skorMerah < 0) skorMerah = 0;
    notifyListeners();
  }

  void kurangSkorBiru(int nilai) {
    skorBiru -= nilai;
    if (skorBiru < 0) skorBiru = 0;
    notifyListeners();
  }

  void resetSkor() {
    skorMerah = 0;
    skorBiru = 0;
    babak = 1;
    status = "SIAP";
    pertandinganDimulai = false;
    notifyListeners();
  }
}