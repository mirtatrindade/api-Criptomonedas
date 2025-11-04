import 'dart:convert';

import 'package:api20252/album.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final String baseUrl = 'https://jsonplaceholder.typicode.com/albums';
  //GET
  Future<List<Album>> getAlbum() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((dynamic item) {
        return Album.fromMap(item);
      }).toList();
    }
    return [];
  }
  //DELETE
  Future<void> deleteAlbum(int index) async {
    final response = await http.delete(Uri.parse('$baseUrl/$index'));
    if (response.statusCode == 200) {
      print("Registro apagado com sucesso");
    }
  }
  //POST
  //PUT
}
