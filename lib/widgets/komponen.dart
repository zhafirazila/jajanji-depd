import 'package:flutter/material.dart';
import '../core/tema.dart';
import '../core/format.dart';
import '../models/pengeluaran.dart';

class Latar extends StatelessWidget {
  const Latar({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => DecoratedBox(
      decoration: const BoxDecoration(
          gradient: RadialGradient(
              center: Alignment(1, -0.7),
              radius: 1.45,
              colors: [Color(0xFF247D54), emerald, forest],
              stops: [0, .48, 1])),
      child: child);
}

class Panel extends StatelessWidget {
  const Panel({super.key, required this.child});
  final Widget child;
  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          gradient: const LinearGradient(
              colors: [Color(0xFFE4FAEA), mint, Color(0xFFEAFBEF)],
              begin: Alignment.topRight,
              end: Alignment.bottomLeft)),
      child: DefaultTextStyle.merge(
          style: const TextStyle(color: ink), child: child));
}

class TombolUtama extends StatelessWidget {
  const TombolUtama(
      {super.key, required this.teks, required this.onPressed, this.icon});
  final String teks;
  final VoidCallback? onPressed;
  final IconData? icon;
  @override
  Widget build(BuildContext context) => DecoratedBox(
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
              colors: onPressed == null
                  ? [Colors.grey, Colors.grey]
                  : const [Color(0xFFD7FDA5), Color(0xFF54CA6B)])),
      child: Material(
          color: Colors.transparent,
          child: InkWell(
              borderRadius: BorderRadius.circular(18),
              onTap: onPressed,
              child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (icon != null) ...[
                          Icon(icon, color: ink, size: 20),
                          const SizedBox(width: 8)
                        ],
                        Flexible(
                            child: Text(teks,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                    color: ink,
                                    fontWeight: FontWeight.w800,
                                    fontSize: 15)))
                      ])))));
}

IconData ikonKategori(Kategori k) => switch (k) {
      Kategori.makanan => Icons.lunch_dining,
      Kategori.jajan => Icons.local_cafe_outlined,
      Kategori.transportasi => Icons.directions_bus_outlined,
      Kategori.belanja => Icons.shopping_bag_outlined,
      Kategori.hiburan => Icons.sports_esports_outlined,
      Kategori.tagihan => Icons.receipt_long_outlined,
      Kategori.lainnya => Icons.more_horiz,
    };
Color warnaKategori(Kategori k) => Color(switch (k) {
      Kategori.makanan => 0xFFF9B643,
      Kategori.jajan => 0xFFF16F7E,
      Kategori.transportasi => 0xFF60CED1,
      Kategori.belanja => 0xFFFF9B52,
      Kategori.hiburan => 0xFFA98AF3,
      Kategori.tagihan => 0xFFA99CFF,
      Kategori.lainnya => 0xFFC9E2CE
    });

class IkonKategori extends StatelessWidget {
  const IkonKategori(this.kategori, {super.key, this.size = 40});
  final Kategori kategori;
  final double size;
  @override
  Widget build(BuildContext context) => Container(
      width: size,
      height: size,
      decoration:
          BoxDecoration(color: ink, borderRadius: BorderRadius.circular(12)),
      child: Icon(ikonKategori(kategori),
          color: warnaKategori(kategori), size: size * .55));
}

class BarisTransaksi extends StatelessWidget {
  const BarisTransaksi({super.key, required this.data, required this.onTap});
  final Pengeluaran data;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => InkWell(
      onTap: onTap,
      child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10),
          child: Row(children: [
            IkonKategori(data.kategori),
            const SizedBox(width: 10),
            Expanded(
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  Text(data.kategori.label,
                      style: const TextStyle(
                          color: ink, fontWeight: FontWeight.bold)),
                  Text(
                      '${data.metode.label}${data.catatan.isEmpty ? '' : ' · ${data.catatan}'}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: Color(0xFF527363), fontSize: 12))
                ])),
            const SizedBox(width: 6),
            Text(rupiah(-data.nominal),
                style:
                    const TextStyle(color: ink, fontWeight: FontWeight.bold)),
            const Icon(Icons.chevron_right, color: ink, size: 18)
          ])));
}

class Kosong extends StatelessWidget {
  const Kosong({super.key, required this.teks, this.onTap});
  final String teks;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 26),
      child: Column(children: [
        const CircleAvatar(
            radius: 30,
            backgroundColor: Color(0xFFB6EAC9),
            child: Icon(Icons.receipt_long_outlined, color: ink, size: 30)),
        const SizedBox(height: 14),
        Text(teks,
            textAlign: TextAlign.center,
            style: const TextStyle(color: ink, fontWeight: FontWeight.bold)),
        if (onTap != null) ...[
          const SizedBox(height: 14),
          TombolUtama(teks: 'Catat pengeluaran pertama', onPressed: onTap)
        ]
      ]));
}

class TotalCard extends StatelessWidget {
  const TotalCard(
      {super.key,
      required this.label,
      required this.total,
      required this.keterangan});
  final String label, keterangan;
  final int total;
  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFF81C6A0)),
          gradient: const LinearGradient(
              colors: [ink, Color(0xFF28865D), Color(0xFF9BE5AD)],
              begin: Alignment.bottomLeft,
              end: Alignment.topRight)),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
        const SizedBox(height: 10),
        FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(rupiah(total),
                style: const TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w900,
                    color: Colors.white))),
        const SizedBox(height: 8),
        Text(keterangan, style: const TextStyle(color: muted, fontSize: 12))
      ]));
}
