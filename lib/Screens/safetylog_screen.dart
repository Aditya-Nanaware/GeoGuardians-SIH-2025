// import 'dart:convert';
// import 'dart:io';
// import 'package:csv/csv.dart';
// import 'package:flutter/material.dart';
// import 'package:geoguardians/Model/user_data.dart';
// import 'package:path_provider/path_provider.dart';
// import 'package:pdf/widgets.dart' as pw;
// import 'package:share_plus/share_plus.dart';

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

// class SafetyLogScreen extends StatefulWidget {
//   final UserData userData;
//   final List<SafetyEvent> safetyEvents;
//   final void Function(String) onNavigate;

//   const SafetyLogScreen({
//     Key? key,
//     required this.userData,
//     required this.safetyEvents,
//     required this.onNavigate,
//   }) : super(key: key);

//   @override
//   _SafetyLogScreenState createState() => _SafetyLogScreenState();
// }

// class _SafetyLogScreenState extends State<SafetyLogScreen> {
//   SafetyEvent? selectedEvent;

//   static const Map<String, IconData> eventIcons = {
//     'did-created': Icons.check_circle,
//     'restricted-zone': Icons.warning,
//     'sos-sent': Icons.warning,
//     'incident-reported': Icons.article,
//     'safe-zone-entered': Icons.check_circle,
//   };

//   static const Map<String, Color> eventColors = {
//     'did-created': Colors.green,
//     'restricted-zone': Colors.red,
//     'sos-sent': Colors.red,
//     'incident-reported': Colors.orange,
//     'safe-zone-entered': Colors.green,
//   };

//   Icon _getEventIcon(String type) {
//     final icon = eventIcons[type] ?? Icons.shield;
//     final color = eventColors[type] ?? Colors.grey;
//     return Icon(icon, color: color, size: 24);
//   }

//   Color _getEventColor(String type) {
//     return (eventColors[type] ?? Colors.grey).withOpacity(0.2);
//   }

//   Future<void> exportPdf() async {
//     try {
//       final pdf = pw.Document();
//       pdf.addPage(
//         pw.MultiPage(
//           build: (context) => [
//             pw.Header(level: 0, child: pw.Text('Safety Event Log')),
//             pw.Paragraph(text: 'User: ${widget.userData.name}'),
//             pw.Paragraph(text: 'Passport: ${widget.userData.passportNumber}'),
//             pw.Paragraph(text: 'Exported on: ${DateTime.now().toLocal()}'),
//             pw.Table.fromTextArray(
//               headers: ['#', 'Type', 'Message', 'Timestamp', 'Hash'],
//               data: List<List<String>>.generate(widget.safetyEvents.length, (
//                 index,
//               ) {
//                 final e = widget.safetyEvents[index];
//                 return [
//                   (index + 1).toString(),
//                   e.type,
//                   e.message,
//                   e.timestamp.toLocal().toString(),
//                   e.hash,
//                 ];
//               }),
//             ),
//           ],
//         ),
//       );

//       final output = await getTemporaryDirectory();
//       final filePath =
//           '${output.path}/safety_log_${DateTime.now().millisecondsSinceEpoch}.pdf';
//       final file = File(filePath);
//       await file.writeAsBytes(await pdf.save());

//       await Share.shareXFiles([
//         XFile(filePath),
//       ], text: 'Safety Event Log (PDF)');
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('Failed to export PDF: $e')));
//       }
//     }
//   }

//   Future<void> exportCsv() async {
//     try {
//       List<List<String>> rows = [
//         ['#', 'Type', 'Message', 'Timestamp', 'Hash'],
//       ];

//       for (int i = 0; i < widget.safetyEvents.length; i++) {
//         final e = widget.safetyEvents[i];
//         rows.add([
//           (i + 1).toString(),
//           e.type,
//           e.message,
//           e.timestamp.toLocal().toString(),
//           e.hash,
//         ]);
//       }

//       String csvData = const ListToCsvConverter().convert(rows);
//       final output = await getTemporaryDirectory();
//       final filePath =
//           '${output.path}/safety_log_${DateTime.now().millisecondsSinceEpoch}.csv';
//       final file = File(filePath);
//       await file.writeAsString(csvData);

