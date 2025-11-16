// import 'package:flutter/material.dart';
// import 'package:geoguardians/Model/travel_buddy.dart';
// import 'package:geoguardians/Model/user_data.dart';

// class ProfileScreen extends StatefulWidget {
//   final UserData userData;
//   final TravelBuddy? travelBuddy;
//   final void Function(TravelBuddy? buddy) setTravelBuddy;

//   const ProfileScreen({
//     Key? key,
//     required this.userData,
//     this.travelBuddy,
//     required this.setTravelBuddy,
//   }) : super(key: key);

//   @override
//   _ProfileScreenState createState() => _ProfileScreenState();
// }

// class _ProfileScreenState extends State<ProfileScreen> {
//   bool showUpdateDialog = false;
//   bool showAddBuddyDialog = false;

//   TravelBuddy newBuddy = TravelBuddy();

//   late Map<String, dynamic> profileData;

//   @override
//   void initState() {
//     super.initState();
//     profileData = {
//       'did': "did:web:tourist-id:user:123456789",
//       'photo':
//           "https://images.unsplash.com/photo-1507003211169-0a1dd722f?w=150&h=150&fit=crop&face",
//       'emergencyContacts': [
//         {
//           'name': "John Smith",
//           'relation': "Emergency Contact",
//           'phone': "+1-555-0123",
//         },
//         {
//           'name': "Tourist Helpline",
//           'relation': "Official Support",
//           'phone': "1363",
//         },
//       ],
//       'safetyScore': 82,
//       'activeSince': "Dec 10, 2024",
//       'totalDays': 5,
//     };
//   }

//   void addTravelBuddy() {
//     if (newBuddy.name.isNotEmpty && newBuddy.email.isNotEmpty) {
//       widget.setTravelBuddy(newBuddy);
//       setState(() {
//         showAddBuddyDialog = false;
//         newBuddy = TravelBuddy();
//       });
//     }
//   }

//   void removeTravelBuddy() {
//     widget.setTravelBuddy(null);
//   }

//   Widget buildUpdateDialog() {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => setState(() => showUpdateDialog = false),
//         ),
//         title: Text('Update Trip Info'),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Current Trip Details',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 8),
//                     Text(
//                       'Itinerary: ${widget.userData.itinerary.isNotEmpty ? widget.userData.itinerary : "Delhi → Agra → Jaipur"}',
//                     ),
//                     Text(
//                       'Duration: ${widget.userData.duration.isNotEmpty ? widget.userData.duration : "7 days"}',
//                     ),
//                     Text(
//                       'Arrival: ${widget.userData.arrivalDate.isNotEmpty ? widget.userData.arrivalDate : "Dec 10, 2024"}',
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 20),
//             ElevatedButton(
//               onPressed: () => setState(() => showUpdateDialog = false),
//               child: Text('Back to Profile'),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget buildAddBuddyDialog() {
//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => setState(() => showAddBuddyDialog = false),
//         ),
//         title: Text('Add Travel Buddy'),
//       ),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Travel Buddy System',
//                       style: TextStyle(
//                         fontWeight: FontWeight.bold,
//                         fontSize: 18,
//                       ),
//                     ),
//                     SizedBox(height: 8),
//                     Text(
//                       'Add a travel companion who will receive emergency alerts if you trigger SOS.',
//                       style: TextStyle(color: Colors.grey[700]),
//                     ),
//                     SizedBox(height: 16),
//                     // Info box
//                     Container(
//                       padding: EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: Colors.yellow[50],
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'How it works:',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.amber[800],
//                             ),
//                           ),
//                           SizedBox(height: 8),
//                           Text(
//                             '• Your buddy receives instant alerts if you trigger SOS',
//                           ),
//                           Text(
//                             '• They are notified when you enter restricted zones',
//                           ),
//                           Text('• Buddy can track your safety status'),
//                           Text('• Emergency contacts are auto-shared'),
//                         ],
//                       ),
//                     ),
//                     SizedBox(height: 20),
//                     // Name field
//                     TextField(
//                       decoration: InputDecoration(labelText: 'Name *'),
//                       onChanged: (val) => setState(() => newBuddy.name = val),
//                     ),
//                     TextField(
//                       decoration: InputDecoration(labelText: 'Email *'),
//                       onChanged: (val) => setState(() => newBuddy.email = val),
//                       keyboardType: TextInputType.emailAddress,
//                     ),
//                     TextField(
//                       decoration: InputDecoration(
//                         labelText: 'Phone (Optional)',
//                       ),
//                       onChanged: (val) => setState(() => newBuddy.phone = val),
//                       keyboardType: TextInputType.phone,
//                     ),
//                     SizedBox(height: 16),
//                     Row(
//                       children: [
//                         Expanded(
//                           child: ElevatedButton(
//                             onPressed:
//                                 (newBuddy.name.isNotEmpty &&
//                                     newBuddy.email.isNotEmpty)
//                                 ? addTravelBuddy
//                                 : null,
//                             child: Row(
//                               mainAxisAlignment: MainAxisAlignment.center,
//                               children: [
//                                 Icon(Icons.check),
//                                 SizedBox(width: 8),
//                                 Text('Add Buddy'),
//                               ],
//                             ),
//                           ),
//                         ),
//                         SizedBox(width: 16),
//                         OutlinedButton(
//                           onPressed: () =>
//                               setState(() => showAddBuddyDialog = false),
//                           child: Row(
//                             mainAxisAlignment: MainAxisAlignment.center,
//                             children: [
//                               Icon(Icons.close),
//                               SizedBox(width: 8),
//                               Text('Cancel'),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (showUpdateDialog) return buildUpdateDialog();
//     if (showAddBuddyDialog) return buildAddBuddyDialog();

