import 'package:dart_tester/helper/cart_helper.dart';
// import 'package:dart_tester/helper/cart_helper.dart';
import 'package:dart_tester/model/car.dart';
import 'package:dart_tester/model/cartitem.dart';
// import 'package:dart_tester/helper/user_helper.dart' as users;
// import 'package:dart_tester/model/user.dart';

void main(List<String> arguments) async {
  // ambilProduk();
  // print("Ambil data dari user...");
  // User produk = await users.getUserById(5);
  // print(produk.email);
print("sedang mengambil data");
//membuat objek untuk menampung data user
// Cart cart = await Cart_helper().tambah_cart(1);
// print(cart);

//membuat user  
Cart haha = Cart(
  id: 1,
  userId: 1,
  products: [
    CartItem(productId: 2, quantity: 1) // contoh
  ],
);
int idcartBaru = await Cart_helper().tambah_cart(haha);
print("id cart yang baru dibuat: $idcartBaru");

//update
Cart Update = Cart(id: 1, userId: 1, products: [CartItem(productId: 1, quantity: 7)],);
Cart hasil= await Cart_helper().pembaruan_cart(Update);
print("ini hasil update : $hasil");

 List<dynamic> carts = await Cart_helper().tambah_semua_cart();
 print(carts[0].id); 
print(carts[0].userId);
print(carts[0].products[0].productId);
print(carts[0].products[0].quantity);
}