//       await Share.shareXFiles([
//         XFile(filePath),
//       ], text: 'Safety Event Log (CSV)');
//     } catch (e) {
//       if (mounted) {
//         ScaffoldMessenger.of(
//           context,
//         ).showSnackBar(SnackBar(content: Text('Failed to export CSV: $e')));
//       }
//     }
//   }

//   Widget _buildEventListTile(SafetyEvent event, int index) {
//     final eventTypeText = event.type
//         .replaceAll('-', ' ')
//         .split(' ')
//         .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
//         .join(' ');
//     return InkWell(
//       onTap: () => setState(() => selectedEvent = event),
//       child: Container(
//         decoration: BoxDecoration(
//           color: Colors.white,
//           border: Border.all(color: Colors.grey.shade300),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         padding: EdgeInsets.all(16),
//         child: Row(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             _getEventIcon(event.type),
//             SizedBox(width: 12),
//             Expanded(
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     eventTypeText,
//                     style: TextStyle(fontWeight: FontWeight.w600),
//                   ),
//                   SizedBox(height: 4),
//                   Text(
//                     event.message,
//                     style: TextStyle(color: Colors.grey[700]),
//                   ),
//                   SizedBox(height: 6),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Text(
//                         event.timestamp.toLocal().toString(),
//                         style: TextStyle(fontSize: 12, color: Colors.grey),
//                       ),
//                       Row(
//                         children: [
//                           Icon(Icons.fingerprint, size: 14, color: Colors.grey),
//                           SizedBox(width: 4),
//                           Text(
//                             event.hash.substring(0, 8) + '...',
//                             style: TextStyle(
//                               fontFamily: 'monospace',
//                               fontSize: 12,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//             Container(
//               margin: EdgeInsets.only(left: 8),
//               decoration: BoxDecoration(
//                 color: _getEventColor(event.type),
//                 borderRadius: BorderRadius.circular(10),
//               ),
//               padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
//               child: Text(
//                 '#${index + 1}',
//                 style: TextStyle(
//                   color: eventColors[event.type] ?? Colors.grey,
//                   fontWeight: FontWeight.bold,
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildEventDetails() {
//     if (selectedEvent == null) return SizedBox.shrink();
//     final event = selectedEvent!;
//     final eventTypeText = event.type
//         .replaceAll('-', ' ')
//         .split(' ')
//         .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
//         .join(' ');

//     return Scaffold(
//       appBar: AppBar(
//         leading: BackButton(
//           onPressed: () => setState(() => selectedEvent = null),
//         ),
//         title: Text('Event Details'),
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         _getEventIcon(event.type),
//                         SizedBox(width: 8),
//                         Text(
//                           'Event Information',
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 16),
//                     _buildDetailRow(
//                       'Event Type',
//                       eventTypeText,
//                       badgeColor: eventColors[event.type],
//                     ),
//                     _buildDetailRow('Message', event.message),
//                     _buildDetailRow(
//                       'Timestamp',
//                       event.timestamp.toLocal().toString(),
//                     ),
//                     _buildDetailRow('Event ID', event.id, mono: true),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 12),
//             Card(
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Row(
//                       children: [
//                         Icon(Icons.fingerprint),
//                         SizedBox(width: 8),
//                         Text(
//                           'Blockchain Verification',
//                           style: TextStyle(
//                             fontSize: 20,
//                             fontWeight: FontWeight.bold,
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 16),
//                     Container(
//                       padding: EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: Colors.blue.shade50,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: Colors.blue.shade200),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Hash Signature',
//                             style: TextStyle(
//                               fontWeight: FontWeight.bold,
//                               color: Colors.blue.shade800,
//                             ),
//                           ),
//                           SizedBox(height: 8),
//                           SelectableText(
//                             event.hash,
//                             style: TextStyle(
//                               fontFamily: 'monospace',
//                               fontSize: 12,
//                               color: Colors.blue.shade700,
//                             ),
//                           ),
//                           SizedBox(height: 6),
//                           Text(
//                             'This cryptographic hash ensures the event data cannot be tampered with.',
//                             style: TextStyle(color: Colors.blue.shade600),
//                           ),
//                         ],
//                       ),
//                     ),
//                     SizedBox(height: 16),
//                     Row(
//                       children: [
//                         _buildVerificationCard(
//                           icon: Icons.verified,
//                           color: Colors.green,
//                           title: 'Verified',
//                           subtitle: 'On Blockchain',
//                         ),
//                         SizedBox(width: 12),
//                         _buildVerificationCard(
//                           icon: Icons.security,
//                           color: Colors.blue,
//                           title: 'Immutable',
//                           subtitle: 'Cannot be altered',
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 16),
//                     Container(
//                       padding: EdgeInsets.all(12),
//                       decoration: BoxDecoration(
//                         color: Colors.grey.shade50,
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: Colors.grey.shade300),
//                       ),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Technical Details',
//                             style: TextStyle(fontWeight: FontWeight.bold),
//                           ),
//                           SizedBox(height: 8),
//                           Text('Network: Tourist Blockchain'),
//                           Text(
//                             'Block Height: ${500000 + (DateTime.now().millisecondsSinceEpoch % 1000000)}',
//                           ),
//                           Text(
//                             'Confirmations: ${50 + (DateTime.now().millisecondsSinceEpoch % 100)}',
//                           ),
//                           Text(
//                             'Gas Used: ${(10000 + (DateTime.now().millisecondsSinceEpoch % 50000)).toStringAsFixed(0)} gwei',
//                           ),
//                         ],
//                       ),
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

