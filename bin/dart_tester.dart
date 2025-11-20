// import 'package:dart_tester/helper/produk_helper.dart';
// import 'package:dart_tester/model/produk.dart';
// // import 'package:dart_tester/helper/user_helper.dart' as users;
// // import 'package:dart_tester/model/user.dart';

// void main(List<String> arguments) async {
//   // ambilProduk();
//   // print("Ambil data dari user...");
//   // User produk = await users.getUserById(5);
//   // print(produk.email);
// print("sedang mengambil data");
// //membuat objek untuk menampung data user
// Produk produk = await Produk_helper().ambil_produk(1);
// print(produk);

// //membuat user  
// Produk haha = Produk(id: 10, title: "kopi", price: 2.000, description: "buat ngopi", category: "minuman", image:"https://i.imgur.com/7yUvePI.jpeg" );
// //kiri m data ke endpoint

// int idProdukBaru = await Produk_helper().tambah_produk(haha);
// print("id Produk yang baru dibuat: $idProdukBaru");

// //update
// Produk Update = Produk(id: 2, title: "malkist coklat", description: "malkist yang rasanya coklat", price: 1.000, category: "makanan", image: "https://image.shutterstock.com/z/stock-photo-chocolate-crackers-on-the-cutting-board-123456789.jpg");
// Produk hasil= await Produk_helper().pembaruan_produk(Update);
// print("ini hasil update : $hasil");

//  List<dynamic> coba = await Produk_helper().tambah_semua_produk();
//   print(coba[0].title);
// }