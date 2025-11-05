import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:lingoacademy/src/common/index.dart';
import 'package:path/path.dart';

class OpenAITTSSTTServices {
  final log = CustomLogger(className: 'DashBoardScreen');
  static const String _openAiTextApiUrl = 'https://api.openai.com/v1';
  static const String _openAiTtsApiUrl =
      'https://api.openai.com/v1/audio/speech';
  static const String _openAiSttApiUrl =
      'https://api.openai.com/v1/audio/transcriptions';
  static final String _openAiApiKey =
      "sk-XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX";
  final headers = {
    'Authorization': 'Bearer $_openAiApiKey',
    'Content-Type': 'application/json',
  };

  /// ✅ OpenAI Text-to-Speech (gpt-4o-mini-tts)
  Future<Uint8List?> textToSpeechOpenAi(
      String text, String voice, String instructions) async {
    try {
      final url = Uri.parse(_openAiTtsApiUrl);

      final body = jsonEncode({
        'model': 'gpt-4o-mini-tts',
        'input': text,
        'voice': voice,
        // 'instructions': instructions,
      });

      final response = await http.post(url, headers: headers, body: body);
      if (response.statusCode == 200) {
        return response.bodyBytes;
      } else {
        log.e(
            'Text-to-Speech error =====>response: ${response.statusCode.toString()}===> reason: ${response.reasonPhrase.toString()}');
      }
    } catch (e) {
      log.e('Text-to-Speech error =====> $e');
    }
    return null;
  }

  /// ✅ OpenAI Speech-to-Text (Whisper)
  Future<String?> speechToTextOpenAi(String filePath) async {
    try {
      final url = Uri.parse(_openAiSttApiUrl);
      final file = File(filePath);
      final Map<String, String> headers = {
        'Authorization': 'Bearer $_openAiApiKey',
      };
      http.MultipartFile multipartFile = await http.MultipartFile.fromPath(
        'file',
        file.path,
        filename: basename(file.path),
      );

      final request = http.MultipartRequest('POST', url)
        ..headers.addAll(headers)
        ..files.add(multipartFile)
        ..fields['model'] = 'whisper-1'
        ..fields['language'] = 'en';

      final response = await request.send();
      log.w("Whisper STT Response Code ===> $response");
      if (response.statusCode == 200) {
        final responseBody = await response.stream.bytesToString();
        log.w("Whisper STT Response ===> $responseBody");
        final jsonData = jsonDecode(responseBody);
        final text = jsonData['text'];
        log.w("Whisper Transcription ===> $text");
        return text;
      } else {
        final error = await response.stream.bytesToString();
        log.e("Whisper API Error ===> $error");
        customSnackBar(message: 'Whisper Error: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      log.e("Whisper STT Error ===> $e");
      customSnackBar(message: 'Something went wrong with OpenAI STT.');
      return null;
    }
  }

  /// ✅ OpenAI Text (tts-1)
  Future<Map<String, dynamic>?> postRequestText({
    required List<Map<String, dynamic>> messages,
  }) async {
    var request = {
      'model': 'gpt-4o-2024-08-06',
      'messages': messages,
      'temperature': 1.0,
      'top_p': 0.9,
      // 'n': n,
      // 'stream': stream,
      // 'stop': stop,
      'max_tokens': 500,
      // 'presence_penalty': presence_penalty,
      // 'frequency_penalty': frequency_penalty,
      // 'logit_bias': logit_bias,
      // 'user': user,
    };

    try {
      var response = await http.post(
        Uri.parse('$_openAiTextApiUrl/chat/completions'),
        headers: headers,
        body: json.encode(request),
      );

      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);

      if (jsonResponse['error'] == null) {
        return jsonResponse;
      } else if (jsonResponse['error'] != null) {
        log.e("OpenAI API Error:${response.statusCode.toString()}");
        log.e("OpenAI API Error:${response.reasonPhrase.toString()}");
        throw HttpException(jsonResponse['error']['message']);
      }
    } catch (e) {
      log.e('open ai api error $e');
      rethrow;
    }
    return null;
  }

  /// ✅ OpenAI response in JSON (tts-1)
  Future<Map<String, dynamic>?> postRequestJSON({
    required List<Map<String, dynamic>> messages,
  }) async {
    var request = {
      'model': 'gpt-4o-2024-08-06',
      'messages': messages,
      'temperature': 1,
      "response_format": {"type": "json_object"},
      'top_p': 0.9,
      // 'n': n,
      // 'stream': stream,
      // 'stop': stop,
      'max_tokens': 500,
      // 'presence_penalty': presence_penalty,
      // 'frequency_penalty': frequency_penalty,
      // 'logit_bias': logit_bias,
      // 'user': user,
    };

    try {
      var response = await http.post(
        Uri.parse('$_openAiTextApiUrl/chat/completions'),
        headers: headers,
        body: json.encode(request),
      );
      final Map<String, dynamic> jsonResponse = jsonDecode(response.body);
      if (jsonResponse['error'] == null) {
        return jsonResponse;
      } else if (jsonResponse['error'] != null) {
        log.e("OpenAI API Error:${response.statusCode.toString()}");
        log.e("OpenAI API Error:${response.reasonPhrase.toString()}");
        throw HttpException(jsonResponse['error']['message']);
      }
    } catch (e) {
      log.e('open ai api error $e');
      rethrow;
    }
    return null;
  }
}
