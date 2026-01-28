import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:homework_8/models/Beauty.dart';

class Api {
  final String link = "https://dummyjson.com/products";
  Future <List<Beauty>> getData() async{
    
    var uri = Uri.parse(link);
    var response = await http.get(uri); 
    var result = jsonDecode(response.body);
    List <Beauty> data = [];
    for (var element in result["products"]) {
      data.add(Beauty.fromjson(element));
    }
    return data;
  }
}