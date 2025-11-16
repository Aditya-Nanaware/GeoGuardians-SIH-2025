// import 'package:flutter/material.dart';
// import 'package:geoguardians/Model/travel_buddy.dart';
// import 'package:geoguardians/Model/user_data.dart';
// import 'package:geoguardians/Screens/didlinked_screen.dart';
// import 'package:geoguardians/Screens/geoAlertMap_screen.dart';
// import 'package:geoguardians/Screens/incidentReporting_screen.dart';

// class DashboardScreen extends StatefulWidget {
//   final UserData userData;
//   final TravelBuddy? travelBuddy;
//   final bool isOfflineMode;
//   final void Function(SafetyEvent) addSafetyEvent;
//   final void Function(String screen) onNavigate; // Screen navigation callback

//   DashboardScreen({
//     Key? key,
//     required this.userData,
//     this.travelBuddy,
//     this.isOfflineMode = false,
//     required this.addSafetyEvent,
//     required this.onNavigate,
//   }) : super(key: key);

//   @override
//   _DashboardScreenState createState() => _DashboardScreenState();
// }

// class _DashboardScreenState extends State<DashboardScreen> {
//   bool showSOSAlert = false;
//   bool showEndTourAlert = false;
//   bool showEmergencyContactAlert = false;
//   bool showLocationSharedAlert = false;

//   String language = 'EN';
//   String currentRiskLevel = 'Low'; // Could be 'Low', 'Medium', 'High'
//   final int safetyScore = 82;
//   final String currentLocation = 'Red Fort, Delhi, India';

//   List<Map<String, dynamic>> communityRatings = [
//     {
//       'area': 'Red Fort Area',
//       'rating': 4.5,
//       'comment': 'Very safe for tourists',
//     },
//     {
//       'area': 'Chandni Chowk',
//       'rating': 3.8,
//       'comment': 'Crowded but generally safe',
//     },
//     {
//       'area': 'India Gate',
//       'rating': 4.2,
//       'comment': 'Well-patrolled tourist area',
//     },
//   ];

//   final List<Map<String, String>> emergencyContacts = [
//     {'name': 'Police', 'number': '112', 'type': 'Emergency'},
//     {'name': 'Tourist Helpline', 'number': '1363', 'type': 'Support'},
//     {'name': 'Medical Emergency', 'number': '102', 'type': 'Medical'},
//   ];

//   final List<String> safetyTips = [
//     "Keep a copy of your passport in a separate location",
//     "Stay in well-lit and populated areas",
//     "Share your itinerary with someone you trust",
//     "Be aware of common tourist scams in the area",
//   ];

//   Map<String, Map<String, String>> labels = {
//     'EN': {
//       'title': 'Safety Dashboard',
//       'welcome': 'Welcome back!',
//       'safetyScore': 'Safety Score',
//       'safeArea': "You're in a safe area",
//       'currentLocation': 'Current Location',
//       'sosAlert': 'SOS Alert',
//       'geoAlerts': 'Geo Alerts',
//       'endTour': 'End Tour',
//       'reportIncident': 'Report Incident',
//       'viewProfile': 'View Profile',
//       'safeZones': 'Safe Zones Nearby',
//       'emergencyContacts': 'Emergency Contacts',
//       'safetyTips': 'Safety Tips & Alerts',
//       'touristAssistant': 'Tourist Assistant',
//       'liveLocation': 'Share Location',
//       'findSafeSpots': 'Find Safe Spots',
//       'voiceSOS': 'Voice SOS',
//       'todaysRisk': "Today's Risk Level",
//       'travelBuddy': 'Travel Buddy',
//       'offlineMode': 'Offline Mode',
//     },
//     'HI': {
//       'title': 'सुरक्षा डैशबोर्ड',
//       'welcome': 'वापसी पर स्वागत!',
//       'safetyScore': 'सुरक्षा स्कोर',
//       'safeArea': 'आप सुरक्षित क्षेत्र में हैं',
//       'currentLocation': 'वर्तमान स्थान',
//       'sosAlert': 'एसओएस अलर्ट',
//       'geoAlerts': 'जियो अलर्ट',
//       'endTour': 'यात्रा समाप्त करें',
//       'reportIncident': 'घटना रिपोर्ट करें',
//       'viewProfile': 'प्रोफ़ाइल देखें',
//       'safeZones': 'आस-पास सुरक्षित क्षेत्र',
//       'emergencyContacts': 'आपातकालीन संपर्क',
//       'safetyTips': 'सुरक्षा सुझाव और अलर्ट',
//       'touristAssistant': 'पर्यटक सहायक',
//       'liveLocation': 'स्थान साझा करें',
//       'findSafeSpots': 'सुरक्षित स्थान खोजें',
//       'voiceSOS': 'आवाज एसओएस',
//       'todaysRisk': 'आज का जोखिम स्तर',
//       'travelBuddy': 'यात्रा साथी',
//       'offlineMode': 'ऑफ़लाइन मोड',
//     },
//   };

