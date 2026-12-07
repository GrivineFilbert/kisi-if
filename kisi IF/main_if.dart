import 'dart:io';
import 'produk.dart';
import 'produksususteril.dart';
import 'produksusuuht.dart';

// Penyimpanan data (polymorphism: bisa menampung Susu Steril & Susu UHT)
List<Produk> katalog = [];

// Auto-increment ID
int nomor = 1;

void main() {
  tampilmenu();
  stdout.write('Pilih Menu (1/2/3): ');
  String? pilihan = stdin.readLineSync();

  if (pilihan == '1') {
    tambahproduk();
  } else if (pilihan == '2') {
    lihatproduk();
  } else if (pilihan == '3') {
    hapusproduk();
  } else {
    print('Pilihan tidak valid');
  }
}

// ---------------------------------------------------------
// Tampilan menu utama
// ---------------------------------------------------------
void tampilmenu() {
  print('');
  print('--Supermarket Apa Adanya--');
  print('1. Tambah Produk');
  print('2. Lihat Produk');
  print('3. Hapus Produk');
}

// ---------------------------------------------------------
// Menu 1: Tambah Produk
// ---------------------------------------------------------
void tambahproduk() {
  print('');
  print('-- Tambah Produk --');
  print('1. Produk Susu Steril');
  print('2. Produk Susu UHT');
  stdout.write('Pilih Produk (1/2): ');
  String? jenis = stdin.readLineSync();

  if (jenis == '1') {
    // ----- Susu Steril -----
    stdout.write('Nama Produk Susu Steril : ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk Susu Steril : ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Kemasan Produk Susu Steril (1. Kaca / 2. Kaleng): ');
    String? pilihKemasan = stdin.readLineSync();

    String kemasan = '';
    if (pilihKemasan == '1') {
      kemasan = 'Kaca';
    } else if (pilihKemasan == '2') {
      kemasan = 'Kaleng';
    } else {
      kemasan = '';
    }

    stdout.write('Apakah ada Diskon (ya/tidak) : ');
    String? adaDiskon = stdin.readLineSync();

    int persen = 0;
    if (adaDiskon == 'ya') {
      stdout.write('Berapa persen diskon ? (tanpa %): ');
      persen = int.tryParse(stdin.readLineSync() ?? '') ?? 0;
    }

    // Buat objek Susu Steril
    Produksususteril susu = Produksususteril(
      id: nomor,
      nama: nama,
      harga: harga,
      kemasan: kemasan,
    );

    // Hitung harga diskon (method dari mixin Diskon)
    if (persen > 0) {
      double hasil = susu.hargaDiskon(persen, harga);
      susu.sethargadiskon = hasil;
    }

    katalog.add(susu);
  } else if (jenis == '2') {
    // ----- Susu UHT -----
    stdout.write('Nama Produk Susu UHT : ');
    String nama = stdin.readLineSync() ?? '';

    stdout.write('Harga Produk Susu UHT : ');
    double harga = double.tryParse(stdin.readLineSync() ?? '') ?? 0;

    stdout.write('Rasa Produk Susu UHT: ');
    String rasa = stdin.readLineSync() ?? '';

    Produksusuuht susu = Produksusuuht(
      id: nomor,
      nama: nama,
      harga: harga,
      rasa: rasa,
    );

    katalog.add(susu);
  } else {
    print('Jenis produk tidak valid');
    return; // batal tambah, nomor tidak bertambah
  }

  nomor++;
  print('Produk berhasil ditambahkan');
}

// ---------------------------------------------------------
// Menu 2: Lihat Produk
// ---------------------------------------------------------
void lihatproduk() {
  print('');
  print('-- Lihat Produk --');
  if (katalog.isEmpty) {
    print('Katalog masih kosong');
    return;
  }

  int no = 1;
  for (var element in katalog) {
    if (element is Produksususteril) {
      String info = 'Tidak ada Diskon';
      if (element.gethargadiskon > 0) {
        info = element.gethargadiskon.toString();
      }
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getkemasan} | $info');
    } else if (element is Produksusuuht) {
      print('$no. id : ${element.getid} | ${element.getnama} | '
          '${element.getharga} | ${element.getrasa}');
    }
    no++;
  }
}

// ---------------------------------------------------------
// Menu 3: Hapus Produk
// ---------------------------------------------------------
void hapusproduk() {
  // Tampilkan daftar dulu supaya user bisa lihat ID
  lihatproduk();

  // Proses hapus hanya jika katalog tidak kosong
  if (katalog.isEmpty) {
    return;
  }

  stdout.write('Pilih id produk yang mau dihapus (1/2/3...) : ');
  int? idHapus = int.tryParse(stdin.readLineSync() ?? '');

  // Cari berdasarkan getid (bukan berdasarkan indeks)
  int indeks = -1;
  for (int i = 0; i < katalog.length; i++) {
    if (katalog[i].getid == idHapus) {
      indeks = i;
      break;
    }
  }

  if (indeks == -1) {
    print('Produk tidak ada dalam list');
    return;
  }

  stdout.write(
      'Apakah Anda yakin hapus produk ${katalog[indeks].getnama}? (ya/tidak): ');
  String? konfirmasi = stdin.readLineSync();

  if (konfirmasi == 'ya') {
    katalog.removeAt(indeks);
    print('Produk berhasil dihapus');
  } else {
    print('Produk tidak jadi dihapus');
  }
}
