import 'package:flutter/material.dart';

class ChatbotScreen extends StatefulWidget {
  final dynamic userData; // Replace with your UserData model

  const ChatbotScreen({Key? key, this.userData}) : super(key: key);

  @override
  _ChatbotScreenState createState() => _ChatbotScreenState();
}

class Message {
  final int id;
  final String text;
  final String sender; // 'bot' or 'user'
  final DateTime timestamp;

  Message({required this.id, required this.text, required this.sender, required this.timestamp});
}

class _ChatbotScreenState extends State<ChatbotScreen> {
  final ScrollController _scrollController = ScrollController();
  final TextEditingController _textController = TextEditingController();

  List<Message> messages = [];
  List<String> botResponses = [
    "Nearest Police Station: 2.5 km away - Central Police Station, Main Street",
    "Emergency Helpline: 112 (General Emergency) | Tourist Helpline: 1363",
    "Nearest Hospital: City General Hospital - 1.8 km away",
    "Tourist Information Center: Located at Airport Terminal, open 24/7",
    "Weather Today: Sunny, 28°C - Good for outdoor activities",
    "Currency Exchange: Available at banks and authorized dealers. Current rate: 1 USD = 83 INR",
    "Popular Attractions: Red Fort (3 km), India Gate (4 km), Lotus Temple (6 km)",
    "Local Transport: Metro, buses, and authorized taxis available. Download the Metro app for routes.",
    "Safety Tip: Always keep a copy of your passport and important documents in a separate location.",
    "Restaurant Recommendations: Karim's (Mughlai), Paranthe Wali Gali (Street food), Bukhara (Fine dining)"
  ];

  @override
  void initState() {
    super.initState();
    _initBotMessages();
  }

  void _initBotMessages() {
    setState(() {
      messages = [
        Message(
          id: 1,
          text:
              "Hello ${widget.userData?.name ?? 'there'}! I'm your tourist assistance chatbot. How can I help you today?",
          sender: 'bot',
          timestamp: DateTime.now(),
        ),
        Message(
          id: 2,
          text: "I can help you with directions, emergency contacts, local information, and safety tips.",
          sender: 'bot',
          timestamp: DateTime.now(),
        ),
      ];
    });
  }

  void _sendMessage() {
    var inputText = _textController.text.trim();
    if (inputText.isEmpty) return;

    final userMessage = Message(
      id: messages.length + 1,
      text: inputText,
      sender: 'user',
      timestamp: DateTime.now(),
    );

    setState(() {
      messages.add(userMessage);
      _textController.clear();
    });

    // Scroll to bottom after frame
    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());

    // Simulate bot response
    Future.delayed(Duration(seconds: 1), () {
      final randomResponse = (botResponses..shuffle()).first;
      final botMessage = Message(
        id: messages.length + 1,
        text: randomResponse,
        sender: 'bot',
        timestamp: DateTime.now(),
      );
      setState(() {
        messages.add(botMessage);
      });
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    });
  }

  void _quickMessage(String text) {
    setState(() {
      messages.add(Message(
          id: messages.length + 1,
          text: text,
          sender: 'user',
          timestamp: DateTime.now()));
    });

    WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());

    Future.delayed(Duration(seconds: 1), () {
      final Map<String, String> quickReplies = {
        "Where is the nearest police station?":
            "Nearest Police Station: 2.5 km away - Central Police Station, Main Street",
        "Emergency contacts?": "Emergency Helpline: 112 | Tourist Helpline: 1363",
      };
      final reply = quickReplies[text] ?? "Sorry, I can't help with that yet.";
      setState(() {
        messages.add(Message(
            id: messages.length + 1,
            text: reply,
            sender: 'bot',
            timestamp: DateTime.now()));
      });
      WidgetsBinding.instance.addPostFrameCallback((_) => _scrollToBottom());
    });
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(_scrollController.position.maxScrollExtent,
          duration: Duration(milliseconds: 300), curve: Curves.easeOut);
    }
  }

  Widget _buildMessageBubble(Message message) {
    final isUser = message.sender == 'user';
    final bgColor = isUser ? Colors.blue[500] : Colors.grey[200];
    final textColor = isUser ? Colors.white : Colors.black87;
    final alignment = isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start;
    final icon = isUser ? Icons.person : Icons.smart_toy;

    return Row(
      mainAxisAlignment:
          isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: [
        if (!isUser)
          CircleAvatar(
            backgroundColor: Colors.grey.shade400,
            child: Icon(icon, color: Colors.white, size: 16),
            radius: 16,
          ),
        SizedBox(width: 8),
        Flexible(
          child: Column(
            crossAxisAlignment: alignment,
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 10, horizontal: 14),
                decoration: BoxDecoration(
                  color: bgColor,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Text(message.text, style: TextStyle(color: textColor)),
              ),
              SizedBox(height: 4),
              Text(
                "${message.timestamp.hour.toString().padLeft(2, '0')}:${message.timestamp.minute.toString().padLeft(2, '0')}",
                style: TextStyle(
                    fontSize: 10,
                    color: isUser ? Colors.blue[100] : Colors.grey[500]),
              ),
            ],
          ),
        ),
        SizedBox(width: 8),
        if (isUser)
          CircleAvatar(
            backgroundColor: Colors.blue,
            child: Icon(icon, color: Colors.white, size: 16),
            radius: 16,
          ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            CircleAvatar(
              backgroundColor: Colors.blue[100],
              child: Icon(Icons.smart_toy, color: Colors.blue[600], size: 20),
              radius: 20,
            ),
            SizedBox(width: 12),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tourist Assistant',
                  style: TextStyle(fontSize: 18),
                ),
                Text(
                  'Online',
                  style: TextStyle(fontSize: 12, color: Colors.green),
                ),
              ],
            )
          ],
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.separated(
              controller: _scrollController,
              padding: EdgeInsets.all(12),
              itemCount: messages.length,
              separatorBuilder: (_, __) => SizedBox(height: 8),
              itemBuilder: (context, index) {
                return _buildMessageBubble(messages[index]);
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _textController,
                        decoration: InputDecoration(
                          hintText: 'Type your message...',
                          contentPadding:
                              EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(24)),
                        ),
                        onSubmitted: (_) => _sendMessage(),
                      ),
                    ),
                    SizedBox(width: 8),
                    ElevatedButton(
                      onPressed: _textController.text.trim().isEmpty
                          ? null
                          : _sendMessage,
                      style: ElevatedButton.styleFrom(
                        shape: CircleBorder(),
                        padding: EdgeInsets.all(14),
                        backgroundColor:
                            _textController.text.trim().isEmpty ? Colors.grey : Colors.blue,
                      ),
                      child: Icon(Icons.send, color: Colors.white),
                    )
                  ],
                ),
                SizedBox(height: 12),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    OutlinedButton(
                      onPressed: () =>
                          _quickMessage("Where is the nearest police station?"),
                      child: Text("Police Station"),
                    ),
                    OutlinedButton(
                      onPressed: () => _quickMessage("Emergency contacts?"),
                      child: Text("Emergency"),
                    ),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