//   String get currentLabel => language;
//   Map<String, String> get currentLabels => labels[language]!;

//   void toggleLanguage() {
//     setState(() {
//       language = language == 'EN' ? 'HI' : 'EN';
//     });
//   }

//   void handleSOSClick() {
//     widget.addSafetyEvent(
//       SafetyEvent(
//         type: 'sos-sent',
//         message: 'SOS alert triggered from dashboard',
//       ),
//     );
//     setState(() {
//       showSOSAlert = true;
//     });
//   }

//   void handleGeoAlertClick() {
//     Navigator.push(
//       context,
//       MaterialPageRoute(
//         builder: (_) => GeoAlertMapScreen(
//           userData: widget.userData,
//           // onNavigate: widget.onNavigate,
//           onNavigate: (screen) {
//             Navigator.pop(context); // Return from GeoAlertMapScreen
//           },
//         ),
//       ),
//     );

//     // widget.onNavigate('geo-alert-map');
//   }

//   void handleEndTourClick() {
//     setState(() {
//       showEndTourAlert = true;
//     });
//   }

//   void handleEndTourConfirm() {
//     setState(() {
//       showEndTourAlert = false;
//     });
//     Future.delayed(Duration(seconds: 1), () {
//       widget.onNavigate('tour-end-summary');
//     });
//   }

//   void handleLiveLocationClick() {
//     setState(() {
//       showLocationSharedAlert = true;
//     });
//     Future.delayed(Duration(seconds: 2), () {
//       setState(() {
//         showLocationSharedAlert = false;
//       });
//       widget.onNavigate('live-location');
//     });
//   }

//   void handleEmergencyContactCall(String contactName) {
//     setState(() {
//       showEmergencyContactAlert = true;
//     });
//     Future.delayed(Duration(seconds: 2), () {
//       setState(() {
//         showEmergencyContactAlert = false;
//       });
//     });
//   }

//   Color getRiskColor() {
//     switch (currentRiskLevel) {
//       case 'Low':
//         return Colors.green.shade100;
//       case 'Medium':
//         return Colors.yellow.shade100;
//       case 'High':
//         return Colors.red.shade100;
//       default:
//         return Colors.grey.shade100;
//     }
//   }

//   Color getRiskTextColor() {
//     switch (currentRiskLevel) {
//       case 'Low':
//         return Colors.green.shade800;
//       case 'Medium':
//         return Colors.yellow.shade800;
//       case 'High':
//         return Colors.red.shade800;
//       default:
//         return Colors.grey.shade800;
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(currentLabels['title']!),
//         actions: [
//           IconButton(icon: Icon(Icons.language), onPressed: toggleLanguage),
//           if (widget.isOfflineMode)
//             IconButton(
//               icon: Icon(Icons.wifi_off, color: Colors.redAccent),
//               onPressed: () => widget.onNavigate('offline-mode'),
//               tooltip: currentLabels['offlineMode'],
//             ),
//           IconButton(icon: Icon(Icons.notifications), onPressed: () {}),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // Welcome Card
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(24),
//               ),
//               color: Colors.blue[600],
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(currentLabels['welcome']!),
//                           SizedBox(height: 4),
//                           Text(
//                             widget.userData.name.isNotEmpty
//                                 ? widget.userData.name
//                                 : 'Traveler',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.white,
//                               fontSize: 18,
//                             ),
//                           ),
//                           if (widget.travelBuddy != null)
//                             Text(
//                               '${currentLabels['travelBuddy']}: ${widget.travelBuddy!.name}',
//                               style: TextStyle(
//                                 color: Colors.white70,
//                                 fontSize: 14,
//                               ),
//                             ),
//                         ],
//                       ),
//                     ),
//                     CircleAvatar(
//                       radius: 24,
//                       backgroundColor: Colors.white24,
//                       child: Icon(Icons.shield, color: Colors.white),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(height: 16),

//             // Risk Level Card
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(24),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       flex: 2,
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             currentLabels['todaysRisk']!,
//                             style: TextStyle(
//                               fontWeight: FontWeight.w600,
//                               fontSize: 16,
//                             ),
//                           ),
//                           SizedBox(height: 8),
//                           Container(
//                             decoration: BoxDecoration(
//                               color: getRiskColor(),
//                               borderRadius: BorderRadius.circular(12),
//                             ),
//                             padding: EdgeInsets.symmetric(
//                               vertical: 6,
//                               horizontal: 12,
//                             ),
//                             child: Text(
//                               currentRiskLevel,
//                               style: TextStyle(
//                                 color: getRiskTextColor(),
//                                 fontSize: 14,
//                                 fontWeight: FontWeight.bold,
//                               ),
//                             ),
//                           ),
//                           SizedBox(height: 6),
//                           Text(
//                             'Safe for travel',
//                             style: TextStyle(
//                               color: Colors.grey[600],
//                               fontSize: 12,
//                             ),
//                           ),
//                           Text(
//                             'Based on: Weather, Crowd density, Local events',
//                             style: TextStyle(
//                               color: Colors.grey[400],
//                               fontSize: 10,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Expanded(
//                       flex: 1,
//                       child: CircleAvatar(
//                         radius: 32,
//                         backgroundColor: Colors.green.shade100,
//                         child: Icon(
//                           Icons.trending_up,
//                           size: 32,
//                           color: Colors.green.shade600,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(height: 16),