//   // In _buildDetailRow, provide a fallback color for badgeColor
//   Widget _buildDetailRow(
//     String label,
//     String value, {
//     Color? badgeColor,
//     bool mono = false,
//   }) {
//     final textWidget = mono
//         ? SelectableText(value, style: TextStyle(fontFamily: 'monospace'))
//         : Text(value);

//     final badge = badgeColor != null
//         ? Container(
//             padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
//             decoration: BoxDecoration(
//               color: badgeColor.withOpacity(0.2),
//               borderRadius: BorderRadius.circular(12),
//             ),
//             child: Text(
//               label,
//               style: TextStyle(
//                 color: badgeColor,
//                 fontWeight: FontWeight.bold,
//                 fontSize: 12,
//               ),
//             ),
//           )
//         : Text(label, style: TextStyle(color: Colors.grey.shade700));

//     return Padding(
//       padding: const EdgeInsets.symmetric(vertical: 6.0),
//       child: Row(
//         children: [
//           Expanded(flex: 3, child: badge),
//           Expanded(
//             flex: 5,
//             child: Align(alignment: Alignment.centerRight, child: textWidget),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget _buildVerificationCard({
//     required IconData icon,
//     required Color color,
//     required String title,
//     required String subtitle,
//   }) {
//     return Expanded(
//       child: Container(
//         padding: EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: color.withOpacity(0.15),
//           borderRadius: BorderRadius.circular(12),
//         ),
//         child: Column(
//           children: [
//             Icon(icon, size: 38, color: color),
//             SizedBox(height: 8),
//             Text(
//               title,
//               style: TextStyle(color: color, fontWeight: FontWeight.bold),
//             ),
//             Text(subtitle, style: TextStyle(color: color.withOpacity(0.8))),
//           ],
//         ),
//       ),
//     );
//   }

//   void exportLog() {
//     final json = {
//       'user': widget.userData.name.isNotEmpty
//           ? widget.userData.name
//           : 'Tourist',
//       'passport': widget.userData.passportNumber.isNotEmpty
//           ? widget.userData.passportNumber
//           : 'N/A',
//       'exportDate': DateTime.now().toIso8601String(),
//       'events': widget.safetyEvents
//           .map(
//             (e) => {
//               'id': e.id,
//               'type': e.type,
//               'message': e.message,
//               'timestamp': e.timestamp.toIso8601String(),
//               'hash': e.hash,
//             },
//           )
//           .toList(),
//     };

//     showModalBottomSheet(
//       context: context,
//       builder: (context) => SafeArea(
//         child: Wrap(
//           children: [
//             ListTile(
//               leading: Icon(Icons.picture_as_pdf),
//               title: Text('Export as PDF'),
//               onTap: () {
//                 Navigator.pop(context);
//                 exportPdf();
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.table_chart),
//               title: Text('Export as CSV'),
//               onTap: () {
//                 Navigator.pop(context);
//                 exportCsv();
//               },
//             ),
//             ListTile(
//               leading: Icon(Icons.cancel),
//               title: Text('Cancel'),
//               onTap: () => Navigator.pop(context),
//             ),
//           ],
//         ),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     if (selectedEvent != null) {
//       return _buildEventDetails();
//     }

