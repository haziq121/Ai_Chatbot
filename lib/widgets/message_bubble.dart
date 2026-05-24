import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class MessageBubble extends StatelessWidget {

  final String text;
  final bool isUser;

  const MessageBubble({
    super.key,
    required this.text,
    required this.isUser,
  });

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment:
          isUser ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        margin: const EdgeInsets.symmetric(
          vertical: 6,
          horizontal: 10,
        ),

        padding: const EdgeInsets.all(14),

        decoration: BoxDecoration(
          color: isUser
              ? AppColors.userBubble
              : AppColors.botBubble,

          borderRadius: BorderRadius.circular(16),
        ),

        child: Text(
          text,
          style: const TextStyle(
            color: AppColors.textColor,
            fontSize: 16,
          ),
        ),
      ),
    );
  }
}