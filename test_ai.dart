import 'package:google_generative_ai/google_generative_ai.dart';

void main() async {
  const apiKey = 'AIzaSyBiHN523sYqw9c3WXyv0TYzPRaq26mEQ8I';
  
  final models = ['gemini-1.5-flash', 'gemini-1.5-flash-latest', 'gemini-pro', 'gemini-1.0-pro'];
  
  for (var modelName in models) {
    try {
      print('Testing $modelName...');
      final model = GenerativeModel(model: modelName, apiKey: apiKey);
      final content = [Content.text('Hello')];
      final response = await model.generateContent(content);
      print('SUCCESS with $modelName: ${response.text}');
    } catch (e) {
      print('FAILED $modelName: $e');
    }
  }
}
