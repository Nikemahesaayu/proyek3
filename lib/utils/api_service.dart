import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api.dart';

class ApiService {
  static Future<List<String>> getAvailableSlots(
    int muaId,
    String date,
  ) async {
    final response = await http.get(
      Uri.parse(
        '${Api.baseUrl}/mua/$muaId/availability?date=$date',
      ),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      return List<String>.from(
        data['available_slots'] ?? [],
      );
    }

    throw Exception('Gagal mengambil slot');
  }
}