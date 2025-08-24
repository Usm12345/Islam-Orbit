import 'package:flutter/material.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:flutter_tts/flutter_tts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io' show File;
import 'package:flutter/foundation.dart' show kIsWeb;
import '../services/chat_service.dart';
import 'splash_screenandpages.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  _ChatScreenState createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final ChatService _chatService = ChatService();
  final TextEditingController _messageController = TextEditingController();
  final List<Map<String, String>> _messages = [];
  final ScrollController _scrollController = ScrollController();
  bool _isLoading = false;
  late stt.SpeechToText _speech;
  bool _isListening = false;
  FlutterTts flutterTts = FlutterTts();
  final ImagePicker _picker = ImagePicker();
  bool _isMuted = false;

  @override
  void initState() {
    super.initState();
    _speech = stt.SpeechToText();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  Future<void> _sendMessage({String? imagePath}) async {
    String message = _messageController.text;
    if (message.isEmpty && imagePath == null) return;
    setState(() {
      if (imagePath != null) {
        _messages.add({'role': 'user', 'content': '[Image]', 'image': imagePath});
      } else {
        _messages.add({'role': 'user', 'content': message});
      }
      _isLoading = true;
    });
    _messageController.clear();
    _scrollToBottom();
    try {
      String response;
      if (imagePath != null) {
        response = 'Image received. (Image analysis coming soon!)';
      } else {
        response = await _chatService.sendMessage(message);
      }
      setState(() {
        _messages.add({'role': 'assistant', 'content': response});
      });
      await flutterTts.speak(response);
    } catch (e) {
      setState(() {
        _messages.add({'role': 'assistant', 'content': 'Sorry, there was an error processing your request. Please try again.'});
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
      _scrollToBottom();
    }
  }

  void _startListening() async {
    bool available = await _speech.initialize();
    if (available) {
      setState(() => _isListening = true);
      _speech.listen(onResult: (val) {
        setState(() {
          _messageController.text = val.recognizedWords;
        });
      });
    }
  }

  void _stopListening() {
    _speech.stop();
    setState(() => _isListening = false);
  }

  Future<void> _pickImage() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      _sendMessage(imagePath: image.path);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[900],
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () {
            Navigator.of(context).pushReplacement(
              MaterialPageRoute(builder: (context) => MainScreen()),
            );
          },
        ),
        title: const Text(
          'Chatbot',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Stack(
          children: [
            // Islamic themed background
            Positioned.fill(
              child: Container(
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xFF0D47A1),
                      Color(0xFF1976D2),
                    ],
                  ),
                ),
                child: CustomPaint(
                  painter: _IslamicBackgroundPainter(),
                ),
              ),
            ),
            Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 24.0, bottom: 8.0),
                  child: Center(
                    child: Text(
                      'IslamOrbit',
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 32,
                        shadows: [
                          Shadow(
                            blurRadius: 8,
                            color: Colors.black26,
                            offset: Offset(2, 2),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(8.0),
                    itemCount: _messages.length + (_isLoading ? 1 : 0),
                    itemBuilder: (context, index) {
                      if (index == _messages.length) {
                        return const Align(
                          alignment: Alignment.centerLeft,
                          child: Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Text('Thinking...'),
                              ],
                            ),
                          ),
                        );
                      }
                      final message = _messages[index];
                      final isUser = message['role'] == 'user';
                      return Align(
                        alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: EdgeInsets.only(
                            left: isUser ? 50.0 : 8.0,
                            right: isUser ? 8.0 : 50.0,
                            top: 8.0,
                            bottom: 8.0,
                          ),
                          padding: const EdgeInsets.all(12.0),
                          decoration: BoxDecoration(
                            color: isUser ? Colors.green[700] : Colors.white,
                            borderRadius: BorderRadius.circular(15.0),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.1),
                                blurRadius: 5.0,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: message['image'] != null
                              ? (kIsWeb
                                  ? Icon(Icons.image, size: 60, color: Colors.blue[300])
                                  : Image.file(
                                      File(message['image']!),
                                      width: 120,
                                      height: 120,
                                      fit: BoxFit.cover,
                                    ))
                              : Text(
                                  message['content']!,
                                  style: TextStyle(
                                    color: isUser ? Colors.white : Colors.black87,
                                    fontSize: 16.0,
                                  ),
                                ),
                        ),
                      );
                    },
                  ),
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 5.0,
                        offset: const Offset(0, -2),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                  child: Row(
                    children: [
                      IconButton(
                        icon: Icon(Icons.image, color: Colors.blue[800]),
                        onPressed: _pickImage,
                      ),
                      Expanded(
                        child: TextField(
                          controller: _messageController,
                          decoration: InputDecoration(
                            hintText: 'Message...',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25.0),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: Colors.grey[100],
                            contentPadding: const EdgeInsets.symmetric(
                              horizontal: 20.0,
                              vertical: 10.0,
                            ),
                          ),
                          onSubmitted: (_) => _sendMessage(),
                        ),
                      ),
                      IconButton(
                        icon: Icon(_isListening ? Icons.mic : Icons.mic_none, color: Colors.blue[800]),
                        onPressed: _isListening ? _stopListening : _startListening,
                      ),
                      IconButton(
                        icon: Icon(_isMuted ? Icons.volume_off : Icons.volume_up, color: Colors.blue[800]),
                        onPressed: () async {
                          if (!_isMuted) {
                            await flutterTts.stop();
                            setState(() {
                              _isMuted = true;
                            });
                          } else {
                            if (_messages.isNotEmpty) {
                              final lastMsg = _messages.lastWhere((m) => m['role'] == 'assistant', orElse: () => {});
                              if (lastMsg['content'] != null) {
                                await flutterTts.speak(lastMsg['content']!);
                              }
                            }
                            setState(() {
                              _isMuted = false;
                            });
                          }
                        },
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: Colors.green[700],
                          shape: BoxShape.circle,
                        ),
                        child: IconButton(
                          icon: const Icon(Icons.send, color: Colors.white),
                          onPressed: _isLoading ? null : _sendMessage,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }
}

