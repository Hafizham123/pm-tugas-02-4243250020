import 'dart:io';

void main() {
  
  final Map<String, ({String nama, String kategori, int harga})> katalog = {
    'P01': (nama: 'Kopi Sidikalang 250 g', kategori: 'Kopi', harga: 45000),
    'P02': (nama: 'Kopi Gayo 250 g', kategori: 'Kopi', harga: 55000),
    'P03': (nama: 'Teh Kayu Aro 100 g', kategori: 'Teh', harga: 25000),
    'P04': (nama: 'Gula Aren 500 g', kategori: 'Pemanis', harga: 30000),
    'P05': (nama: 'Bolu Meranti', kategori: 'Makanan', harga: 80000),
  };

  print('KATALOG TOKO');
  
  print('=' * 52);
  print(
    '${'Kode'.padRight(6)} | ${'Nama Produk'.padRight(25)} | ${'Harga'.padLeft(13)}',
  );
  print('-' * 52);
  katalog.forEach((kode, produk) {
    final hargaStr = 'Rp${produk.harga}';
    print(
      '${kode.padRight(6)} | ${produk.nama.padRight(25)} | ${hargaStr.padLeft(13)}',
    );
  });
  print('=' * 52);

  stdout.write('\nPesanan (contoh: P01x2, P03x1): ');
  final String input = stdin.readLineSync() ?? '';

  
  final List<({String kode, String nama, String kategori, int harga, int qty})>
      pesananValid = [];
  final List<String> itemDitolak = [];

  
  if (input.trim().isNotEmpty) {
    final daftarInput = input.split(',');

    for (final mentah in daftarInput) {
      final itemStr = mentah.trim();
      if (itemStr.isEmpty) continue;

      final bagian = itemStr.toLowerCase().split('x');
      if (bagian.length != 2) {
        itemDitolak.add('$itemStr (format salah)');
        continue;
      }

      final kode = bagian[0].trim().toUpperCase();
      final qty = int.tryParse(bagian[1].trim());

      
      final produk = katalog[kode];

      if (produk == null) {
        itemDitolak.add('$itemStr (kode tidak ditemukan)');
      } else if (qty == null || qty <= 0) {
        itemDitolak.add('$itemStr (jumlah tidak valid)');
      } else {
        pesananValid.add((
          kode: kode,
          nama: produk.nama,
          kategori: produk.kategori,
          harga: produk.harga,
          qty: qty,
        ));
      }
    }
  }

  
  final daftarDenganSubtotal = pesananValid.map((item) {
    return (
      nama: item.nama,
      kategori: item.kategori,
      harga: item.harga,
      qty: item.qty,
      subtotal: item.harga * item.qty,
    );
  }).toList();

  final int total = daftarDenganSubtotal.fold(
    0,
    (akumulasi, item) => akumulasi + item.subtotal,
  );

  
  final int diskon = total >= 100000 ? (total * 0.10).round() : 0;
  final int jumlahBayar = total - diskon;

  
  final Set<String> kategoriDibeli =
      daftarDenganSubtotal.map((item) => item.kategori).toSet();

  
  print('\n================== STRUK BELANJA ==================');
  if (daftarDenganSubtotal.isEmpty) {
    print('Tidak ada item valid yang dibeli.');
  } else {
    for (final item in daftarDenganSubtotal) {
      final namaQty = '${item.nama} (${item.qty}x)';
      final subStr = 'Rp${item.subtotal}';
      print('${namaQty.padRight(35)} ${subStr.padLeft(15)}');
    }
    print('-' * 51);
    print('${'Total'.padRight(35)} ${'Rp$total'.padLeft(15)}');
    print('${'Diskon (10%)'.padRight(35)} ${'Rp$diskon'.padLeft(15)}');
    print('${'Jumlah Bayar'.padRight(35)} ${'Rp$jumlahBayar'.padLeft(15)}');
    print('=' * 51);
    print('Kategori dibeli : ${kategoriDibeli.join(', ')}');
  }

  if (itemDitolak.isNotEmpty) {
    print('\nItem ditolak:');
    for (final ditolak in itemDitolak) {
      print('- $ditolak');
    }
  }
  print('===================================================');
}