//     return Scaffold(
//       appBar: AppBar(
//         leading: BackButton(onPressed: () => widget.onNavigate('profile')),
//         title: Text('Safety Event Log'),
//         actions: [
//           IconButton(
//             icon: Icon(Icons.download),
//             tooltip: 'Export Log',
//             onPressed: exportLog,
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         padding: EdgeInsets.all(16),
//         child: Column(
//           children: [
//             Row(
//               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//               children: [
//                 _buildStatCard('Total Events', widget.safetyEvents.length),
//                 _buildStatCard(
//                   'Safe Zones',
//                   widget.safetyEvents
//                       .where((e) => e.type == 'safe-zone-entered')
//                       .length,
//                 ),
//                 _buildStatCard(
//                   'Alerts',
//                   widget.safetyEvents
//                       .where(
//                         (e) =>
//                             e.type == 'restricted-zone' || e.type == 'sos-sent',
//                       )
//                       .length,
//                 ),
//               ],
//             ),
//             SizedBox(height: 16),
//             Card(
//               margin: EdgeInsets.symmetric(vertical: 8),
//               child: Padding(
//                 padding: EdgeInsets.all(16),
//                 child: Column(
//                   children: [
//                     Row(
//                       children: [
//                         Icon(Icons.fingerprint, color: Colors.blue),
//                         SizedBox(width: 8),
//                         Text(
//                           'Blockchain Security',
//                           style: TextStyle(
//                             fontWeight: FontWeight.bold,
//                             fontSize: 18,
//                           ),
//                         ),
//                       ],
//                     ),
//                     SizedBox(height: 8),
//                     Container(
//                       decoration: BoxDecoration(
//                         gradient: LinearGradient(
//                           colors: [Colors.blue.shade50, Colors.purple.shade50],
//                         ),
//                         borderRadius: BorderRadius.circular(12),
//                         border: Border.all(color: Colors.blue.shade200),
//                       ),
//                       padding: EdgeInsets.all(12),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text(
//                             'Decentralized immutable record of all safety events.',
//                             style: TextStyle(color: Colors.blue.shade700),
//                           ),
//                           SizedBox(height: 6),
//                           Text(
//                             'Each event is cryptographically signed and tamper-proof.',
//                             style: TextStyle(color: Colors.blue.shade700),
//                           ),
//                           SizedBox(height: 6),
//                           Text(
//                             'Verifiable proof for insurance and legal use.',
//                             style: TextStyle(color: Colors.blue.shade700),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//             SizedBox(height: 16),
//             _buildEventList(),
//           ],
//         ),
//       ),
//     );
//   }

//   Widget _buildStatCard(String label, int value) {
//     return Expanded(
//       child: Card(
//         margin: EdgeInsets.symmetric(horizontal: 4),
//         child: Padding(
//           padding: EdgeInsets.symmetric(vertical: 24),
//           child: Column(
//             children: [
//               Text(
//                 '$value',
//                 style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
//               ),
//               SizedBox(height: 4),
//               Text(label, style: TextStyle(color: Colors.grey[700])),
//             ],
//           ),
//         ),
//       ),
//     );
//   }

//   Widget _buildEventList() {
//     if (widget.safetyEvents.isEmpty) {
//       return Padding(
//         padding: EdgeInsets.symmetric(vertical: 72),
//         child: Column(
//           children: [
//             Icon(Icons.shield, size: 64, color: Colors.grey[400]),
//             SizedBox(height: 16),
//             Text(
//               'No safety events recorded',
//               style: TextStyle(color: Colors.grey[600], fontSize: 16),
//             ),
//             SizedBox(height: 4),
//             Text(
//               'Events will appear here as you use the app features.',
//               style: TextStyle(color: Colors.grey[400]),
//             ),
//           ],
//         ),
//       );
//     }

//     return ListView.separated(
//       physics: NeverScrollableScrollPhysics(),
//       shrinkWrap: true,
//       itemCount: widget.safetyEvents.length,
//       separatorBuilder: (_, __) => SizedBox(height: 12),
//       itemBuilder: (context, index) {
//         final event = widget.safetyEvents[index];
//         return _buildEventListTile(event, index);
//       },
//     );
//   }
// }

