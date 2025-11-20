import 'dart:convert';
import 'package:dart_tester/model/car.dart';
import 'package:http/http.dart' as fatimah;
import 'package:path/path.dart';

class Cart_helper{


  final Map<String,String> header ={
    "Content-type":"application/json"
  };

  //tambah produk
  Future<int> tambah_cart(Cart id)async{
    var url = Uri.parse("https://fakestoreapi.com/carts");
    try{
      var reaksi = await fatimah.post(url,headers: header,body: jsonEncode(id.toMap()));
      if
        (reaksi.statusCode ==201){
          var json =jsonDecode(reaksi.body);
          return json["id"];
        }else{
          throw Exception("hahah eror :${reaksi.statusCode}");
      }

    }catch (e){
      throw Exception("kesalahan :$e");
    }
  }

  //pembaruan cart
   Future<Cart> pembaruan_cart(Cart p)async{
   var url= Uri.parse("https://fakestoreapi.com/carts/${p.id}");
   try{
    var reaksi = await fatimah.put(url, headers: header,body: jsonEncode(p.toMap()));
      if
        (reaksi.statusCode ==200){
          var json =jsonDecode(reaksi.body);
          return Cart.fromMap(json);
        }else{
          int kode =reaksi.statusCode;
          throw Exception("hahahaha kesalahan :$kode");
   } 
  }catch (e){
    throw Exception("Kesalahan: $e");
  }
}
//ambil semua 
Future<List<dynamic>> tambah_semua_cart()async{
  var url = Uri.parse("https://fakestoreapi.com/carts");
  try{
    var reaksi = await fatimah.get(url);
    if(reaksi.statusCode == 200 ){
      var json = jsonDecode(reaksi.body);
      return json.map((item)=>Cart.fromMap(item)).toList();
    }else{
      throw Exception("hahahaha kesalahan: ${reaksi.statusCode}");
      
    }
  }catch (e){
    throw Exception("Kesalahan: $e");
  }
}
}