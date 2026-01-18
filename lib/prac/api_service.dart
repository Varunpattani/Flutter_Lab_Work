import 'dart:convert';

import 'package:http/http.dart' as http;
class ApiService{

  Future<List<Map<String,dynamic>>> getAllData() async {
    final url = Uri.parse("https://67c84db50acf98d07085edaa.mockapi.io/matri/students");
    final res = await http.get(url);
    List<Map<String,dynamic>> data = List<Map<String,dynamic>>.from(jsonDecode(res.body));
    return data;
  }

  Future<void> addData(Map<String,dynamic> data) async{
  final url = Uri.parse("https://67c84db50acf98d07085edaa.mockapi.io/matri/students");
  final res = await http.post(url,headers: {"Content-Type" : "application/json"},body: jsonEncode(data));
  }

  Future<void> deleteData(String id) async {
    final url = Uri.parse("https://67c84db50acf98d07085edaa.mockapi.io/matri/students/$id");
    final res = await http.delete(url);
  }

  Future<void> updateData(String id, Map<String,dynamic> data) async{
    final url = Uri.parse("https://67c84db50acf98d07085edaa.mockapi.io/matri/students/$id");
    final res = await http.put(url,headers: {"Content-Type":"application/json"},body: jsonEncode(data));
  }
}