import 'package:flutter/material.dart';
import 'package:geoguardians/Manager/safety_event_manager.dart';
import 'package:geoguardians/Model/safety_events.dart';
import 'dart:async';
import 'package:geoguardians/Model/user_data.dart';
import 'package:geoguardians/Screens/didlinked_screen.dart';
import 'package:provider/provider.dart';

class QRScanScreen extends StatefulWidget {
  final UserData userData;
  const QRScanScreen({super.key, required this.userData});

  @override
  _QRScanScreenState createState() => _QRScanScreenState();
}

class _QRScanScreenState extends State<QRScanScreen>
    with SingleTickerProviderStateMixin {
  bool isScanning = true;
  late AnimationController _animationController;
  late Animation<double> _lineAnimation;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 2),
    )..repeat();

    _lineAnimation = Tween<double>(begin: -100, end: 200).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.linear),
    );

    // Simulate scanning timer
    Timer(Duration(seconds: 2), () {
      setState(() {
        isScanning = false;
      });
      Timer(Duration(milliseconds: 500), () {
        // Navigator.pushReplacementNamed(context, '/did-linked');
        // Or
        final safetyEventManager = Provider.of<SafetyEventManager>(
          context,
          listen: false,
        );

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => DIDLinkedScreen(
              userData: widget.userData,
              addSafetyEvent: (SafetyEvent event) =>
                  safetyEventManager.addEvent(event, type: '', message: ''),
            ),
          ),
        );
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  Widget _buildLoadingDots() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(3, (index) {
        return ScaleTransition(
          scale:
              TweenSequence([
                TweenSequenceItem(
                  tween: Tween(begin: 1.0, end: 1.5),
                  weight: 50,
                ),
                TweenSequenceItem(
                  tween: Tween(begin: 1.5, end: 1.0),
                  weight: 50,
                ),
              ]).animate(
                CurvedAnimation(
                  parent: _animationController,
                  curve: Interval(
                    0.2 * index,
                    0.6 + 0.2 * index,
                    curve: Curves.easeInOut,
                  ),
                ),
              ),
          child: Container(
            width: 8,
            height: 8,
            margin: EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: Colors.blue.shade500,
              shape: BoxShape.circle,
            ),
          ),
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          // Header
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.black.withOpacity(0.5),
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 24),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Scan QR Code',
                    style: TextStyle(color: Colors.white, fontSize: 20),
                  ),
                ],
              ),
            ),
          ),
          // Camera View Placeholder (grid pattern)
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.grey.shade900, Colors.grey.shade800],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              child: Opacity(
                opacity: 0.2,
                child: GridView.builder(
                  physics: NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 8,
                    crossAxisSpacing: 1,
                    mainAxisSpacing: 1,
                  ),
                  itemCount: 96,
                  itemBuilder: (_, __) => Container(
                    decoration: BoxDecoration(
                      border: Border.all(
                        color: Colors.grey.shade600,
                        width: 0.3,
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
          // QR Scanner Frame and animation
          Center(
            child: Stack(
              children: [
                Container(
                  width: 256,
                  height: 256,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Stack(
                    children: [
                      // Corner indicators
                      Positioned(
                        top: 0,
                        left: 0,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            border: Border(
                              left: BorderSide(color: Colors.blue, width: 4),
                              top: BorderSide(color: Colors.blue, width: 4),
                            ),
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        top: 0,
                        right: 0,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            border: Border(
                              right: BorderSide(color: Colors.blue, width: 4),
                              top: BorderSide(color: Colors.blue, width: 4),
                            ),
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        left: 0,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            border: Border(
                              left: BorderSide(color: Colors.blue, width: 4),
                              bottom: BorderSide(color: Colors.blue, width: 4),
                            ),
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: BoxDecoration(
                            border: Border(
                              right: BorderSide(color: Colors.blue, width: 4),
                              bottom: BorderSide(color: Colors.blue, width: 4),
                            ),
                            borderRadius: BorderRadius.only(
                              bottomRight: Radius.circular(12),
                            ),
                          ),
                        ),
                      ),
                      // QR Code Placeholder
                      Positioned.fill(
                        child: Container(
                          margin: EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.3),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Center(
                            child: Icon(
                              Icons.qr_code,
                              size: 64,
                              color: Colors.grey.shade800,
                            ),
                          ),
                        ),
                      ),
                      // Scanning animation line
                      if (isScanning)
                        AnimatedBuilder(
                          animation: _lineAnimation,
                          builder: (_, child) {
                            return Positioned(
                              top: _lineAnimation.value,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.transparent,
                                      Colors.blue.withOpacity(0.7),
                                      Colors.transparent,
                                    ],
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Instructions and loading dots
          Positioned(
            bottom: 48,
            left: 0,
            right: 0,
            child: Column(
              children: [
                Text(
                  isScanning ? 'Scanning...' : 'QR Code Detected!',
                  style: TextStyle(color: Colors.white, fontSize: 20),
                ),
                SizedBox(height: 4),
                Text(
                  isScanning
                      ? 'Position the QR code within the frame'
                      : 'Processing your digital ID...',
                  style: TextStyle(color: Colors.grey.shade300, fontSize: 14),
                ),
                SizedBox(height: 16),
                if (isScanning) _buildLoadingDots(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
