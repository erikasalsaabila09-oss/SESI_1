
import 'package:flutter_test/flutter_test.dart';
import 'package:kantin_informatika/logika/hitung.dart';
import 'package:kantin_informatika/menu.dart';

void main() {
  final isi = [
    const ItemPesanan(
      menu: Menu(
        id: 1,
        nama: 'Nasi Goreng',
        harga: 15000,
        kategori: 'makanan',
        tersedia: true,
      ),
      jumlahPorsi: 2,
      namaPemesan: 'Erika',
    ),
    const ItemPesanan(
      menu: Menu(
        id: 2,
        nama: 'Es Teh',
        harga: 4000,
        kategori: 'minuman',
        tersedia: true,
      ),
      jumlahPorsi: 1,
      namaPemesan: 'Erika',
    ),
  ];

  group('hitungTotal', () {
    test('2 nasi goreng + 1 es teh = 34.000', () {
      expect(hitungTotal(isi), 34000);
    });

    test('ongkir ikut dijumlahkan', () {
      expect(hitungTotal(isi, ongkir: 5000), 39000);
    });

    test('keranjang kosong bernilai 0', () {
      expect(hitungTotal([]), 0);
    });

    test('3 porsi soto ayam tanpa ongkir', () {
      final soto = [
        const ItemPesanan(
          menu: Menu(
            id: 3,
            nama: 'Soto Ayam',
            harga: 13000,
            kategori: 'makanan',
            tersedia: true,
          ),
          jumlahPorsi: 3,
          namaPemesan: 'Erika',
        ),
      ];

      expect(hitungTotal(soto), 39000);
    });
  });
}
