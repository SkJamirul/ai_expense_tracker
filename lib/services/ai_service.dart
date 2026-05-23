import 'dart:convert';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:google_generative_ai/google_generative_ai.dart';

class AIService {
  static const String _apiKey = 'AIzaSyBiHN523sYqw9c3WXyv0TYzPRaq26mEQ8I';
  late final GenerativeModel _model;

  AIService() {
    _model = GenerativeModel(
      model: 'gemini-2.5-flash',
      apiKey: _apiKey,
    );
  }

  Future<Map<String, dynamic>?> parseExpense(String input) async {
    try {
      final prompt = '''
You are an expense parsing assistant. Extract the following details from the user's input and return ONLY a valid JSON object.
Do not wrap it in markdown block quotes (no ```json). Just the raw JSON string.

Fields to extract:
- amount (number)
- description (string)
- category (string, choose from: Food, Transport, Shopping, Bills, Entertainment, Other)

User input: "$input"

Example output:
{
  "amount": 15.5,
  "description": "Coffee at Starbucks",
  "category": "Food"
}
''';
      
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      debugPrint('--- AI parseExpense Response ---');
      debugPrint(response.text);
      
      if (response.text != null) {
        final jsonMatch = RegExp(r'\{[\s\S]*\}').firstMatch(response.text!);
        if (jsonMatch != null) {
          debugPrint('Matched JSON: \${jsonMatch.group(0)}');
          return jsonDecode(jsonMatch.group(0)!);
        } else {
          debugPrint('No JSON matched in response');
        }
      }
      return null;
    } catch (e, stack) {
      debugPrint('Error parsing expense: $e');
      debugPrint(stack.toString());
      return null;
    }
  }

  Future<Map<String, dynamic>?> parseExpenseFromImage(Uint8List imageBytes) async {
    try {
      final prompt = '''
You are an expert expense parsing assistant. I have provided an image of a bill/receipt.
Extract the following details from the receipt and return ONLY a valid JSON object.
Do not wrap it in markdown block quotes (no ```json). Just the raw JSON string.

Fields to extract:
- amount (number, the total amount on the receipt)
- description (string, the name of the merchant or a short summary)
- category (string, choose from: Food, Transport, Shopping, Bills, Entertainment, Other)

Example output:
{
  "amount": 42.50,
  "description": "Walmart Supercenter",
  "category": "Shopping"
}
''';

      final content = [
        Content.multi([
          TextPart(prompt),
          DataPart('image/jpeg', imageBytes),
        ])
      ];
      final response = await _model.generateContent(content);

      debugPrint('--- AI parseExpenseFromImage Response ---');
      debugPrint(response.text);

      if (response.text != null) {
        final jsonMatch = RegExp(r'\{[\s\S]*\}').firstMatch(response.text!);
        if (jsonMatch != null) {
          debugPrint('Matched JSON: \${jsonMatch.group(0)}');
          return jsonDecode(jsonMatch.group(0)!);
        } else {
          debugPrint('No JSON matched in response');
        }
      }
      return null;
    } catch (e, stack) {
      debugPrint('Error parsing expense from image: $e');
      debugPrint(stack.toString());
      return null;
    }
  }

  Future<String> getForecastAndInsights(String transactionsData) async {
    try {
      final prompt = '''
You are an expert AI financial advisor and forecaster. Review the following recent transactions and provide:
1. A short analysis of the user's spending trends.
2. A forecast/prediction of where their spending might go if this trend continues.
3. One actionable budgeting advice.
Keep the overall response concise (max 4-5 sentences), friendly, and format it nicely.
Current Date: \${DateTime.now().toIso8601String()}

Transactions:
$transactionsData
''';
      final content = [Content.text(prompt)];
      final response = await _model.generateContent(content);
      return response.text ?? 'Unable to generate insights at this time.';
    } catch (e) {
      debugPrint('Error getting insights: $e');
      return 'Error connecting to AI advisor.';
    }
  }
}
