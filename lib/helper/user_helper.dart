// import 'package:http/http.dart' as http;
// import 'package:dart_tester/model/user.dart';

// // function ambil data user dari server
// Future<User> getUserById(int id) async{
//   var alamat = Uri.parse("https://fakestoreapi.com/users/$id");
//   print("Sedang mengambil data user....");

//   // error handler jika terjadi error
//   try {
//     // lakukan request http ke endpoint
//     var respon = await http.get(alamat);
//     // cek status code dari server
//     if (respon.statusCode == 200) {
//       User pengguna = User.fromJson(respon.body);
//       return pengguna;
//     } else {
//       // jika gagal
//       throw Exception("Gagal mengambil data...");
//     }
//   } catch (e) {
//     throw Exception("Terjadi Kesalahan : $e");
//   }
// }
import 'dart:convert';
import 'package:dart_tester/model/user.dart';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';
class UserHelper {
 final Map<String,String> header ={
  "Content-type":"application/json"
 };
//method membuat user baru
Future<int> createUser(User sit)async{
   var url = Uri.parse("https://fakestoreapi.com/users");
try {
  var respon = await http.post(url,headers: header,body: jsonEncode(sit.toMap(
    
  )));
  if (respon.statusCode ==201) {
    var json = jsonDecode(respon.body);
    return json["id"];
  }else{
    throw Exception("eror status code :${respon.statusCode}");

  }
} catch (e) {
 throw Exception("Error: $e"); 
}
}
//update user
 Future<User> updateUser(User p) async{
     var url = Uri.parse("https://fakestoreapi.com/users/${p.id}");

    try {
      //nilai yang tidak sesui if // baris yang salah di try
      var respon = await http.put(url,headers: header,body: jsonEncode(p.toMap(
    
  )));
      if (respon.statusCode == 200) {
        //konversi respon ke format map
        var json = jsonDecode(respon.body);
        //konversi menjado objek user

        return User.fromMap(json);

      }else{
        int kode =respon.statusCode;
        throw Exception("eror koneksi status :$kode");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }


  //method ambil user berdasarkan id
  Future<User> getUserById(int fat) async{
     var url = Uri.parse("https://fakestoreapi.com/users/$fat");

    try {
      //nilai yang tidak sesui if // baris yang salah di try
      var respon = await http.get(url);
      if (respon.statusCode == 200) {
        //konversi respon ke format map
        var json = jsonDecode(respon.body);
        //konversi menjado objek user

        return User.fromMap(json);

      }else{
        int kode =respon.statusCode;
        throw Exception("eror koneksi status :$kode");
      }
    } catch (e) {
      throw Exception("Error: $e");
    }
  }

  //untuk mendapatkan semua data user
  Future<List<dynamic>> tambahkanSemuaPengguna() async{
 var url = Uri.parse("https://fakestoreapi.com/users");
try {
  var respon = await http.get(url);
  if (respon.statusCode == 200) {
    //konversi respon body menjadi dynsmic
    var json = jsonDecode(respon.body);
    // List<User> sementara = [];
    // for (var item in json) {
    //   sementara.add(User.fromMap(item));
    // }
//tester return
return json.map((item)=>User.fromMap(item)).toList();
  }else{
throw Exception("eror koneksi status :${respon.statusCode}");
  }
} catch (e) {
  throw Exception("Error: $e");

}
  }
}
//list kogniser itu apa