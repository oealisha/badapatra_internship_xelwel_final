import 'dart:convert';
import 'package:http/http.dart' as http;
import 'notice_model.dart';

class ApiService {
  static const String baseUrl = 'https://your-api.com'; // Replace with your API base

  static Future<List<Notice>> fetchNotices() async {
    final response = await http.get(Uri.parse('$baseUrl/notices'));

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final List<dynamic> noticesJson = data['data'];
      return noticesJson.map((json) => Notice.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load notices');
    }
  }
}
