import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:api_criptomonedas/cripto.dart';

class ApiService {
  final String baseUrl = 'https://api.coingecko.com/api/v3/coins/markets?vs_currency=usd';

  //GET
  Future<List<Cripto>> getCripto() async {
    final response = await http.get(Uri.parse(baseUrl));
    if (response.statusCode == 200) {
      List<dynamic> body = jsonDecode(response.body);
      return body.map((item) {
        return Cripto.fromMap(item);
      }).toList();
    }
    return [];
  }
}

     