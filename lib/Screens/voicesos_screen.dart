import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geoguardians/Manager/safety_event_manager.dart';
import 'package:geoguardians/Model/safety_events.dart';
import 'package:provider/provider.dart';

class VoiceSOSScreen extends StatefulWidget {
  final dynamic userData; // Replace with your UserData model
  final void Function() onBack;
  final void Function(SafetyEvent event) addSafetyEvent;
  final void Function(String screen) onNavigate;

  const VoiceSOSScreen({
    Key? key,
    required this.userData,
    required this.onBack,
    required this.addSafetyEvent,
    required this.onNavigate,
  }) : super(key: key);

  @override
  _VoiceSOSScreenState createState() => _VoiceSOSScreenState();
}

class _VoiceSOSScreenState extends State<VoiceSOSScreen>
    with SingleTickerProviderStateMixin {
  bool isListening = false;
  String voiceCommand = '';
  bool sosTriggered = false;
  int countdown = 0;
  bool showSuccess = false;

  Timer? _timer;

  final List<Map<String, String>> voiceCommands = [
    {'command': 'Help', 'description': 'Triggers emergency SOS'},
    {'command': 'Emergency', 'description': 'Sends immediate alert'},
    {'command': 'Police', 'description': 'Contacts local police'},
    {'command': 'Medical', 'description': 'Calls medical emergency'},
    {'command': 'Safe', 'description': 'Marks current location as safe'},
  ];

  late AnimationController _pulseController;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 1),
    );
    _pulseController.repeat(reverse: true);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pulseController.dispose();
    super.dispose();
  }

  void startListening() {
    if (isListening) return;
    setState(() {
      isListening = true;
      voiceCommand = '';
    });

    // Simulate voice recognition delay
    Future.delayed(Duration(seconds: 3), () {
      final List<String> simulatedCommands = [
        'Help',
        'Emergency',
        'Police',
        'Medical',
        'Safe',
      ];
      simulatedCommands.shuffle();
      final detected = simulatedCommands.first;

      setState(() {
        voiceCommand = detected;
        isListening = false;
      });

      if (detected == 'Help' || detected == 'Emergency') {
        setState(() {
          sosTriggered = true;
          countdown = 5;
        });
        _startCountdown();
      } else {
        _handleVoiceCommand(detected);
      }
    });
  }

  void stopListening() {
    if (!isListening) return;
    setState(() {
      isListening = false;
      voiceCommand = '';
    });
  }

  void _startCountdown() {
    _timer?.cancel();
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      if (countdown > 0) {
        setState(() {
          countdown--;
        });
      } else {
        timer.cancel();
        _triggerSOS();
      }
    });
  }

  void cancelSOS() {
    _timer?.cancel();
    setState(() {
      sosTriggered = false;
      countdown = 0;
    });
  }

  void _triggerSOS() {
    final safetyEventManager = Provider.of<SafetyEventManager>(
      context,
      listen: false,
    );

    safetyEventManager.addEvent(
      SafetyEvent(
        type: 'sos-sent',
        message: 'Voice-activated SOS triggered',
        id: '',
        timestamp: DateTime.now(),
        hash: '',
      ),
      type: '',
      message: '',
    );
    setState(() {
      sosTriggered = false;
      countdown = 0;
      showSuccess = true;
    });
    Future.delayed(Duration(seconds: 3), () {
      setState(() {
        showSuccess = false;
      });
      widget.onNavigate('dashboard');
    });
  }

  void _handleVoiceCommand(String command) {
    final safetyEventManager = Provider.of<SafetyEventManager>(
      context,
      listen: false,
    );
    switch (command) {
      case 'Police':
        _showSnack('Connecting to local police...');
        break;
      case 'Medical':
        _showSnack('Contacting medical emergency...');
        break;
      case 'Safe':
        safetyEventManager.addEvent(
          SafetyEvent(
            type: 'safe-zone-entered',
            message: 'Marked location as safe via voice command',
            id: '',
            timestamp: DateTime.now(),
            hash: '',
          ), type: '', message: '',
        );
        _showSnack('Location marked as safe');
        break;
      default:
        // No action
        break;
    }
  }

  void _showSnack(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    if (showSuccess) {
      return Scaffold(
        backgroundColor: Colors.grey[50],
        body: Center(
          child: Card(
            margin: EdgeInsets.symmetric(horizontal: 32),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 48, horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircleAvatar(
                    radius: 32,
                    backgroundColor: Colors.green[100],
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.green[600],
                      size: 40,
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    '🚨 VoiceSOS Triggered!',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Emergency alert sent to all contacts and authorities.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    if (sosTriggered && countdown > 0) {
      return Scaffold(
        backgroundColor: Colors.red[50],
        body: Center(
          child: Card(
            margin: EdgeInsets.symmetric(horizontal: 32),
            shape: RoundedRectangleBorder(
              side: BorderSide(color: Colors.red[200]!, width: 2),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 48, horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ScaleTransition(
                    scale: Tween(begin: 1.0, end: 1.1)
                        .chain(CurveTween(curve: Curves.easeInOut))
                        .animate(_pulseController),
                    child: CircleAvatar(
                      radius: 40,
                      backgroundColor: Colors.red[100],
                      child: Icon(
                        Icons.warning,
                        color: Colors.red[600],
                        size: 60,
                      ),
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Emergency Activating',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 22,
                      color: Colors.red[800],
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    '$countdown',
                    style: TextStyle(
                      fontSize: 48,
                      fontWeight: FontWeight.bold,
                      color: Colors.red[600],
                    ),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'SOS will be sent in $countdown seconds.\nCancel if this was a false alarm.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.red[700], fontSize: 14),
                  ),
                  SizedBox(height: 24),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      foregroundColor: Colors.red[600],
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.red),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      minimumSize: Size(double.infinity, 48),
                    ),
                    onPressed: cancelSOS,
                    child: Text('Cancel SOS'),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Voice SOS', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 1,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          if (isListening)
            Container(
              margin: EdgeInsets.only(right: 12),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red[100],
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  Icon(Icons.mic, color: Colors.red[700], size: 16),
                  SizedBox(width: 4),
                  Text('Listening', style: TextStyle(color: Colors.red[700])),
                ],
              ),
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 40),
                child: Column(
                  children: [
                    GestureDetector(
                      onLongPressStart: (_) => startListening(),
                      onLongPressEnd: (_) => stopListening(),
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: 200),
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          color: isListening
                              ? Colors.red[600]
                              : Colors.blue[600],
                          shape: BoxShape.circle,
                        ),
                        child: Center(
                          child: Icon(
                            isListening ? Icons.mic : Icons.mic_off,
                            color: Colors.white,
                            size: 64,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 24),
                    if (isListening)
                      Text(
                        '🎤 Listening...',
                        style: TextStyle(
                          fontSize: 20,
                          color: Colors.red[700],
                          fontWeight: FontWeight.bold,
                        ),
                      )
                    else if (voiceCommand.isNotEmpty)
                      Column(
                        children: [
                          Text(
                            'Command Detected:',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          SizedBox(height: 8),
                          Chip(
                            label: Text(
                              '"$voiceCommand"',
                              style: TextStyle(fontSize: 16),
                            ),
                          ),
                        ],
                      )
                    else
                      Text(
                        'Press and hold the button and speak your command.',
                        style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                      ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Known Voice Commands',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 12),
                    ...voiceCommands.map((cmd) {
                      final isCritical =
                          cmd['command'] == 'Help' ||
                          cmd['command'] == 'Emergency';
                      return ListTile(
                        leading: Chip(
                          label: Text(cmd['command']!),
                          backgroundColor: isCritical
                              ? Colors.red[100]
                              : Colors.green[100],
                          labelStyle: TextStyle(
                            color: isCritical
                                ? Colors.red[700]
                                : Colors.green[700],
                          ),
                        ),
                        title: Text(cmd['description']!),
                        trailing: Icon(
                          isCritical ? Icons.warning_amber : Icons.check_circle,
                          color: isCritical ? Colors.red : Colors.green,
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Emergency Voice Activation',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.red[50],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'High Priority Commands',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.red[800],
                            ),
                          ),
                          SizedBox(height: 8),
                          Text('• Say "Help" or "Emergency" to trigger SOS'),
                          Text('• 5-second countdown before alert is sent'),
                          Text('• All emergency contacts are notified'),
                          Text('• Local authorities receive immediate alert'),
                        ],
                      ),
                    ),
                    SizedBox(height: 12),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue[50],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'How It Works',
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.blue[800],
                            ),
                          ),
                          SizedBox(height: 8),
                          Text('• Works even in noisy environments'),
                          Text('• No internet required for basic commands'),
                          Text('• Voice data is processed locally'),
                          Text('• Backup SMS sent if voice fails'),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Text(
                      'Test Voice Commands',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 12),
                    Wrap(
                      spacing: 12,
                      children:
                          [
                            'Help',
                            'Emergency',
                            'Police',
                            'Medical',
                            'Safe',
                          ].map((cmd) {
                            return ElevatedButton(
                              onPressed: () {
                                setState(() {
                                  voiceCommand = cmd;
                                  if (cmd == 'Help' || cmd == 'Emergency') {
                                    sosTriggered = true;
                                    countdown = 5;
                                    _startCountdown();
                                  } else {
                                    _handleVoiceCommand(cmd);
                                  }
                                });
                              },
                              child: Text('Test "$cmd"'),
                            );
                          }).toList(),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  //   void _startCountdown() {
  //     _timer?.cancel();
  //     _timer = Timer.periodic(Duration(seconds: 1), (timer) {
  //       if (countdown > 0) {
  //         setState(() => countdown--);
  //       } else {
  //         timer.cancel();
  //         _triggerSOS();
  //       }
  //     });
  //   }

  //   void _triggerSOS() {
  //     widget.addSafetyEvent(
  //       SafetyEvent(type: 'sos-sent', message: 'Voice-activated SOS command'),
  //     );
  //     setState(() {
  //       sosTriggered = false;
  //       countdown = 0;
  //       showSuccess = true;
  //     });
  //     Future.delayed(Duration(seconds: 3), () {
  //       setState(() {
  //         showSuccess = false;
  //       });
  //       widget.onNavigate('dashboard');
  //     });
  //   }

  //   void _handleVoiceCommand(String command) {
  //     switch (command) {
  //       case 'Police':
  //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Connecting to local police...')));
  //         break;
  //       case 'Medical':
  //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Contacting medical emergency...')));
  //         break;
  //       case 'Safe':
  //         widget.addSafetyEvent(
  //           SafetyEvent(type: 'safe-zone-entered', message: 'Marked location as safe via voice'),
  //         );
  //         ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Location marked as safe')));
  //         break;
  //       default:
  //         break;
  //     }
  //   }
  // }
}