//     return Scaffold(
//       appBar: AppBar(
//         leading: IconButton(
//           icon: Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//         title: Text('Digital ID Profile'),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             // Profile card
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   children: [
//                     Row(
//                       children: [
//                         CircleAvatar(
//                           radius: 40,
//                           backgroundImage: NetworkImage(profileData['photo']),
//                           backgroundColor: Colors.grey[200],
//                         ),
//                         SizedBox(width: 16),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 widget.userData.name,
//                                 style: TextStyle(
//                                   fontSize: 20,
//                                   fontWeight: FontWeight.bold,
//                                 ),
//                               ),
//                               Text(
//                                 widget.userData.passportNumber,
//                                 style: TextStyle(color: Colors.grey[600]),
//                               ),
//                               SizedBox(height: 8),
//                               Container(
//                                 decoration: BoxDecoration(
//                                   color: Colors.blue[100],
//                                   borderRadius: BorderRadius.circular(12),
//                                 ),
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: 10,
//                                   vertical: 6,
//                                 ),
//                                 child: Row(
//                                   mainAxisSize: MainAxisSize.min,
//                                   children: [
//                                     Icon(
//                                       Icons.shield,
//                                       color: Colors.blue[700],
//                                       size: 18,
//                                     ),
//                                     SizedBox(width: 6),
//                                     Text(
//                                       'Verified Tourist',
//                                       style: TextStyle(color: Colors.blue[700]),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 24),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                       children: [
//                         Column(
//                           children: [
//                             Text(
//                               '${profileData['safetyScore']}',
//                               style: TextStyle(
//                                 fontSize: 24,
//                                 color: Colors.green,
//                               ),
//                             ),
//                             Text('Safety Score'),
//                           ],
//                         ),
//                         Column(
//                           children: [
//                             Text(
//                               '${profileData['totalDays']}',
//                               style: TextStyle(fontSize: 24),
//                             ),
//                             Text('Days Active'),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 16),
//             // Travel buddy section
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: widget.travelBuddy != null
//                     ? Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               Text(
//                                 'Active Travel Buddy',
//                                 style: TextStyle(fontWeight: FontWeight.bold),
//                               ),
//                               Chip(
//                                 label: Text('Connected'),
//                                 backgroundColor: Colors.green[100],
//                                 labelStyle: TextStyle(color: Colors.green[800]),
//                               ),
//                             ],
//                           ),
//                           SizedBox(height: 12),
//                           Text('Name: ${widget.travelBuddy!.name}'),
//                           Text('Email: ${widget.travelBuddy!.email}'),
//                           if (widget.travelBuddy!.phone.isNotEmpty)
//                             Text('Phone: ${widget.travelBuddy!.phone}'),
//                           SizedBox(height: 12),
//                           ElevatedButton(
//                             onPressed: removeTravelBuddy,
//                             style: ElevatedButton.styleFrom(
//                               backgroundColor: Colors.red[300],
//                             ),
//                             child: Text('Remove Buddy'),
//                           ),
//                         ],
//                       )
//                     : Column(
//                         children: [
//                           Icon(Icons.group, size: 48, color: Colors.grey),
//                           SizedBox(height: 12),
//                           Text(
//                             'No travel buddy connected',
//                             style: TextStyle(color: Colors.grey),
//                           ),
//                           SizedBox(height: 12),
//                           ElevatedButton(
//                             onPressed: () =>
//                                 setState(() => showAddBuddyDialog = true),
//                             child: Row(
//                               mainAxisSize: MainAxisSize.min,
//                               children: [
//                                 Icon(Icons.add),
//                                 SizedBox(width: 8),
//                                 Text('Add Buddy'),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//               ),
//             ),
//             SizedBox(height: 16),
//             // Digital ID section
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Digital ID',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 8),
//                     Padding(
//                       padding: EdgeInsets.all(8),
//                       child: SelectableText(
//                         profileData['did'],
//                         style: TextStyle(
//                           fontSize: 12,
//                           fontFamily: 'monospace',
//                           backgroundColor: Colors.grey[200],
//                         ),
//                       ),
//                     ),
//                     SizedBox(height: 16),
//                     Row(
//                       children: [
//                         Icon(Icons.calendar_today, size: 20),
//                         SizedBox(width: 8),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text('Active Since'),
//                             Text(
//                               profileData['activeSince'],
//                               style: TextStyle(color: Colors.grey),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 12),
//                     Row(
//                       children: [
//                         Icon(Icons.location_on, size: 20),
//                         SizedBox(width: 8),
//                         Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Text('Trip Itinerary'),
//                             Text(
//                               widget.userData.itinerary.isNotEmpty
//                                   ? widget.userData.itinerary
//                                   : "Delhi → Agra → Jaipur",
//                               style: TextStyle(color: Colors.grey),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 16),
//             // Trip info section
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Trip Information',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     SizedBox(height: 8),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text('Duration'),
//                         Text(
//                           widget.userData.duration.isNotEmpty
//                               ? widget.userData.duration
//                               : "7 days",
//                         ),
//                       ],
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Text('Arrival Date'),
//                         Text(
//                           widget.userData.arrivalDate.isNotEmpty
//                               ? widget.userData.arrivalDate
//                               : "Dec 10, 2024",
//                         ),
//                       ],
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [Text('ID Type'), Text('Passport')],
//                     ),
//                     SizedBox(height: 16),
//                     ElevatedButton.icon(
//                       onPressed: () => setState(() => showUpdateDialog = true),
//                       icon: Icon(Icons.edit),
//                       label: Text('Update Trip Info'),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 16),
//             // Emergency contacts
//             Card(
//               shape: RoundedRectangleBorder(
//                 borderRadius: BorderRadius.circular(20),
//               ),
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text(
//                       'Emergency Contacts',
//                       style: TextStyle(fontWeight: FontWeight.bold),
//                     ),
//                     ...profileData['emergencyContacts'].map<Widget>((contact) {
//                       return Padding(
//                         padding: const EdgeInsets.symmetric(vertical: 8.0),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text(contact['name']),
//                                 Text(
//                                   contact['relation'],
//                                   style: TextStyle(color: Colors.grey),
//                                 ),
//                               ],
//                             ),
//                             Text(
//                               contact['phone'],
//                               style: TextStyle(color: Colors.blue),
//                             ),
//                           ],
//                         ),
//                       );
//                     }).toList(),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:geoguardians/Manager/safety_event_manager.dart';
import 'package:geoguardians/Model/travel_buddy.dart';
import 'package:geoguardians/Model/user_data.dart';
import 'package:geoguardians/Screens/safetylog_screen.dart';
import 'package:provider/provider.dart';

class ProfileScreen extends StatefulWidget {
  final UserData userData;
  final TravelBuddy? travelBuddy;
  final void Function(TravelBuddy? buddy) setTravelBuddy;

  const ProfileScreen({
    Key? key,
    required this.userData,
    this.travelBuddy,
    required this.setTravelBuddy,
  }) : super(key: key);

  @override
  _ProfileScreenState createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  bool showUpdateDialog = false;
  bool showAddBuddyDialog = false;

  TravelBuddy newBuddy = TravelBuddy();

  late Map<String, dynamic> profileData;

  @override
  void initState() {
    super.initState();
    profileData = {
      'did': "did:web:tourist-id:user:123456789",
      'photo':
          "https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=64&h=64&fit=crop&crop=face",
      'emergencyContacts': [
        {
          'name': "John Smith",
          'relation': "Emergency Contact",
          'phone': "+1-555-0123",
        },
        {
          'name': "Tourist Helpline",
          'relation': "Official Support",
          'phone': "1363",
        },
      ],
      'safetyScore': 82,
      'activeSince': "Dec 10, 2024",
      'totalDays': 5,
    };
  }

  void addTravelBuddy() {
    if (newBuddy.name.isNotEmpty && newBuddy.email.isNotEmpty) {
      widget.setTravelBuddy(newBuddy);
      setState(() {
        showAddBuddyDialog = false;
        newBuddy = TravelBuddy();
      });
    }
  }

  void removeTravelBuddy() {
    widget.setTravelBuddy(null);
  }

  Widget buildUpdateDialog() {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => setState(() => showUpdateDialog = false),
        ),
        title: Text('Update Trip Info'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Trip Details',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Itinerary: ${widget.userData.itinerary.isNotEmpty ? widget.userData.itinerary : "Delhi → Agra → Jaipur"}',
                    ),
                    Text(
                      'Duration: ${widget.userData.duration.isNotEmpty ? widget.userData.duration : "7 days"}',
                    ),
                    Text(
                      'Arrival: ${widget.userData.arrivalDate.isNotEmpty ? widget.userData.arrivalDate : "Dec 10, 2024"}',
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => setState(() => showUpdateDialog = false),
              child: Text('Back to Profile'),
            ),
          ],
        ),
      ),
    );
  }

  Widget buildAddBuddyDialog() {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => setState(() => showAddBuddyDialog = false),
        ),
        title: Text('Add Travel Buddy'),
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Travel Buddy System',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Add a travel companion who will receive emergency alerts if you trigger SOS.',
                      style: TextStyle(color: Colors.grey[700]),
                    ),
                    SizedBox(height: 16),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.yellow[50],
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'How it works:',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.amber[800],
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '• Your buddy receives instant alerts if you trigger SOS',
                          ),
                          Text(
                            '• They are notified when you enter restricted zones',
                          ),
                          Text('• Buddy can track your safety status'),
                          Text('• Emergency contacts are auto-shared'),
                        ],
                      ),
                    ),
                    SizedBox(height: 20),
                    // Name field
                    TextField(
                      decoration: InputDecoration(labelText: 'Name *'),
                      onChanged: (val) => setState(() => newBuddy.name = val),
                    ),
                    TextField(
                      decoration: InputDecoration(labelText: 'Email *'),
                      onChanged: (val) => setState(() => newBuddy.email = val),
                      keyboardType: TextInputType.emailAddress,
                    ),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Phone (Optional)',
                      ),
                      onChanged: (val) => setState(() => newBuddy.phone = val),
                      keyboardType: TextInputType.phone,
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Expanded(
                          child: ElevatedButton(
                            onPressed:
                                (newBuddy.name.isNotEmpty &&
                                    newBuddy.email.isNotEmpty)
                                ? addTravelBuddy
                                : null,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.check),
                                SizedBox(width: 8),
                                Text('Add Buddy'),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(width: 16),
                        OutlinedButton(
                          onPressed: () =>
                              setState(() => showAddBuddyDialog = false),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.close),
                              SizedBox(width: 8),
                              Text('Cancel'),
                            ],
                          ),
                        ),
                      ],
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

  Widget blockchainSafetyLogCard() {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.security, size: 24, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Blockchain Safety Log',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            SizedBox(height: 12),
            Container(
              decoration: BoxDecoration(
                color: Colors.blue[50],
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue[200]!),
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Immutable Safety Record',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      color: Colors.blue[800],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'All your safety events are cryptographically secured on the blockchain for tamper-proof verification.',
                    style: TextStyle(color: Colors.blue[700]),
                  ),
                  SizedBox(height: 8),
                  ElevatedButton(
                    onPressed: () {
                      // Navigate to Safety Log screen
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => SafetyLogScreen(
                            userData: widget.userData,
                            safetyEvents: Provider.of<SafetyEventManager>(
                              context,
                            ).events,
                            onNavigate: (String) {},
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      side: BorderSide(color: Colors.blue.shade300),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.security, color: Colors.blue.shade700),
                        SizedBox(width: 8),
                        Text(
                          'View Safety Log',
                          style: TextStyle(color: Colors.blue.shade700),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (showUpdateDialog) return buildUpdateDialog();
    if (showAddBuddyDialog) return buildAddBuddyDialog();

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text('Digital ID Profile'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            // Profile card
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 40,
                          backgroundImage: NetworkImage(profileData['photo']),
                          backgroundColor: Colors.grey[200],
                        ),
                        SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.userData.name,
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                widget.userData.passportNumber,
                                style: TextStyle(color: Colors.grey[600]),
                              ),
                              SizedBox(height: 8),
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.blue[100],
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                padding: EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.shield,
                                      color: Colors.blue[700],
                                      size: 18,
                                    ),
                                    SizedBox(width: 6),
                                    Text(
                                      'Verified Tourist',
                                      style: TextStyle(color: Colors.blue[700]),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 24),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text(
                              '${profileData['safetyScore']}',
                              style: TextStyle(
                                fontSize: 24,
                                color: Colors.green,
                              ),
                            ),
                            Text('Safety Score'),
                          ],
                        ),
                        Column(
                          children: [
                            Text(
                              '${profileData['totalDays']}',
                              style: TextStyle(fontSize: 24),
                            ),
                            Text('Days Active'),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // Travel buddy section
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: widget.travelBuddy != null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Active Travel Buddy',
                                style: TextStyle(fontWeight: FontWeight.bold),
                              ),
                              Chip(
                                label: Text('Connected'),
                                backgroundColor: Colors.green[100],
                                labelStyle: TextStyle(color: Colors.green[800]),
                              ),
                            ],
                          ),
                          SizedBox(height: 12),
                          Text('Name: ${widget.travelBuddy!.name}'),
                          Text('Email: ${widget.travelBuddy!.email}'),
                          if (widget.travelBuddy!.phone.isNotEmpty)
                            Text('Phone: ${widget.travelBuddy!.phone}'),
                          SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: removeTravelBuddy,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red[300],
                            ),
                            child: Text('Remove Buddy'),
                          ),
                        ],
                      )
                    : Column(
                        children: [
                          Icon(Icons.group, size: 48, color: Colors.grey),
                          SizedBox(height: 12),
                          Text(
                            'No travel buddy connected',
                            style: TextStyle(color: Colors.grey),
                          ),
                          SizedBox(height: 12),
                          ElevatedButton(
                            onPressed: () =>
                                setState(() => showAddBuddyDialog = true),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.add),
                                SizedBox(width: 8),
                                Text('Add Buddy'),
                              ],
                            ),
                          ),
                        ],
                      ),
              ),
            ),

            SizedBox(height: 16),

            // Digital ID section
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Digital ID',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Padding(
                      padding: EdgeInsets.all(8),
                      child: SelectableText(
                        profileData['did'],
                        style: TextStyle(
                          fontSize: 12,
                          fontFamily: 'monospace',
                          backgroundColor: Colors.grey[200],
                        ),
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.calendar_today, size: 20),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Active Since'),
                            Text(
                              profileData['activeSince'],
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                    SizedBox(height: 12),
                    Row(
                      children: [
                        Icon(Icons.location_on, size: 20),
                        SizedBox(width: 8),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Trip Itinerary'),
                            Text(
                              widget.userData.itinerary.isNotEmpty
                                  ? widget.userData.itinerary
                                  : "Delhi → Agra → Jaipur",
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // Trip info section
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Trip Information',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Duration'),
                        Text(
                          widget.userData.duration.isNotEmpty
                              ? widget.userData.duration
                              : "7 days",
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Arrival Date'),
                        Text(
                          widget.userData.arrivalDate.isNotEmpty
                              ? widget.userData.arrivalDate
                              : "Dec 10, 2024",
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [Text('ID Type'), Text('Passport')],
                    ),
                    SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () => setState(() => showUpdateDialog = true),
                      icon: Icon(Icons.edit),
                      label: Text('Update Trip Info'),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 16),

            // Emergency Contacts
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Emergency Contacts',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    ...profileData['emergencyContacts']
                        .map<Widget>(
                          (contact) => Padding(
                            padding: const EdgeInsets.symmetric(vertical: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(contact['name']),
                                    Text(
                                      contact['relation'],
                                      style: TextStyle(color: Colors.grey),
                                    ),
                                  ],
                                ),
                                Text(
                                  contact['phone'],
                                  style: TextStyle(color: Colors.blue),
                                ),
                              ],
                            ),
                          ),
                        )
                        .toList(),
                  ],
                ),
              ),
            ),

            // Blockchain Safety Log
            blockchainSafetyLogCard(),
          ],
        ),
      ),
    );
  }
}
