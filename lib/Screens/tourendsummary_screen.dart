import 'package:flutter/material.dart';
import 'package:geoguardians/Model/user_data.dart';
import 'package:geoguardians/Screens/registration_screen.dart';



class TourEndSummaryScreen extends StatefulWidget {
  final UserData userData;

  const TourEndSummaryScreen({Key? key, required this.userData}) : super(key: key);

  @override
  _TourEndSummaryScreenState createState() => _TourEndSummaryScreenState();
}

class _TourEndSummaryScreenState extends State<TourEndSummaryScreen> {
  bool showRevokeMessage = false;

  final Map<String, dynamic> tourSummary = {
    'daysSpent': 5,
    'locationsVisited': [
      "Red Fort, Delhi",
      "India Gate, Delhi",
      "Taj Mahal, Agra",
      "Agra Fort, Agra",
      "Hawa Mahal, Jaipur",
      "City Palace, Jaipur"
    ],
    'finalSafetyScore': 82,
    'totalDistance': "1,200 km",
    'safeZoneTime': "92%",
    'incidentsReported': 0,
    'emergencyCalls': 0,
  };

  void handleLogout() {
    setState(() {
      showRevokeMessage = true;
    });
    Future.delayed(Duration(seconds: 3), () {
      // Navigator.pushReplacementNamed(context, '/registration');
      // Or with MaterialPageRoute:
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => RegistrationScreen(userData: widget.userData)));
    });
  }

  @override
  Widget build(BuildContext context) {
    if (showRevokeMessage) {
      return Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: Center(
          child: Card(
            margin: EdgeInsets.symmetric(horizontal: 32),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.red.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.shield, color: Colors.red.shade600, size: 40),
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Digital ID Revoked',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your Digital ID has been revoked. Logging out...',
                    style: TextStyle(color: Colors.grey.shade600),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 20),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: LinearProgressIndicator(
                      minHeight: 8,
                      value: 0.66,
                      backgroundColor: Colors.grey.shade200,
                      valueColor: AlwaysStoppedAnimation<Color>(Colors.red.shade600),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text('Tour Summary')),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(children: [
          // Trip Completed Card
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Column(
                children: [
                  Container(
                    width: 64,
                    height: 64,
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(Icons.check_circle, size: 40, color: Colors.green.shade600),
                  ),
                  SizedBox(height: 16),
                  Text('Trip Completed Successfully!',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 8),
                  Text('Here\'s a summary of your journey',
                      style: TextStyle(color: Colors.grey.shade600)),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          // Key Stats Grid
          Row(
            children: [
              Expanded(
                child: Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Column(
                      children: [
                        Text('${tourSummary['daysSpent']}',
                            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.blue[600])),
                        SizedBox(height: 4),
                        Text('Days Spent', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(width: 8),
              Expanded(
                child: Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 24),
                    child: Column(
                      children: [
                        Text('${tourSummary['finalSafetyScore']}',
                            style:
                                TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.green[600])),
                        SizedBox(height: 4),
                        Text('Final Safety Score', style: TextStyle(color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 16),
          // Safety Performance Card
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Icon(Icons.shield, size: 24, color: Colors.grey.shade700),
                    SizedBox(width: 8),
                    Text('Safety Performance',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ]),
                  SizedBox(height: 16),
                  _buildPerformanceRow('Time in Safe Zones', tourSummary['safeZoneTime'],
                      bgColor: Colors.green.shade50, textColor: Colors.green.shade800),
                  _buildPerformanceRow('Total Distance Traveled', tourSummary['totalDistance'],
                      bgColor: Colors.blue.shade50, textColor: Colors.blue.shade800),
                  _buildPerformanceRow('Incidents Reported', '${tourSummary['incidentsReported']}',
                      bgColor: Colors.grey.shade50, textColor: Colors.grey.shade800),
                  _buildPerformanceRow('Emergency Calls', '${tourSummary['emergencyCalls']}',
                      bgColor: Colors.grey.shade50, textColor: Colors.grey.shade800),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          // Locations Visited Card
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Icon(Icons.place, size: 24, color: Colors.grey.shade700),
                    SizedBox(width: 8),
                    Text('Locations Visited',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ]),
                  SizedBox(height: 12),
                  Column(
                    children: tourSummary['locationsVisited'].asMap().entries.map<Widget>((entry) {
                      int idx = entry.key;
                      String loc = entry.value;
                      return Container(
                        margin: EdgeInsets.symmetric(vertical: 4),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 32,
                              height: 32,
                              decoration: BoxDecoration(
                                color: Colors.blue.shade100,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Center(
                                  child: Text('${idx + 1}',
                                      style: TextStyle(
                                          color: Colors.blue.shade700,
                                          fontWeight: FontWeight.bold))),
                            ),
                            SizedBox(width: 16),
                            Expanded(child: Text(loc)),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          // Trip Details Card
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Icon(Icons.calendar_today, size: 24, color: Colors.grey.shade700),
                    SizedBox(width: 8),
                    Text('Trip Details', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ]),
                  SizedBox(height: 12),
                  _buildDetailRow('Traveler:', widget.userData.name, colors: Colors.grey.shade600),
                  _buildDetailRow('Passport/ID:', widget.userData.passportNumber, colors: Colors.grey.shade600),
                  _buildDetailRow('Itinerary:', widget.userData.itinerary, alignRight: true, colors: Colors.grey.shade600),
                  _buildDetailRow('Duration:', widget.userData.duration),
                  _buildDetailRow('Arrival Date:', widget.userData.arrivalDate),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          // Rate Your Experience Card
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                children: [
                  Text('Rate Your Experience',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  SizedBox(height: 12),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(
                      5,
                      (index) => Icon(Icons.star, size: 32, color: Colors.amber),
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Thank you for using our Tourist Safety Monitoring App!',
                    style: TextStyle(color: Colors.grey.shade600),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: 16),
          // End Tour Button and Description
          ElevatedButton(
            onPressed: handleLogout,
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red.shade600,
              minimumSize: Size(double.infinity, 52),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: Text('End Tour & Revoke Digital ID',
                style: TextStyle(fontSize: 16, color: Colors.white)),
          ),
          SizedBox(height: 8),
          Text(
            'This will permanently revoke your Digital ID and log you out of the app.',
            style: TextStyle(color: Colors.grey.shade600, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ]),
      ),
    );
  }

  Widget _buildPerformanceRow(String label, String value,
      {Color? bgColor, Color? textColor}) {
    return Container(
      decoration: BoxDecoration(
        color: bgColor ?? Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: textColor ?? Colors.grey.shade800)),
          Container(
            decoration: BoxDecoration(
              color: (bgColor ?? Colors.grey.shade50).withOpacity(0.7),
              borderRadius: BorderRadius.circular(12),
            ),
            padding: EdgeInsets.symmetric(vertical: 4, horizontal: 12),
            child: Text(value, style: TextStyle(color: textColor ?? Colors.grey.shade800)),
          )
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String? value,
      {bool alignRight = false, Color? colors}) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: colors ?? Colors.black)),
          Expanded(
            child: Text(
              value ?? '',
              textAlign: alignRight ? TextAlign.right : TextAlign.left,
              style: TextStyle(color: colors ?? Colors.black),
            ),
          ),
        ],
      ),
    );
  }
}

