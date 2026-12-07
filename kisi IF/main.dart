import 'dart:io';

import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

void main() {
  List<Produk> katalog = [];

  // var produkbaru1= Produksususteril(harga: 10000.0, id: 1, kemasan: 'kaca', nama: 'susu beruang');
  // var produkbaru2= Produksusuuht(harga: 12000.0, id: 2, nama: 'susu uht', rasa: 'cokelat');
  // katalog.add(produkbaru1);
  // katalog.add(produkbaru2);


  // for (var element in katalog) {
  //   if (element is Produksususteril) {
  //     print(element.getkemasan);
  //   }
  //   if (element is Produksusuuht) {
  //     print(element.getrasa);
  //   }
  // }
int nomor = 1;
void menu(){
print('========================');
print('Supermarket Susu fresh');
print('========================');
print('1. Tambah Produk');
print('2. Lihat Produk');
print('3. Hapus Produk');
print('========================');
}
menu();
stdout.write('Pilih Menu (1/2/3): ');
String? Jenis = stdin.readLineSync();

if (Jenis == '1') {
  print('-- Tambah Produk --');
  print('========================');
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  print('========================');
  stdout.write('Pilih Produk (1/2): ');
  String? produk = stdin.readLineSync();

  if (produk == '1') {
  stdout.write('Nama Produk Susu Steril : ');
   String nama = stdin.readLineSync() ?? '';

  stdout.write('Harga Produk Susu Steril : ');
   double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

  stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2.Kaleng): ');
   String kemasan = stdin.readLineSync()?? '';
  

  stdout.write('Apakah ada diskon? (ya/tidak): ');
    String? adaDiskon = stdin.readLineSync();
    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Persentase diskon (tanpa %): ');
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }else {};

    Produksususteril PRODUKSUSUSTERIL = Produksususteril(
      id: nomor, 
      nama: nama, 
      harga: harga , 
      kemasan: kemasan
      );

if (persen > 0) {
      double hasil = PRODUKSUSUSTERIL.hargaDiskon(persen, harga);
      PRODUKSUSUSTERIL.sethargadiskon = hasil;
    }

    katalog.add(PRODUKSUSUSTERIL);
    nomor++;
    print('Produk Berhasil Ditambahkan');
    print('========================');
    menu();

    
}
}
if (Jenis == '2') {
void lihatproduk() {
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  int no = 1;
  for (var element in katalog) {
    if (element is Produksususteril) {
      var diskon = element.gethargadiskon > 0
          ? element.gethargadiskon
          : 'Tidak ada Diskon';
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getkemasan} | $diskon');
    } else if (element is Produksusuuht) {
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getrasa}');
    }
    no++;
  }
}
}
}