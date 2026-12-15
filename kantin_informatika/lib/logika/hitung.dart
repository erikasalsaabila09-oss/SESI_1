
import 'package:kantin_informatika/menu.dart';

int hitungTotal(List<ItemPesanan> isi, {int ongkir = 0}) {
  return isi.fold<int>(
    0,
    (total, item) => total + item.totalHarga,
  ) - ongkir;
}
