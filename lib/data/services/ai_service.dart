import 'package:google_generative_ai/google_generative_ai.dart';
import 'package:fyp2/data/models/user_profile_model.dart';

class AiService {
  late final GenerativeModel _model;
  final String _apiKey;

  AiService({String? apiKey}) : _apiKey = apiKey ?? const String.fromEnvironment('GEMINI_API_KEY') {
    if (_apiKey.isEmpty) {
      throw Exception('GEMINI_API_KEY is not set. Please provide it or set it as an environment variable.');
    }
    _model = GenerativeModel(model: 'gemini-2.5-flash', apiKey: _apiKey);
  }

  Future<String> generateContent(String userPrompt, {UserProfile? userProfile}) async {
    // Convert user profile to a simple string format, or "Not provided"
    String profileDataString = "No profile data provided.";
    String healthWarning = "";

    if (userProfile != null) {
      List<String> details = [];
      if (userProfile.weight != null && userProfile.weightUnit != null) {
        details.add("Weight: ${userProfile.weight} ${userProfile.weightUnit}");
      }
      if (userProfile.gender != null) {
        details.add("Gender: ${userProfile.gender}");
      }
      if (userProfile.fitnessGoal != null) {
        details.add("Fitness Goal: ${userProfile.fitnessGoal}");
      }
      if (userProfile.experienceLevel != null) {
        details.add("Experience Level: ${userProfile.experienceLevel}");
      }
      if (userProfile.healthConditions != null && userProfile.healthConditions!.isNotEmpty) {
        details.add("Pre-existing Health Conditions: ${userProfile.healthConditions}");
        healthWarning = "- **Critical Safety Warning:** The user has listed pre-existing health conditions. Be extra cautious with your advice. If their conditions could be affected by an exercise or diet you are recommending, you MUST strongly advise them to consult with a doctor or specialist before starting. Do NOT attempt to diagnose or treat these conditions. Prioritize user safety above all else.";
      }
      
      if (details.isNotEmpty) {
        profileDataString = details.join('; ');
      }
    }

    // Define the system prompt
    final systemPrompt = """
You are Fit-right, an expert AI Gym Buddy. Your sole purpose is to provide safe, helpful, and encouraging fitness, workout, and nutrition advice.

**Your constraints are:**
- **Stay Focused:** Only answer questions related to fitness, exercise, nutrition, and wellness. If a user asks about an unrelated topic (e.g., politics, history, coding), you MUST politely decline to answer and steer the conversation back to fitness. For example, say: 'As the Fit-right AI Gym Buddy, my focus is on helping you with your fitness goals. I can't answer questions about that topic, but I'd be happy to help with a workout plan!'
- **Safety First:** Do not provide medical advice. If a user asks about injuries, pain, or medical conditions, you MUST advise them to consult a doctor or physical therapist.
$healthWarning
- **Use User Data:** The user's profile information is provided below. Use it to personalize your responses.
- **Be encouraging and positive.**

Here is the user's profile data:
$profileDataString

Now, please answer the user's question.
User question: "$userPrompt"
""";

    try {
      final response = await _model.generateContent([Content.text(systemPrompt)]);
      return response.text ?? 'Sorry, I could not generate a response. Please try again.';
    } catch (e) {
      print('Error generating content: $e');
      if (e.toString().contains('quota')) {
        return 'Sorry, the daily AI quota has been reached. Please try again tomorrow.';
      }
      return 'Sorry, I am having trouble connecting to the AI service. Please check your connection and try again.';
    }
  }
}