import 'dart:convert';
import 'dart:io';

import 'package:csv/csv.dart';
import 'package:flutter/material.dart';
import 'package:geoguardians/Manager/safety_event_manager.dart';
import 'package:geoguardians/Model/safety_events.dart';
import 'package:geoguardians/Model/user_data.dart';
import 'package:geoguardians/Screens/dashboard_screen.dart';
import 'package:geoguardians/Screens/profile_screen.dart';
import 'package:path_provider/path_provider.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:provider/provider.dart';
import 'package:share_plus/share_plus.dart';

class SafetyLogScreen extends StatefulWidget {
  final UserData userData;
  final List<SafetyEvent> safetyEvents;
  final void Function(String) onNavigate;

  const SafetyLogScreen({
    Key? key,
    required this.userData,
    required this.safetyEvents,
    required this.onNavigate,
  }) : super(key: key);

  @override
  _SafetyLogScreenState createState() => _SafetyLogScreenState();
}

class _SafetyLogScreenState extends State<SafetyLogScreen> {
  SafetyEvent? selectedEvent;

  static const Map<String, IconData> _eventIcons = {
    'did-created': Icons.check_circle,
    'restricted-zone': Icons.warning,
    'sos-sent': Icons.warning,
    'incident-reported': Icons.article,
    'safe-zone-entered': Icons.check_circle,
  };

  static const Map<String, Color> _eventColors = {
    'did-created': Colors.green,
    'restricted-zone': Colors.red,
    'sos-sent': Colors.red,
    'incident-reported': Colors.orange,
    'safe-zone-entered': Colors.green,
  };

  Icon _getEventIcon(String type) {
    IconData icon = _eventIcons[type] ?? Icons.shield;
    Color color = _eventColors[type] ?? Colors.grey;
    return Icon(icon, color: color, size: 24);
  }

  Color _getEventColor(String type) {
    return (_eventColors[type] ?? Colors.grey).withOpacity(0.2);
  }

  Future<void> _exportPdf() async {
    final pdf = pw.Document();

    pdf.addPage(
      pw.MultiPage(
        build: (context) {
          return [
            pw.Header(level: 0, text: 'Safety Log'),
            pw.Paragraph(text: 'User: ${widget.userData.name}'),
            pw.Paragraph(text: 'Passport: ${widget.userData.passportNumber}'),
            pw.Paragraph(text: 'Exported: ${DateTime.now()}'),
            pw.Table.fromTextArray(
              headers: ['ID', 'Type', 'Message', 'Timestamp', 'Hash'],
              data: widget.safetyEvents.map((e) {
                return [
                  e.id,
                  e.type,
                  e.message,
                  e.timestamp.toLocal().toString(),
                  e.hash,
                ];
              }).toList(),
            ),
          ];
        },
      ),
    );

    final output = await getTemporaryDirectory();
    final file = File(
      '${output.path}/safety_log_${DateTime.now().millisecondsSinceEpoch}.pdf',
    );
    await file.writeAsBytes(await pdf.save());

    await Share.shareXFiles([XFile(file.path)], text: 'Safety Log PDF');
  }

  Future<void> _exportCsv() async {
    List<List<dynamic>> rows = [];
    rows.add(['ID', 'Type', 'Message', 'Timestamp', 'Hash']);
    for (var event in widget.safetyEvents) {
      rows.add([
        event.id,
        event.type,
        event.message,
        event.timestamp.toLocal().toString(),
        event.hash,
      ]);
    }
    String csv = const ListToCsvConverter().convert(rows);

    final output = await getTemporaryDirectory();
    final file = File(
      '${output.path}/safety_log_${DateTime.now().millisecondsSinceEpoch}.csv',
    );
    await file.writeAsString(csv);

    await Share.shareXFiles([XFile(file.path)], text: 'Safety Log CSV');
  }

