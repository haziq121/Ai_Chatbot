
import 'dart:convert';
import 'package:http/http.dart' as http;

class OpenAIService {

  static const String apiKey = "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";

  static Future<String> getResponse(String message) async {

    try {

      final response = await http.post(
        Uri.parse("https://api.openai.com/v1/chat/completions"),

        headers: {
          "Content-Type": "application/json",
          "Authorization": "Bearer $apiKey",
        },

        body: jsonEncode({
          "model": "gpt-4o-mini",
          "messages": [
            {"role": "user", "content": message}
          ]
        }),
      );

      final data = jsonDecode(response.body);

      print(data); // debug

      if (response.statusCode == 200) {
        return data["choices"][0]["message"]["content"];
      } else {
        return data["error"]["message"] ?? "API Error";
      }

    } catch (e) {
      return "Exception: $e";
    }
  }
}