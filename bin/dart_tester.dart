import 'package:dart_tester/helper/user_helper.dart';
import 'package:dart_tester/model/user.dart';
// import 'package:dart_tester/helper/user_helper.dart' as users;
// import 'package:dart_tester/model/user.dart';

void main(List<String> arguments) async {
  // ambilProduk();
  // print("Ambil data dari user...");
  // User pengguna = await users.getUserById(5);
  // print(pengguna.email);
print("sedang mengambil data");
//membuat objek untuk menampung data user
User pengguna = await UserHelper().getUserById(2);
print(pengguna);

//membuat user  
User haha = User(id: 10, username: "fatimah", email: "fatimah@gmail", password: "22222222");
;
//kiri m data ke endpoint

int idUserBaru = await UserHelper().createUser(haha);
print("id user yang baru dibuat: $idUserBaru");

//update
User Update = User(id: 2, username: "saturnus", email: "saturnus@gmail.com", password: "1234566");
User hasil= await UserHelper().updateUser(Update);
print("ini hasil update : $hasil");

 List<dynamic> coba = await UserHelper().tambahkanSemuaPengguna();
  print(coba[0].username);
}