class _IslamicBackgroundPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    // Draw crescent moon
    paint.color = Colors.yellow[700]!;
    canvas.drawCircle(Offset(size.width * 0.2, size.height * 0.18), 40, paint);
    paint.color = Colors.blue[900]!;
    canvas.drawCircle(Offset(size.width * 0.23, size.height * 0.18), 40, paint);
    // Draw mosque dome
    paint.color = Colors.amber[700]!;
    canvas.drawOval(Rect.fromCenter(center: Offset(size.width * 0.5, size.height * 0.28), width: 120, height: 60), paint);
    // Draw mosque minaret
    paint.color = Colors.amber[800]!;
    canvas.drawRect(Rect.fromLTWH(size.width * 0.62, size.height * 0.18, 18, 70), paint);
    // Draw mosque base
    paint.color = Colors.amber[600]!;
    canvas.drawRect(Rect.fromLTWH(size.width * 0.41, size.height * 0.32, 100, 30), paint);
    // Draw stars
    paint.color = Colors.white;
    for (var offset in [
      Offset(size.width * 0.15, size.height * 0.1),
      Offset(size.width * 0.25, size.height * 0.13),
      Offset(size.width * 0.18, size.height * 0.22),
      Offset(size.width * 0.6, size.height * 0.09),
      Offset(size.width * 0.7, size.height * 0.15),
    ]) {
      canvas.drawCircle(offset, 3, paint);
    }
    // Draw cartoon character (simple emoji)
    TextPainter tp = TextPainter(
      text: const TextSpan(
        text: '🧑🏻‍🦲',
        style: TextStyle(fontSize: 60),
      ),
      textDirection: TextDirection.ltr,
    );
    tp.layout();
    tp.paint(canvas, Offset(size.width * 0.15, size.height * 0.38));
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}