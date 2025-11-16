import 'package:flutter/material.dart';
import 'package:geoguardians/Model/user_data.dart';
import 'dart:async';

import 'package:geoguardians/Screens/registration_screen.dart';

class WelcomeScreen extends StatefulWidget {
  @override
  _WelcomeScreenState createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _scaleAnimation = Tween<double>(
      begin: 0.8,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _pulseAnimation = Tween<double>(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    // Navigate to RegistrationScreen after 2 seconds
    Timer(Duration(seconds: 2), () {
      // Navigator.pushReplacementNamed(context, '/registration');
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => RegistrationScreen(userData: UserData()),
        ),
      );
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget _buildPulseDots() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _animatedDot(Colors.blue.shade700, 0),
        SizedBox(width: 6),
        _animatedDot(Colors.blue.shade400, 200),
        SizedBox(width: 6),
        _animatedDot(Colors.blue.shade200, 400),
      ],
    );
  }

  Widget _animatedDot(Color color, int delayMillis) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        double scale = 1.0;
        final time =
            (_controller.lastElapsedDuration?.inMilliseconds ?? 0) +
            delayMillis;
        final phase = (time % 1000) / 1000;
        scale = 0.8 + 0.4 * (phase < 0.5 ? phase * 2 : (1 - phase) * 2);
        return Transform.scale(
          scale: scale.clamp(0.8, 1.2),
          child: Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(color: color, shape: BoxShape.circle),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.blue.shade50, Colors.white],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ScaleTransition(
                scale: _scaleAnimation,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    color: Colors.blue.shade700,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        blurRadius: 8,
                        offset: Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(Icons.shield, color: Colors.white, size: 40),
                ),
              ),
              SizedBox(height: 16),
              Text(
                'Welcome',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w500,
                  color: Colors.grey.shade900,
                ),
              ),
              SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 40.0),
                child: Text(
                  'Your safety companion for secure travel experiences',
                  style: TextStyle(fontSize: 16, color: Colors.grey.shade600),
                  textAlign: TextAlign.center,
                ),
              ),
              SizedBox(height: 40),
              _buildPulseDots(),
            ],
          ),
        ),
      ),
    );
  }
}