//             // Safety Score Card
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(24),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   children: [
//                     Expanded(
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             currentLabels['safetyScore']!,
//                             style: TextStyle(
//                               fontWeight: FontWeight.w600,
//                               fontSize: 16,
//                             ),
//                           ),
//                           SizedBox(height: 12),
//                           Text(
//                             '$safetyScore/100',
//                             style: TextStyle(
//                               color: Colors.green.shade600,
//                               fontWeight: FontWeight.bold,
//                               fontSize: 32,
//                             ),
//                           ),
//                           SizedBox(height: 4),
//                           Text(
//                             currentLabels['safeArea']!,
//                             style: TextStyle(
//                               fontSize: 12,
//                               color: Colors.grey[600],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     CircleAvatar(
//                       radius: 32,
//                       backgroundColor: Colors.green.shade100,
//                       child: Icon(
//                         Icons.shield,
//                         size: 32,
//                         color: Colors.green.shade600,
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(height: 16),

//             // Current Location Card
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(24),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Row(
//                   children: [
//                     CircleAvatar(
//                       radius: 24,
//                       backgroundColor: Colors.blue.shade100,
//                       child: Icon(
//                         Icons.location_pin,
//                         color: Colors.blue.shade600,
//                       ),
//                     ),
//                     SizedBox(width: 16),
//                     Column(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Text(
//                           currentLabels['currentLocation']!,
//                           style: TextStyle(fontWeight: FontWeight.w600),
//                         ),
//                         SizedBox(height: 4),
//                         Text(
//                           currentLocation,
//                           style: TextStyle(color: Colors.grey[600]),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(height: 16),

//             // Action Buttons Grid
//             Wrap(
//               spacing: 12,
//               runSpacing: 12,
//               children: [
//                 ElevatedButton.icon(
//                   onPressed: handleSOSClick,
//                   icon: Icon(Icons.call),
//                   label: Text(currentLabels['sosAlert']!),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.red[600],
//                     minimumSize: Size(160, 60),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                   ),
//                 ),
//                 ElevatedButton.icon(
//                   onPressed: () => widget.onNavigate('voice-sos'),
//                   icon: Icon(Icons.mic),
//                   label: Text(currentLabels['voiceSOS']!),
//                   style: ElevatedButton.styleFrom(
//                     backgroundColor: Colors.purple[600],
//                     minimumSize: Size(160, 60),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                   ),
//                 ),
//                 OutlinedButton.icon(
//                   onPressed: handleLiveLocationClick,
//                   icon: Icon(Icons.navigation),
//                   label: Text(currentLabels['liveLocation']!),
//                   style: OutlinedButton.styleFrom(
//                     minimumSize: Size(160, 56),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     side: BorderSide(color: Colors.blue.shade200, width: 2),
//                     backgroundColor: Colors.blue.shade50,
//                     foregroundColor: Colors.blue.shade700,
//                   ),
//                 ),
//                 OutlinedButton.icon(
//                   onPressed: () => widget.onNavigate('safe-spots-finder'),
//                   icon: Icon(Icons.shield),
//                   label: Text(currentLabels['findSafeSpots']!),
//                   style: OutlinedButton.styleFrom(
//                     minimumSize: Size(160, 56),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     side: BorderSide(color: Colors.green.shade200, width: 2),
//                     backgroundColor: Colors.green.shade50,
//                     foregroundColor: Colors.green.shade700,
//                   ),
//                 ),
//                 OutlinedButton.icon(
//                   onPressed: handleGeoAlertClick,
//                   icon: Icon(Icons.warning_amber_outlined),
//                   label: Text(currentLabels['geoAlerts']!),
//                   style: OutlinedButton.styleFrom(
//                     minimumSize: Size(100, 52),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     side: BorderSide(color: Colors.orange.shade200, width: 2),
//                     backgroundColor: Colors.orange.shade50,
//                     foregroundColor: Colors.orange.shade700,
//                   ),
//                 ),
//                 OutlinedButton.icon(
//                   onPressed: () {
//                     Navigator.push(
//                       context,
//                       MaterialPageRoute(
//                         builder: (_) => IncidentReportingScreen(
//                           userData: widget.userData,
//                           onNavigate: widget.onNavigate,
//                         ),
//                       ),
//                     );
//                   },
//                   icon: Icon(Icons.article),
//                   label: Text(currentLabels['reportIncident']!),
//                   style: OutlinedButton.styleFrom(
//                     minimumSize: Size(100, 52),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     side: BorderSide(color: Colors.purple.shade200, width: 2),
//                     backgroundColor: Colors.purple.shade50,
//                     foregroundColor: Colors.purple.shade700,
//                   ),
//                 ),
//                 OutlinedButton.icon(
//                   onPressed: () => widget.onNavigate('profile'),
//                   icon: Icon(Icons.person),
//                   label: Text(currentLabels['viewProfile']!),
//                   style: OutlinedButton.styleFrom(
//                     minimumSize: Size(100, 52),
//                     shape: RoundedRectangleBorder(
//                       borderRadius: BorderRadius.circular(16),
//                     ),
//                     side: BorderSide(color: Colors.green.shade200, width: 2),
//                     backgroundColor: Colors.green.shade50,
//                     foregroundColor: Colors.green.shade700,
//                   ),
//                 ),
//               ],
//             ),

//             SizedBox(height: 24),

//             // Community Safety Ratings
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(24),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Community Safety Ratings',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     SizedBox(height: 16),
//                     ...communityRatings.map((rating) {
//                       return Container(
//                         margin: EdgeInsets.only(bottom: 12),
//                         padding: EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.grey.shade50,
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   rating['area'],
//                                   style: TextStyle(fontWeight: FontWeight.w600),
//                                 ),
//                                 Text(
//                                   rating['comment'],
//                                   style: TextStyle(color: Colors.grey.shade600),
//                                 ),
//                               ],
//                             ),
//                             Row(
//                               children: [
//                                 Icon(Icons.star, color: Colors.amber, size: 16),
//                                 SizedBox(width: 4),
//                                 Text(
//                                   rating['rating'].toString(),
//                                   style: TextStyle(fontWeight: FontWeight.w600),
//                                 ),
//                               ],
//                             ),
//                           ],
//                         ),
//                       );
//                     }).toList(),
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(height: 24),

//             // Emergency Contacts
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(24),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       currentLabels['emergencyContacts']!,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     SizedBox(height: 16),
//                     ...emergencyContacts.map((contact) {
//                       return Container(
//                         margin: EdgeInsets.only(bottom: 12),
//                         padding: EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.grey.shade50,
//                           borderRadius: BorderRadius.circular(16),
//                         ),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(
//                                   contact['name']!,
//                                   style: TextStyle(fontWeight: FontWeight.w600),
//                                 ),
//                                 Text(
//                                   contact['type']!,
//                                   style: TextStyle(color: Colors.grey.shade600),
//                                 ),
//                               ],
//                             ),
//                             ElevatedButton.icon(
//                               onPressed: () =>
//                                   handleEmergencyContactCall(contact['name']!),
//                               icon: Icon(Icons.phone),
//                               label: Text(contact['number']!),
//                               style: ElevatedButton.styleFrom(
//                                 backgroundColor: Colors.blue.shade600,
//                                 minimumSize: Size(136, 40),
//                                 shape: RoundedRectangleBorder(
//                                   borderRadius: BorderRadius.circular(16),
//                                 ),
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }).toList(),
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(height: 24),

