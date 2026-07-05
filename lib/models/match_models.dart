class MatchModel {
  String nomorPartai;
  String arena;
  String kelas;

  String atletMerah;
  String kontingenMerah;

  String atletBiru;
  String kontingenBiru;

  int skorMerah;
  int skorBiru;

  int babak;

  MatchModel({
    required this.nomorPartai,
    required this.arena,
    required this.kelas,
    required this.atletMerah,
    required this.kontingenMerah,
    required this.atletBiru,
    required this.kontingenBiru,
    this.skorMerah = 0,
    this.skorBiru = 0,
    this.babak = 1,
  });
}