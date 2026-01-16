import 'package:firebase_auth/firebase_auth.dart';
import 'package:fyp2/data/models/user_profile_model.dart';
import 'package:fyp2/data/services/user_profile_service.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fyp2/data/services/ai_service.dart';
import 'package:fyp2/features/profile/edit_profile_screen.dart'; // Import the new screen

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _controller = TextEditingController();
  final List<Map<String, String>> _messages = [];
  bool _isLoading = false;

  void _sendMessage() async {
    final text = _controller.text;
    if (text.isEmpty) return;

    setState(() {
      _messages.add({'role': 'user', 'text': text});
      _isLoading = true;
    });

    _controller.clear();

    await _getAiResponse(text);

    setState(() {
      _isLoading = false;
    });
  }

  Future<void> _getAiResponse(String text) async {
    // This check is to prevent errors if the widget is disposed while waiting for a response.
    if (!mounted) return;

    final aiService = Provider.of<AiService>(context, listen: false);
    final userProfileService = Provider.of<UserProfileService>(context, listen: false);
    final currentUser = FirebaseAuth.instance.currentUser;
    
    UserProfile? userProfile;
    if (currentUser != null) {
      userProfile = await userProfileService.getUserProfile(currentUser.uid);
    }

    final response = await aiService.generateContent(text, userProfile: userProfile);
    
    if (mounted) {
      setState(() {
        _messages.add({'role': 'model', 'text': response});
      });
    }
  }

  void _navigateToEditProfile() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (context) => const EditProfileScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('FitBot AI Assistant'),
        actions: [
          IconButton(
            icon: const Icon(Icons.fitness_center),
            onPressed: _navigateToEditProfile, // Updated functionality
            tooltip: 'Update Your Profile',
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final message = _messages[index];
                final isUser = message['role'] == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 4.0),
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                    decoration: BoxDecoration(
                      color: isUser ? Colors.deepPurple[100] : Colors.grey[200],
                      borderRadius: BorderRadius.circular(12.0),
                    ),
                    child: Text(message['text']!),
                  ),
                );
              },
            ),
          ),
          if (_isLoading)
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: CircularProgressIndicator(),
            ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _controller,
                    decoration: const InputDecoration(
                      hintText: 'Ask me anything about fitness...',
                      border: OutlineInputBorder(),
                    ),
                    onSubmitted: (_) => _sendMessage(),
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.send),
                  onPressed: _sendMessage,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
