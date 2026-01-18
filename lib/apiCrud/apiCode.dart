import 'dart:convert';
import 'package:demo/apiCrud/students.dart';
import 'package:http/http.dart' as http;

class ApiCode {
  String baseUrl = "https://67c84db50acf98d07085edaa.mockapi.io/matri/";

  Future<List<Students>> getStudents() async {
    http.Response res = await http.get(Uri.parse(baseUrl + 'students'));
    List<Students> stds = [];
    convertJSONToData(res).forEach((element) {
      stds.add(Students.toStudents(element));
    });
    return stds;
  }

  Future<Students> getStudentByName(String id) async{
      var res = await http.get(Uri.parse(baseUrl + 'students/$id'));
      dynamic data = convertJSONToData(res);
      Students stu = Students.toStudents(data);
      return stu;
  }
  Future<void> deleteStudent(String id) async {
    var res =  await http.delete(Uri.parse(baseUrl + 'students/$id'));
  }
  Future<void> addStudent(Students stu) async{
    var res = await http.post(Uri.parse(baseUrl + 'students'));
      body:stu.toMap();
  }

  dynamic convertJSONToData(http.Response res) {
    if (res.statusCode >= 200 && res.statusCode < 300) {
      try {
        return jsonDecode(res.body);
      } catch (e) {
        print('JSON Decode Error: $e, body: ${res.body}');
        return res.body;
      }
    } else if (res.statusCode == 404) {
      return 'PAGE NOT FOUND PLEAE CHECK YOUR URL';
    } else if (res.statusCode == 500) {
      return 'SERVER ERROR';
    } else {
      print('API Error: StatusCode: ${res.statusCode}, Body: ${res.body}');
      return 'Error: ${res.statusCode}';
    }
  }
}