//             // Safety Tips & Alerts
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(24),
//               ),
//               child: Padding(
//                 padding: const EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       currentLabels['safetyTips']!,
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 16,
//                       ),
//                     ),
//                     SizedBox(height: 16),
//                     ...safetyTips.map((tip) {
//                       return Container(
//                         margin: EdgeInsets.only(bottom: 12),
//                         padding: EdgeInsets.all(12),
//                         decoration: BoxDecoration(
//                           color: Colors.yellow.shade50,
//                           borderRadius: BorderRadius.circular(16),
//                           border: Border.all(color: Colors.yellow.shade200),
//                         ),
//                         child: Row(
//                           children: [
//                             Container(
//                               width: 8,
//                               height: 8,
//                               decoration: BoxDecoration(
//                                 color: Colors.yellow.shade700,
//                                 shape: BoxShape.circle,
//                               ),
//                             ),
//                             SizedBox(width: 12),
//                             Expanded(
//                               child: Text(
//                                 tip,
//                                 style: TextStyle(color: Colors.yellow.shade800),
//                               ),
//                             ),
//                           ],
//                         ),
//                       );
//                     }).toList(),
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(height: 24),

//             // End Tour Button
//             ElevatedButton.icon(
//               onPressed: () => setState(() => showEndTourAlert = true),
//               icon: Icon(Icons.logout),
//               label: Text(currentLabels['endTour']!),
//               style: ElevatedButton.styleFrom(
//                 minimumSize: Size(double.infinity, 52),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(16),
//                 ),
//                 backgroundColor: Colors.grey.shade200,
//                 foregroundColor: Colors.black87,
//               ),
//             ),

//             // Floating Chatbot Button
//             Align(
//               alignment: Alignment.bottomRight,
//               child: Padding(
//                 padding: const EdgeInsets.all(24.0),
//                 child: FloatingActionButton(
//                   onPressed: () => widget.onNavigate('chatbot'),
//                   backgroundColor: Colors.blue.shade600,
//                   child: Icon(Icons.chat_bubble_outline),
//                 ),
//               ),
//             ),

