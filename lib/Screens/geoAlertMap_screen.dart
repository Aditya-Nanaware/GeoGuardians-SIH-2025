import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:geoguardians/Model/user_data.dart';

class GeoAlertMapScreen extends StatefulWidget {
  final UserData userData;
  final void Function(String screen) onNavigate; // Use screen name strings for navigation

  const GeoAlertMapScreen({super.key, required this.userData, required this.onNavigate});

  @override
  _GeoAlertMapScreenState createState() => _GeoAlertMapScreenState();
}

class _GeoAlertMapScreenState extends State<GeoAlertMapScreen> with SingleTickerProviderStateMixin {
  String ribbonMessage = '✅ You are in a Safe Zone.';
  Color ribbonBackgroundColor = Colors.green.shade100;
  Color ribbonTextColor = Colors.green.shade800;
  bool showHighRiskAlert = false;
  bool showSOSButton = false;
  bool showSOSAlert = false;

  @override
  void initState() {
    super.initState();
    Future.delayed(Duration(seconds: 10), () {
      setState(() {
        ribbonMessage = '⚠ High Risk Area Alert! You have entered a restricted zone.';
        ribbonBackgroundColor = Colors.red.shade100;
        ribbonTextColor = Colors.red.shade800;
        showHighRiskAlert = true;
      });
    });
  }

  void handleHighRiskAlertOK() {
    setState(() {
      showHighRiskAlert = false;
      showSOSButton = true;
    });
  }

  void handleSOSClick() {
    setState(() {
      showSOSAlert = true;
    });
  }

  void handleBackClick() {
    widget.onNavigate('dashboard');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background map image with dark overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage(
                    'https://images.unsplash.com/photo-1722082839841-45473f5a15cf?crop=entropy&cs=tinysrgb&fit=max&fm=jpg&q=80&w=1080',
                  ),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(color: Colors.black.withOpacity(0.2)),
            ),
          ),
          // Safe Zone Highlights
          Positioned(
            top: 120,
            left: 32,
            child: _safeZoneBox('Safe Zone', 80, 60),
          ),
          Positioned(
            bottom: 160,
            right: 48,
            child: _safeZoneBox('Safe Zone', 96, 80),
          ),
          Positioned(
            top: 240,
            left: 64,
            child: _safeZoneBox('Safe Zone', 72, 56),
          ),
          // Restricted Zones
          Positioned(
            top: 192,
            right: 64,
            child: _restrictedZoneBox('Restricted', 88, 72),
          ),
          Positioned(
            bottom: 240,
            left: 40,
            child: _restrictedZoneBox('Restricted', 80, 64),
          ),
          // Route Path and Points (simplified as placeholder circles)
          // You can implement a custom painter for real route later
          Positioned.fill(
            child: CustomPaint(
              painter: _RoutePainter(),
            ),
          ),
          // Current Location Marker & Label
          Positioned(
            top: 192,
            left: 280,
            child: Column(
              children: [
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.blue.shade600,
                    borderRadius: BorderRadius.circular(12),
                    boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 6, offset: Offset(0, 2))],
                  ),
                  child: Text('You are here', style: TextStyle(color: Colors.white)),
                ),
                CustomPaint(
                  painter: _TrianglePainter(color: Colors.blue.shade600),
                  child: SizedBox(width: 16, height: 8),
                )
              ],
            ),
          ),
          // Top header
          Positioned(
            top: MediaQuery.of(context).padding.top,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.white,
              padding: EdgeInsets.all(12),
              child: Row(
                children: [
                  IconButton(
                    icon: Icon(Icons.arrow_back),
                    onPressed: handleBackClick,
                  ),
                  SizedBox(width: 8),
                  Text('Geo Alert Map', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
          ),
          // Ribbon message
          Positioned(
            top: 72,
            left: 20,
            right: 20,
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: ribbonBackgroundColor,
                borderRadius: BorderRadius.circular(8),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 4)],
              ),
              child: Text(
                ribbonMessage,
                textAlign: TextAlign.center,
                style: TextStyle(color: ribbonTextColor, fontWeight: FontWeight.bold),
              ),
            ),
          ),
          // SOS Button if visible
          if (showSOSButton)
            Positioned(
              bottom: MediaQuery.of(context).padding.bottom + 40,
              left: (MediaQuery.of(context).size.width / 2) - 32,
              child: Column(
                children: [
                  FloatingActionButton(
                    backgroundColor: Colors.red.shade600,
                    onPressed: handleSOSClick,
                    child: Icon(Icons.phone),
                  ),
                  SizedBox(height: 8),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: Colors.black54,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text('Emergency SOS',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
            ),
          // Alerts
          if (showHighRiskAlert)
            _buildAlertDialog(
              title: 'High Risk Area Alert!',
              icon: Icons.warning_amber_outlined,
              message:
                  'Restricted Zone Entered\n\nYou have entered a high-risk area. Please exercise extreme caution.',
              onConfirm: handleHighRiskAlertOK,
              confirmText: 'OK',
              confirmColor: Colors.red,
            ),
          if (showSOSAlert)
            _buildAlertDialog(
              title: 'SOS Alert Sent',
              icon: Icons.sos_outlined,
              message:
                  'Your emergency alert has been sent to local authorities and emergency contacts.\n\nHelp is on the way. Stay in a safe location if possible.',
              onConfirm: () => setState(() => showSOSAlert = false),
              confirmText: 'Understood',
              confirmColor: Colors.red,
            ),
        ],
      ),
    );
  }

  Widget _safeZoneBox(String label, double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.green.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.green.shade700, width: 2),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -24,
            left: width / 2 - 40,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.green.shade700,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _restrictedZoneBox(String label, double width, double height) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.red.shade700, width: 2),
      ),
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            top: -24,
            left: width / 2 - 50,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: Colors.red.shade700,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(label, style: TextStyle(color: Colors.white, fontSize: 12)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAlertDialog(
      {required String title,
      required IconData icon,
      required String message,
      required VoidCallback onConfirm,
      required String confirmText,
      required Color confirmColor}) {
    return AlertDialog(
      title: Row(
        children: [
          Icon(icon, color: confirmColor),
          SizedBox(width: 8),
          Expanded(child: Text(title, style: TextStyle(color: confirmColor))),
        ],
      ),
      content: Text(message),
      actions: [
        TextButton(
          onPressed: onConfirm,
          child: Text(confirmText, style: TextStyle(color: confirmColor)),
        )
      ],
    );
  }
}

