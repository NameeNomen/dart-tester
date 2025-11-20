import 'dart:convert';
import 'package:dart_tester/model/produk.dart';
import 'package:http/http.dart' as fatimah;
import 'package:path/path.dart';

class Produk_helper{
  final Map<String,String> header ={
    "Content-type":"application/json"
  };

  //tambah produk
  Future<int> tambah_produk(Produk id)async{
    var url = Uri.parse("https://fakestoreapi.com/products");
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

  //update user
  Future<Produk> pembaruan_produk(Produk p)async{
   var url= Uri.parse("https://fakestoreapi.com/products/${p.id}");
   try{
    var reaksi = await fatimah.put(url, headers: header,body: jsonEncode(p.toMap()));
      if
        (reaksi.statusCode ==200){
          var json =jsonDecode(reaksi.body);
          return Produk.fromMap(json);
        }else{
          int kode =reaksi.statusCode;
          throw Exception("hahahaha kesalahan :$kode");
   } 
  }catch (e){
    throw Exception("Kesalahan: $e");
  }

}

//get user bedarsarkan id
Future<Produk> ambil_produk(int a)async{
  var url=Uri.parse("https://fakestoreapi.com/products/$a");
  try{
    var reaksi = await fatimah.get(url);
    if(reaksi.statusCode == 200){
      var json =jsonDecode(reaksi.body);
      return Produk.fromMap(json);
    }else{
      int kode=reaksi.statusCode;
      throw Exception("hahahaha kesalahan :$kode");
    }
  }catch (e){
    throw Exception("Kelasahan: $e");
  }
}

//ambil smeua
Future<List<dynamic>> tambah_semua_produk()async{
  var url = Uri.parse("https://fakestoreapi.com/products");
  try{
    var reaksi = await fatimah.get(url);
    if(reaksi.statusCode == 200 ){
      var json = jsonDecode(reaksi.body);
      return json.map((item)=>Produk.fromMap(item)).toList();
    }else{
      throw Exception("hahahaha kesalahan: ${reaksi.statusCode}");
      
    }
  }catch (e){
    throw Exception("Kesalahan: $e");
  }
}
}

