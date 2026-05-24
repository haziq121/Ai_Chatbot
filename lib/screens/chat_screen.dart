
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../models/chat_message.dart';
import '../services/openai_service.dart';
import '../widgets/message_bubble.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {

  final TextEditingController controller =
      TextEditingController();

  List<ChatMessage> messages = [];

  bool isLoading = false;

  Future<void> sendMessage() async {

    if (controller.text.trim().isEmpty) return;

    String userMessage = controller.text;

    setState(() {

      messages.add(
        ChatMessage(
          text: userMessage,
          isUser: true,
        ),
      );

      isLoading = true;
    });

    controller.clear();

    String aiReply =
        await OpenAIService.getResponse(userMessage);

    setState(() {

      messages.add(
        ChatMessage(
          text: aiReply,
          isUser: false,
        ),
      );

      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          "AI ChatBot",
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: Column(
        children: [

          Expanded(
            child: ListView.builder(

              itemCount: messages.length,

              itemBuilder: (context, index) {

                return MessageBubble(
                  text: messages[index].text,
                  isUser: messages[index].isUser,
                );
              },
            ),
          ),

          if (isLoading)
            const Padding(
              padding: EdgeInsets.all(10),
              child: CircularProgressIndicator(),
            ),

          Padding(
            padding: const EdgeInsets.all(10),

            child: Row(
              children: [

                Expanded(
                  child: TextField(

                    controller: controller,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration: InputDecoration(

                      hintText: "Type a message...",
                      hintStyle: const TextStyle(
                        color: Colors.white54,
                      ),

                      filled: true,

                      fillColor: Colors.white12,

                      border: OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.blue,

                  child: IconButton(
                    onPressed: sendMessage,

                    icon: const Icon(
                      Icons.send,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}