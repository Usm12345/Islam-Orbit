import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:mime/mime.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class ChatService {
  final String baseUrl = 'http://localhost:8000'; // your PC's IP on local network
  
  Future<String> sendMessage(String message) async {
    try {
      final response = await http.get(
        Uri.parse('$baseUrl/v1/chat?prompt=${Uri.encodeComponent(message)}'),
      );
      
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          return data['message'];
        } else {
          throw Exception(data['message']);
        }
      } else {
        throw Exception('Failed to send message: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<String> sendImage(String imagePath, {String? prompt}) async {
    try {
      var uri = Uri.parse('$baseUrl/v1/chat/image');
      var request = http.MultipartRequest('POST', uri);
      if (prompt != null && prompt.isNotEmpty) {
        request.fields['prompt'] = prompt;
      }
      if (kIsWeb) {
        // Web: imagePath is a blob URL, not supported in this demo
        throw Exception('Image upload not supported on web in this demo.');
      } else {
        final mimeType = lookupMimeType(imagePath) ?? 'image/jpeg';
        request.files.add(await http.MultipartFile.fromPath(
          'file',
          imagePath,
          contentType: MediaType.parse(mimeType),
        ));
      }
      final streamedResponse = await request.send();
      final response = await http.Response.fromStream(streamedResponse);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['status'] == 'success') {
          return data['message'];
        } else {
          throw Exception(data['message']);
        }
      } else {
        throw Exception('Failed to send image: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}