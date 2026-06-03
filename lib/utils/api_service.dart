import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api.dart';

class ApiService {

  static Future<List<dynamic>> getMuas() async {

    final response = await http.get(
      Uri.parse('${Api.baseUrl}/mobile/mua'),
    );

    if (response.statusCode == 200) {

      final data = jsonDecode(response.body);

      return data['data'];

    }

    throw Exception('Gagal mengambil data MUA');
  }

  static Future<Map<String, dynamic>> getAvailability(
    int muaId,
    String date,
  ) async {

    final response = await http.get(
      Uri.parse(
        '${Api.baseUrl}/mua/$muaId/availability?date=$date',
      ),
    );

    if (response.statusCode == 200) {

      return jsonDecode(response.body);

    }

    throw Exception('Gagal mengambil jadwal');
  }
}