//             // Alerts and dialogs
//             if (showSOSAlert)
//               _buildAlertDialog(
//                 title: '🚨 SOS Alert Sent!',
//                 description:
//                     'Your emergency alert has been sent to local authorities and your emergency contacts. Help is on the way.',
//                 onConfirm: () => setState(() => showSOSAlert = false),
//                 confirmText: 'Okay',
//                 confirmColor: Colors.red,
//               ),
//             if (showLocationSharedAlert)
//               _buildAlertDialog(
//                 title: '📍 Location Shared!',
//                 description:
//                     'Your location has been shared with the nearest Police Station and Tourism Authority.',
//                 onConfirm: () =>
//                     setState(() => showLocationSharedAlert = false),
//                 confirmText: 'Close',
//                 confirmColor: Colors.blue,
//               ),
//             if (showEmergencyContactAlert)
//               _buildAlertDialog(
//                 title: 'Calling Emergency Contact...',
//                 description: 'Connecting you to emergency services.',
//                 onConfirm: () =>
//                     setState(() => showEmergencyContactAlert = false),
//                 confirmText: 'Close',
//                 confirmColor: Colors.blue,
//               ),
//             if (showEndTourAlert)
//               _buildAlertDialog(
//                 title: 'End Tour',
//                 description:
//                     'This will revoke your Digital ID and end your current tour. Are you sure?',
//                 onConfirm: () {
//                   setState(() => showEndTourAlert = false);
//                   Future.delayed(Duration(milliseconds: 500), () {
//                     widget.onNavigate('tour-end-summary');
//                   });
//                 },
//                 confirmText: 'Yes, End Tour',
//                 confirmColor: Colors.red,
//               ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildAlertDialog({
//     required String title,
//     required String description,
//     required VoidCallback onConfirm,
//     required String confirmText,
//     required Color confirmColor,
//   }) {
//     return AlertDialog(
//       title: Text(
//         title,
//         textAlign: TextAlign.center,
//         style: TextStyle(color: confirmColor),
//       ),
//       content: Text(description, textAlign: TextAlign.center),
//       actions: [
//         Center(
//           child: ElevatedButton(
//             onPressed: onConfirm,
//             style: ElevatedButton.styleFrom(
//               backgroundColor: confirmColor,
//               minimumSize: Size(120, 44),
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//             ),
//             child: Text(confirmText),
//           ),
//         ),
//       ],
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:geoguardians/Manager/safety_event_manager.dart';
import 'package:geoguardians/Model/safety_events.dart';
import 'package:geoguardians/Model/travel_buddy.dart';
import 'package:geoguardians/Model/user_data.dart';
import 'package:geoguardians/Screens/chatbot_screen.dart';
import 'package:geoguardians/Screens/geoAlertMap_screen.dart';
import 'package:geoguardians/Screens/incidentReporting_screen.dart';
import 'package:geoguardians/Screens/liveLocation_screen.dart';
import 'package:geoguardians/Screens/profile_screen.dart'
    hide UserData, TravelBuddy;
import 'package:geoguardians/Screens/safespotfinder_screen.dart';
import 'package:geoguardians/Screens/tourEndSummary_screen.dart';
import 'package:geoguardians/Screens/voiceSOS_screen.dart';
import 'package:provider/provider.dart';

// class SafetyEvent {
//   final String id;
//   final String type;
//   final String message;
//   final DateTime timestamp;
//   final String hash;

//   SafetyEvent({
//     required this.id,
//     required this.type,
//     required this.message,
//     required this.timestamp,
//     required this.hash,
//   });
// }

class DashboardScreen extends StatefulWidget {
  final UserData userData;
  final TravelBuddy? travelBuddy;
  final bool isOfflineMode;
  final void Function(SafetyEvent) addSafetyEvent;

  const DashboardScreen({
    Key? key,
    required this.userData,
    this.travelBuddy,
    this.isOfflineMode = false,
    required this.addSafetyEvent,
  }) : super(key: key);

  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  bool showSOSAlert = false;
  bool showEndTourAlert = false;
  bool showEmergencyContactAlert = false;
  bool showLocationSharedAlert = false;

  String language = 'EN';
  String currentRiskLevel = 'Low'; // 'Low', 'Medium', 'High'
  final int safetyScore = 82;
  final String currentLocation = 'Red Fort, Delhi, India';

  final List<Map<String, dynamic>> communityRatings = [
    {
      'area': 'Red Fort Area',
      'rating': 4.5,
      'comment': 'Very safe for tourists',
    },
    {
      'area': 'Chandni Chowk',
      'rating': 3.8,
      'comment': 'Crowded but generally safe',
    },
    {
      'area': 'India Gate',
      'rating': 4.2,
      'comment': 'Well-patrolled tourist area',
    },
  ];

  final List<Map<String, String>> emergencyContacts = [
    {'name': 'Police', 'number': '112', 'type': 'Emergency'},
    {'name': 'Tourist Helpline', 'number': '1363', 'type': 'Support'},
    {'name': 'Medical Emergency', 'number': '102', 'type': 'Medical'},
  ];

