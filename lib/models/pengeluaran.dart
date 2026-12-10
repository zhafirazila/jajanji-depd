enum Kategori {
  makanan('Makanan'),
  jajan('Jajan'),
  transportasi('Transportasi'),
  belanja('Belanja'),
  hiburan('Hiburan'),
  tagihan('Tagihan'),
  lainnya('Lainnya');

  const Kategori(this.label);
  final String label;
}

enum Pembayaran {
  tunai('Tunai'),
  digital('Digital');

  const Pembayaran(this.label);
  final String label;
}

/// Nominal selalu berupa bilangan bulat rupiah, bukan angka pecahan.
class Pengeluaran {
  const Pengeluaran(
      {this.id,
      required this.nominal,
      required this.kategori,
      required this.metode,
      required this.tanggal,
      this.catatan = ''});
  final int? id;
  final int nominal;
  final Kategori kategori;
  final Pembayaran metode;
  final DateTime tanggal;
  final String catatan;

  Map<String, Object?> toMap() => {
        if (id != null) 'id': id,
        'nominal': nominal,
        'kategori': kategori.name,
        'metode': metode.name,
        'tanggal': tanggal.millisecondsSinceEpoch,
        'catatan': catatan,
      };
  factory Pengeluaran.fromMap(Map<String, Object?> row) => Pengeluaran(
        id: row['id'] as int,
        nominal: row['nominal'] as int,
        kategori: Kategori.values.byName(row['kategori'] as String),
        metode: Pembayaran.values.byName(row['metode'] as String),
        tanggal: DateTime.fromMillisecondsSinceEpoch(row['tanggal'] as int),
        catatan: row['catatan'] as String,
      );
}
