import 'dart:convert';
import 'package:http/http.dart' as http;

class Api {
  static const String baseUrl = "http://10.0.2.2:5000";

  static Future<Map<String, dynamic>> generatePlan(
      String goal, String experience) async {

    final response = await http.post(
      Uri.parse('$baseUrl/generate-plan'),
      headers: {'Content-Type': 'application/json'},
      body: jsonEncode({
        'goal_text': goal,
        'experience_level': experience,
      }),
    );

    return jsonDecode(response.body);
  }
}