  final List<String> safetyTips = [
    "Keep a copy of your passport in a separate location",
    "Stay in well-lit and populated areas",
    "Share your itinerary with someone you trust",
    "Be aware of common tourist scams in the area",
  ];

  Map<String, Map<String, String>> labels = {
    'EN': {
      'title': 'Safety Dashboard',
      'welcome': 'Welcome back!',
      'safetyScore': 'Safety Score',
      'safeArea': "You're in a safe area",
      'currentLocation': 'Current Location',
      'sosAlert': 'SOS Alert',
      'geoAlerts': 'Geo Alerts',
      'endTour': 'End Tour',
      'reportIncident': 'Report Incident',
      'viewProfile': 'View Profile',
      'safeZones': 'Safe Zones Nearby',
      'emergencyContacts': 'Emergency Contacts',
      'safetyTips': 'Safety Tips & Alerts',
      'touristAssistant': 'Tourist Assistant',
      'liveLocation': 'Share Location',
      'findSafeSpots': 'Find Safe Spots',
      'voiceSOS': 'Voice SOS',
      'todaysRisk': "Today's Risk Level",
      'travelBuddy': 'Travel Buddy',
      'offlineMode': 'Offline Mode',
    },
    'HI': {
      'title': 'सुरक्षा डैशबोर्ड',
      'welcome': 'वापसी पर स्वागत!',
      'safetyScore': 'सुरक्षा स्कोर',
      'safeArea': 'आप सुरक्षित क्षेत्र में हैं',
      'currentLocation': 'वर्तमान स्थान',
      'sosAlert': 'एसओएस अलर्ट',
      'geoAlerts': 'जियो अलर्ट',
      'endTour': 'यात्रा समाप्त करें',
      'reportIncident': 'घटना रिपोर्ट करें',
      'viewProfile': 'प्रोफ़ाइल देखें',
      'safeZones': 'आस-पास सुरक्षित क्षेत्र',
      'emergencyContacts': 'आपातकालीन संपर्क',
      'safetyTips': 'सुरक्षा सुझाव और अलर्ट',
      'touristAssistant': 'पर्यटक सहायक',
      'liveLocation': 'स्थान साझा करें',
      'findSafeSpots': 'सुरक्षित स्थान खोजें',
      'voiceSOS': 'आवाज एसओएस',
      'todaysRisk': 'आज का जोखिम स्तर',
      'travelBuddy': 'यात्रा साथी',
      'offlineMode': 'ऑफ़लाइन मोड',
    },
  };

  Map<String, String> get currentLabels => labels[language]!;

  void toggleLanguage() {
    setState(() => language = language == 'EN' ? 'HI' : 'EN');
  }

  Color getRiskColor() {
    switch (currentRiskLevel) {
      case 'Low':
        return Colors.green.shade100;
      case 'Medium':
        return Colors.yellow.shade100;
      case 'High':
        return Colors.red.shade100;
      default:
        return Colors.grey.shade100;
    }
  }

  Color getRiskTextColor() {
    switch (currentRiskLevel) {
      case 'Low':
        return Colors.green.shade800;
      case 'Medium':
        return Colors.yellow.shade800;
      case 'High':
        return Colors.red.shade800;
      default:
        return Colors.grey.shade800;
    }
  }

  void handleSOSClick() {
    final safetyEventManager = Provider.of<SafetyEventManager>(
      context,
      listen: false,
    );
    safetyEventManager.addEvent(
      SafetyEvent(
        type: 'sos-sent',
        message: 'SOS alert triggered from dashboard',
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        timestamp: DateTime.now(),
        hash: '',
      ),
      type: '',
      message: '',
    );
    setState(() => showSOSAlert = true);
  }

