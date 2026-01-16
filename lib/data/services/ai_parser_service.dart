import 'dart:convert';
import 'package:google_generative_ai/google_generative_ai.dart';

class AiParserService {
  late final GenerativeModel _model;
  final String _apiKey;

  AiParserService({String? apiKey}) : _apiKey = apiKey ?? const String.fromEnvironment('GEMINI_API_KEY') {
    if (_apiKey.isEmpty) {
      throw Exception('GEMINI_API_KEY is not set. Please provide it or set it as an environment variable.');
    }
    // Using a specific model for parsing tasks
    _model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);
  }

  Future<Map<String, dynamic>> parseData({
    required String userInput,
    required String jsonSchema,
  }) async {
    final prompt = """
You are a data extraction specialist. Your task is to analyze the user's text and extract information according to the provided JSON schema.

Only return a valid JSON object that conforms to the schema.

If the user's text does not contain the required information or is ambiguous, return a JSON object with an 'error' key describing the issue.

JSON Schema:
$jsonSchema

User Input:
"$userInput"

Extracted JSON:
""";

    try {
      final response = await _model.generateContent([Content.text(prompt)]);
      final textResponse = response.text;

      // Print the raw response for debugging
      print('AI Parser Raw Response: "$textResponse"');

      if (textResponse != null) {
        // The model might return the JSON in a code block, so we clean it up.
        final cleanedJson = textResponse.replaceAll("```json", "").replaceAll("```", "").trim();
        return json.decode(cleanedJson) as Map<String, dynamic>;
      }
      
      return {'error': 'Failed to get a response from the AI parser.'};
    } catch (e) {
      print('Error parsing data: $e');
      return {'error': 'An unexpected error occurred during data parsing.'};
    }

  }
}
