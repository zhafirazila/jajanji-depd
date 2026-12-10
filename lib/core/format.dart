String rupiah(int n) {
  final s = n
      .abs()
      .toString()
      .replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (_) => '.');
  return '${n < 0 ? '-' : ''}Rp$s';
}

const bulanId = [
  'Januari',
  'Februari',
  'Maret',
  'April',
  'Mei',
  'Juni',
  'Juli',
  'Agustus',
  'September',
  'Oktober',
  'November',
  'Desember'
];
String bulanLabel(DateTime d) => '${bulanId[d.month - 1]} ${d.year}';
String tanggalLabel(DateTime d) => '${d.day} ${bulanLabel(d)}';
