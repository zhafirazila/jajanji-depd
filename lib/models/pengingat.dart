class Pengingat {
  const Pengingat({this.aktif = false, this.jam = 20, this.menit = 0});
  final bool aktif;
  final int jam;
  final int menit;

  String get label =>
      '${jam.toString().padLeft(2, '0')}:${menit.toString().padLeft(2, '0')}';

  Pengingat copyWith({bool? aktif, int? jam, int? menit}) => Pengingat(
        aktif: aktif ?? this.aktif,
        jam: jam ?? this.jam,
        menit: menit ?? this.menit,
      );
}