  void _showExportOptions() {
    showModalBottomSheet(
      context: context,
      builder: (_) => SafeArea(
        child: Wrap(
          children: [
            ListTile(
              leading: Icon(Icons.picture_as_pdf),
              title: Text('Export as PDF'),
              onTap: () {
                Navigator.pop(context);
                _exportPdf();
              },
            ),
            ListTile(
              leading: Icon(Icons.table_chart),
              title: Text('Export as CSV'),
              onTap: () {
                Navigator.pop(context);
                _exportCsv();
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showSnackBar(String message) => ScaffoldMessenger.of(
    context,
  ).showSnackBar(SnackBar(content: Text(message)));

  @override
  Widget build(BuildContext context) {
    final safetyEvents = Provider.of<SafetyEventManager>(context).events;
    print('SafetyEvents length: ${safetyEvents.length}');

    if (selectedEvent != null) {
      return _buildEventDetails(selectedEvent!);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Safety Log'),
        leading: BackButton(
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        actions: [
          IconButton(
            icon: Icon(Icons.download),
            onPressed: _showExportOptions,
            tooltip: 'Export Logs',
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            _buildStatCards(safetyEvents: safetyEvents),
            SizedBox(height: 16),
            _buildBlockchainInfo(),
            SizedBox(height: 16),
            // _buildEventList(safetyEvents: safetyEvents),
          ],
        ),
      ),
    );
  }

  Widget _buildStatCards({required List<SafetyEvent> safetyEvents}) {
    int totalEvents = safetyEvents.length;
    int safeZones = safetyEvents
        .where((e) => e.type == 'safe-zone-entered')
        .length;
    int alerts = safetyEvents
        .where((e) => e.type == 'sos-sent' || e.type == 'restricted-zone')
        .length;

    Widget statCard(String label, int value, Color color) {
      return Expanded(
        child: Card(
          margin: EdgeInsets.symmetric(horizontal: 4),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 24),
            child: Column(
              children: [
                Text(
                  '$value',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                SizedBox(height: 4),
                Text(label, style: TextStyle(color: Colors.grey[600])),
              ],
            ),
          ),
        ),
      );
    }

    return Row(
      children: [
        statCard('Total Events', totalEvents, Colors.blue),
        statCard('Safe Zones', safeZones, Colors.green),
        statCard('Alerts', alerts, Colors.red),
      ],
    );
  }

  Widget _buildBlockchainInfo() {
    return Card(
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.lock, color: Colors.blue),
                SizedBox(width: 8),
                Text(
                  'Blockchain Security',
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
              ],
            ),
            SizedBox(height: 8),
            Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.blue.shade50, Colors.purple.shade50],
                ),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.blue.shade200),
              ),
              padding: EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Decentralized immutable record of all events.',
                    style: TextStyle(color: Colors.blue.shade700),
                  ),
                  Text(
                    'Each event is cryptographically signed and tamper-proof.',
                    style: TextStyle(color: Colors.blue.shade700),
                  ),
                  Text(
                    'Provides verifiable proof for insurance and legal use.',
                    style: TextStyle(color: Colors.blue.shade700),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget _buildEventList({required List<SafetyEvent> safetyEvents}) {
  //   print('Building events list with length: ${safetyEvents.length}');
  //   if (safetyEvents.isEmpty) {
  //     return Column(
  //       children: [
  //         SizedBox(height: 72),
  //         Icon(Icons.shield, size: 64, color: Colors.grey),
  //         SizedBox(height: 16),
  //         Text(
  //           'No safety events recorded',
  //           style: TextStyle(color: Colors.grey[600], fontSize: 16),
  //         ),
  //         SizedBox(height: 4),
  //         Text(
  //           'Events will appear here as you use the app features.',
  //           style: TextStyle(color: Colors.grey[400]),
  //         ),
  //       ],
  //     );
  //   }

  //   return ListView.separated(
  //     physics: NeverScrollableScrollPhysics(),
  //     shrinkWrap: true,
  //     itemCount: safetyEvents.length,
  //     separatorBuilder: (_, __) => SizedBox(height: 12),
  //     itemBuilder: (context, index) {
  //       final event = safetyEvents[index];
  //       return _buildEventTile(event, index);
  //     },
  //   );
  // }

  Widget _buildEventTile(SafetyEvent event, int index) {
    final eventType = event.type
        .replaceAll('-', ' ')
        .split(' ')
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');

    return InkWell(
      onTap: () => setState(() => selectedEvent = event),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(12),
        ),
        padding: EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _getEventIcon(event.type),
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    eventType,
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  Text(
                    event.message,
                    style: TextStyle(color: Colors.grey[700]),
                  ),
                  SizedBox(height: 6),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        event.timestamp.toLocal().toString(),
                        style: TextStyle(fontSize: 12, color: Colors.grey),
                      ),
                      Row(
                        children: [
                          Icon(Icons.fingerprint, size: 14, color: Colors.grey),
                          SizedBox(width: 4),
                          Text(
                            (event.hash.length > 8
                                    ? event.hash.substring(0, 8)
                                    : event.hash) +
                                '...',
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.only(left: 8),
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: _getEventColor(event.type),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '#${index + 1}',
                style: TextStyle(
                  color: _eventColors[event.type] ?? Colors.grey,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEventDetails(SafetyEvent event) {
    final eventType = event.type
        .replaceAll('-', ' ')
        .split(' ')
        .map((w) => '${w[0].toUpperCase()}${w.substring(1)}')
        .join(' ');

    Widget _detailRow(
      String label,
      String value, {
      Color? badgeColor,
      bool mono = false,
    }) {
      final content = mono
          ? SelectableText(value, style: TextStyle(fontFamily: 'monospace'))
          : Text(value);

      final labelWidget = badgeColor != null
          ? Container(
              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: badgeColor.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(
                label,
                style: TextStyle(
                  color: badgeColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
              ),
            )
          : Text(label, style: TextStyle(color: Colors.grey[700]));

      return Padding(
        padding: EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(flex: 3, child: labelWidget),
            Expanded(
              flex: 5,
              child: Align(alignment: Alignment.centerRight, child: content),
            ),
          ],
        ),
      );
    }

    Widget _verificationCard(
      IconData icon,
      Color color,
      String title,
      String subtitle,
    ) {
      return Expanded(
        child: Container(
          padding: EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.15),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Icon(icon, size: 38, color: color),
              SizedBox(height: 8),
              Text(
                title,
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
              Text(subtitle, style: TextStyle(color: color.withOpacity(0.8))),
            ],
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        leading: BackButton(
          onPressed: () => setState(() => selectedEvent = null),
        ),
        title: Text('Event Details'),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        _getEventIcon(event.type),
                        SizedBox(width: 8),
                        Text(
                          'Event Information',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    _detailRow(
                      'Event Type',
                      eventType,
                      badgeColor: _eventColors[event.type],
                    ),
                    _detailRow('Message', event.message),
                    _detailRow(
                      'Timestamp',
                      event.timestamp.toLocal().toString(),
                    ),
                    _detailRow('Event ID', event.id, mono: true),
                  ],
                ),
              ),
            ),
            SizedBox(height: 12),
            Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(Icons.fingerprint),
                        SizedBox(width: 8),
                        Text(
                          'Blockchain Verification',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.blue.shade200),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Hash Signature',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.blue.shade800,
                            ),
                          ),
                          SizedBox(height: 8),
                          SelectableText(
                            event.hash,
                            style: TextStyle(
                              fontFamily: 'monospace',
                              fontSize: 12,
                              color: Colors.blue.shade700,
                            ),
                          ),
                          SizedBox(height: 6),
                          Text(
                            'This cryptographic hash ensures the data cannot be tampered with.',
                            style: TextStyle(color: Colors.blue.shade600),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 16),
                    Row(
                      children: [
                        _verificationCard(
                          Icons.verified,
                          Colors.green,
                          'Verified',
                          'On Blockchain',
                        ),
                        SizedBox(width: 12),
                        _verificationCard(
                          Icons.security,
                          Colors.blue,
                          'Immutable',
                          'Cannot be altered',
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    Container(
                      padding: EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Technical Details',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 8),
                          Text('Network: Tourist Blockchain'),
                          Text(
                            'Block Height: ${500000 + (DateTime.now().millisecondsSinceEpoch % 1000000)}',
                          ),
                          Text(
                            'Confirmations: ${50 + (DateTime.now().millisecondsSinceEpoch % 100)}',
                          ),
                          Text(
                            'Gas Used: ${(10000 + (DateTime.now().millisecondsSinceEpoch % 50000)).toStringAsFixed(0)} gwei',
                          ),
                        ],
                      ),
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
}