  void handleGeoAlertClick() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => GeoAlertMapScreen(
          userData: widget.userData,
          onNavigate: (screen) {
            // For example, pop back or handle navigation here if needed
          },
        ),
      ),
    );
  }

  void handleEndTourClick() {
    setState(() => showEndTourAlert = true);
  }

  void handleEndTourConfirm() {
    setState(() => showEndTourAlert = false);
    Future.delayed(Duration(seconds: 1), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => TourEndSummaryScreen(userData: widget.userData),
        ),
      );
    });
  }

  void handleLiveLocationClick() {
    setState(() => showLocationSharedAlert = true);
    Future.delayed(Duration(seconds: 2), () {
      setState(() => showLocationSharedAlert = false);
      // Replace with live location screen navigation
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) => LiveLocationScreen(userData: widget.userData),
        ),
      );
    });
  }

  void handleEmergencyContactCall(String contactName) {
    setState(() => showEmergencyContactAlert = true);
    Future.delayed(Duration(seconds: 2), () {
      setState(() => showEmergencyContactAlert = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final safetyEventManager = Provider.of<SafetyEventManager>(
      context,
      listen: false,
    );
    return Scaffold(
      appBar: AppBar(
        title: Text(currentLabels['title']!),
        actions: [
          IconButton(icon: Icon(Icons.language), onPressed: toggleLanguage),
          if (widget.isOfflineMode)
            IconButton(
              icon: Icon(Icons.wifi_off, color: Colors.redAccent),
              onPressed: () {
                // Implement offline mode screen navigation
              },
              tooltip: currentLabels['offlineMode'],
            ),
          IconButton(icon: Icon(Icons.notifications), onPressed: () {}),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Welcome Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              color: Colors.blue[600],
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentLabels['welcome']!,
                            style: TextStyle(color: Colors.white),
                          ),
                          SizedBox(height: 4),
                          Text(
                            widget.userData.name.isNotEmpty
                                ? widget.userData.name
                                : 'Traveler',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              fontSize: 18,
                            ),
                          ),
                          if (widget.travelBuddy != null)
                            Text(
                              '${currentLabels['travelBuddy']}: ${widget.travelBuddy!.name}',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 14,
                              ),
                            ),
                        ],
                      ),
                    ),
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.shield, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // Risk Level Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentLabels['todaysRisk']!,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 8),
                          Container(
                            decoration: BoxDecoration(
                              color: getRiskColor(),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            padding: EdgeInsets.symmetric(
                              vertical: 6,
                              horizontal: 12,
                            ),
                            child: Text(
                              currentRiskLevel,
                              style: TextStyle(
                                color: getRiskTextColor(),
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'Safe for travel',
                            style: TextStyle(
                              color: Colors.grey[600],
                              fontSize: 12,
                            ),
                          ),
                          Text(
                            'Based on: Weather, Crowd density, Local events',
                            style: TextStyle(
                              color: Colors.grey[400],
                              fontSize: 10,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: CircleAvatar(
                        radius: 32,
                        backgroundColor: Colors.green.shade100,
                        child: Icon(
                          Icons.trending_up,
                          size: 32,
                          color: Colors.green.shade600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // Safety Score Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            currentLabels['safetyScore']!,
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 16,
                            ),
                          ),
                          SizedBox(height: 12),
                          Text(
                            '$safetyScore/100',
                            style: TextStyle(
                              color: Colors.green.shade600,
                              fontWeight: FontWeight.bold,
                              fontSize: 32,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            currentLabels['safeArea']!,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ),
                    CircleAvatar(
                      radius: 32,
                      backgroundColor: Colors.green.shade100,
                      child: Icon(
                        Icons.shield,
                        size: 32,
                        color: Colors.green.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // Current Location Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.blue.shade100,
                      child: Icon(
                        Icons.location_pin,
                        color: Colors.blue.shade600,
                      ),
                    ),
                    SizedBox(width: 16),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          currentLabels['currentLocation']!,
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        SizedBox(height: 4),
                        Text(
                          currentLocation,
                          style: TextStyle(color: Colors.grey[600]),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // Action Buttons Grid
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                ElevatedButton.icon(
                  onPressed: handleSOSClick,
                  icon: Icon(Icons.call),
                  label: Text(currentLabels['sosAlert']!),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red[600],
                    minimumSize: Size(160, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => VoiceSOSScreen(
                          userData: widget.userData,
                          onBack: () {},
                          addSafetyEvent: (SafetyEvent event) =>
                              safetyEventManager.addEvent(
                                event,
                                message: event.message,
                                type: event.type,
                              ),
                          onNavigate: (String screen) {},
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.mic),
                  label: Text(currentLabels['voiceSOS']!),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple[600],
                    minimumSize: Size(160, 60),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            LiveLocationScreen(userData: widget.userData),
                      ),
                    );
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //     builder: (_) => GeoAlertMapScreen(
                    //       userData: widget.userData,
                    //       onNavigate: (screen) {
                    //         // can handle navigation here if needed
                    //       },
                    //     ),
                    //   ),
                    // );
                  },
                  icon: Icon(Icons.navigation),
                  label: Text(currentLabels['liveLocation']!),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(160, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    side: BorderSide(color: Colors.blue.shade200, width: 2),
                    backgroundColor: Colors.blue.shade50,
                    foregroundColor: Colors.blue.shade700,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => SafeSpotsFinderScreen(
                          userData: widget.userData,
                          onNavigate: (String) {},
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.shield),
                  label: Text(currentLabels['findSafeSpots']!),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(160, 56),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    side: BorderSide(color: Colors.green.shade200, width: 2),
                    backgroundColor: Colors.green.shade50,
                    foregroundColor: Colors.green.shade700,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: handleGeoAlertClick,
                  icon: Icon(Icons.warning_amber_outlined),
                  label: Text(currentLabels['geoAlerts']!),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(100, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    side: BorderSide(color: Colors.orange.shade200, width: 2),
                    backgroundColor: Colors.orange.shade50,
                    foregroundColor: Colors.orange.shade700,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => IncidentReportingScreen(
                          userData: widget.userData,
                          onNavigate: (screen) {},
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.article),
                  label: Text(currentLabels['reportIncident']!),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(100, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    side: BorderSide(color: Colors.purple.shade200, width: 2),
                    backgroundColor: Colors.purple.shade50,
                    foregroundColor: Colors.purple.shade700,
                  ),
                ),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ProfileScreen(
                          userData: widget.userData,
                          travelBuddy: widget.travelBuddy,
                          setTravelBuddy: (TravelBuddy? value) {},
                        ),
                      ),
                    );
                  },
                  icon: Icon(Icons.person),
                  label: Text(currentLabels['viewProfile']!),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(100, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    side: BorderSide(color: Colors.green.shade200, width: 2),
                    backgroundColor: Colors.green.shade50,
                    foregroundColor: Colors.green.shade700,
                  ),
                ),
              ],
            ),

            SizedBox(height: 24),

            // Community Safety Ratings Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Community Safety Ratings',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 16),
                    ...communityRatings.map((rating) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 12),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  rating['area'],
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  rating['comment'],
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 16),
                                SizedBox(width: 4),
                                Text(
                                  rating['rating'].toString(),
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Emergency Contacts Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentLabels['emergencyContacts']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 16),
                    ...emergencyContacts.map((contact) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 12),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.grey.shade50,
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  contact['name']!,
                                  style: TextStyle(fontWeight: FontWeight.w600),
                                ),
                                Text(
                                  contact['type']!,
                                  style: TextStyle(color: Colors.grey.shade600),
                                ),
                              ],
                            ),
                            ElevatedButton.icon(
                              onPressed: () =>
                                  handleEmergencyContactCall(contact['name']!),
                              icon: Icon(Icons.phone),
                              label: Text(contact['number']!),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.blue.shade600,
                                // minimumSize: Size(80, 40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // Safety Tips & Alerts Card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      currentLabels['safetyTips']!,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 16),
                    ...safetyTips.map((tip) {
                      return Container(
                        margin: EdgeInsets.only(bottom: 12),
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.yellow.shade50,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: Colors.yellow.shade200),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 8,
                              height: 8,
                              decoration: BoxDecoration(
                                color: Colors.yellow.shade700,
                                shape: BoxShape.circle,
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                tip,
                                style: TextStyle(color: Colors.yellow.shade800),
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),

            SizedBox(height: 24),

            // End Tour Button
            ElevatedButton.icon(
              onPressed: () => setState(() => showEndTourAlert = true),
              icon: Icon(Icons.logout),
              label: Text(currentLabels['endTour']!),
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                backgroundColor: Colors.grey.shade200,
                foregroundColor: Colors.black87,
              ),
            ),
          ],
        ),
      ),
      // Floating Chatbot Button
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => ChatbotScreen()),
          );
        },
        backgroundColor: Colors.blue.shade600,
        child: Icon(Icons.chat_bubble_outline),
      ),
      // Alert dialogs
      persistentFooterButtons: [
        if (showSOSAlert)
          _buildAlertDialog(
            title: '🚨 SOS Alert Sent!',
            description:
                'Your emergency alert has been sent to local authorities and your emergency contacts. Help is on the way.',
            onConfirm: () => setState(() => showSOSAlert = false),
            confirmText: 'Okay',
            confirmColor: Colors.red,
          ),
        if (showLocationSharedAlert)
          _buildAlertDialog(
            title: '📍 Location Shared!',
            description:
                'Your location has been shared with the nearest Police Station and Tourism Authority.',
            onConfirm: () => setState(() => showLocationSharedAlert = false),
            confirmText: 'Close',
            confirmColor: Colors.blue,
          ),
        if (showEmergencyContactAlert)
          _buildAlertDialog(
            title: 'Calling Emergency Contact...',
            description: 'Connecting you to emergency services.',
            onConfirm: () => setState(() => showEmergencyContactAlert = false),
            confirmText: 'Close',
            confirmColor: Colors.blue,
          ),
        if (showEndTourAlert)
          _buildAlertDialog(
            title: 'End Tour',
            description:
                'This will revoke your Digital ID and end your current tour. Are you sure?',
            onConfirm: () {
              setState(() => showEndTourAlert = false);
              Future.delayed(Duration(milliseconds: 500), () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) =>
                        TourEndSummaryScreen(userData: widget.userData),
                  ),
                );
              });
            },
            confirmText: 'Yes, End Tour',
            confirmColor: Colors.red,
          ),
      ],
    );
  }

  Widget _buildAlertDialog({
    required String title,
    required String description,
    required VoidCallback onConfirm,
    required String confirmText,
    required Color confirmColor,
  }) {
    return AlertDialog(
      title: Text(
        title,
        textAlign: TextAlign.center,
        style: TextStyle(color: confirmColor),
      ),
      content: Text(description, textAlign: TextAlign.center),
      actions: [
        Center(
          child: ElevatedButton(
            onPressed: onConfirm,
            style: ElevatedButton.styleFrom(
              backgroundColor: confirmColor,
              minimumSize: Size(120, 44),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: Text(confirmText),
          ),
        ),
      ],
    );
  }
}
