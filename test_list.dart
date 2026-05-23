import 'dart:convert';
import 'package:http/http.dart' as http;

void main() async {
  const apiKey = 'AIzaSyBiHN523sYqw9c3WXyv0TYzPRaq26mEQ8I';
  final url = Uri.parse('https://generativelanguage.googleapis.com/v1beta/models?key=' + apiKey);
  
  final response = await http.get(url);
  final jsonMap = jsonDecode(response.body);
  final models = jsonMap['models'] as List;
  
  for (var m in models) {
    if (m['supportedGenerationMethods']?.contains('generateContent') == true) {
      print(m['name']);
    }
  }
}