class _RoutePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paintRoute = Paint()
      ..color = Colors.blue.shade400
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    final dashPaint = Paint()
      ..color = Colors.blue.shade400
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    final path = Path();
    path.moveTo(50, 150);
    path.quadraticBezierTo(200, 100, 300, 200);
    path.relativeQuadraticBezierTo(50, 100, -50, 150);
    path.quadraticBezierTo(150, 400, 80, 320);

    // Draw dashed path manually - simplified example
    double dashWidth = 5, dashSpace = 5;
    double distance = 0;
    final PathMetrics pathMetrics = path.computeMetrics();
    for (var metric in pathMetrics) {
      while (distance < metric.length) {
        final length = dashWidth;
        canvas.drawPath(
            metric.extractPath(distance, distance + length), dashPaint);
        distance += dashWidth + dashSpace;
      }
    }

    // Draw route points
    final pointPaint = Paint()
      ..color = Colors.blue.shade400
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(50, 150), 8, pointPaint);
    canvas.drawCircle(Offset(300, 200), 8, pointPaint);
    canvas.drawCircle(Offset(250, 350), 8, pointPaint);
    canvas.drawCircle(Offset(80, 320), 8, pointPaint);

    // Current location ping effect
    final pingPaint = Paint()..color = Colors.red.shade400.withOpacity(0.5);
    canvas.drawCircle(Offset(300, 200), 12, pingPaint);
    final solidPaint = Paint()..color = Colors.red.shade400;
    canvas.drawCircle(Offset(300, 200), 8, solidPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _TrianglePainter extends CustomPainter {
  final Color color;
  _TrianglePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color;

    final path = Path();
    path.moveTo(size.width / 2, size.height);
    path.lineTo(0, 0);
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}


