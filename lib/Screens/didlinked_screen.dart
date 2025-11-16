import 'package:flutter/material.dart';
import 'package:geoguardians/Manager/safety_event_manager.dart';
import 'package:geoguardians/Model/safety_events.dart';
import 'package:geoguardians/Model/user_data.dart';
import 'package:geoguardians/Screens/dashboard_screen.dart';
import 'package:provider/provider.dart';

class DIDLinkedScreen extends StatefulWidget {
  final UserData userData;
  final void Function(SafetyEvent) addSafetyEvent;

  const DIDLinkedScreen({
    Key? key,
    required this.userData,
    required this.addSafetyEvent,
  }) : super(key: key);

  @override
  _DIDLinkedScreenState createState() => _DIDLinkedScreenState();
}

class _DIDLinkedScreenState extends State<DIDLinkedScreen> {
  final List<Map<String, String>> emergencyContacts = [
    {
      'name': 'John Smith',
      'relation': 'Emergency Contact',
      'phone': '+1-555-0123',
    },
    {
      'name': 'Tourist Helpline',
      'relation': 'Official Support',
      'phone': '1363',
    },
  ];

  final String did = "did:web:tourist-id:user:123456789";

  @override
  void initState() {
    final safetyEventManager = Provider.of<SafetyEventManager>(
      context,
      listen: false,
    );

    super.initState();
    // Add initial DID creation event once on mount
    safetyEventManager.addEvent(
      SafetyEvent(
        type: 'did-created',
        message:
            'Digital Identity successfully created and linked to mobile wallet',
        id: '',
        timestamp: DateTime.now(),
        hash: '',
      ),
      type: '',
      message: '',
    );
  }

  void _handleProceed() {
    final safetyEventManager = Provider.of<SafetyEventManager>(
      context,
      listen: false,
    );

    // Navigator.pushReplacementNamed(context, '/dashboard');
    // Or
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => DashboardScreen(
          userData: widget.userData,
          addSafetyEvent: (SafetyEvent event) =>
              safetyEventManager.addEvent(event, type: '', message: ''),
        ),
      ),
    );
  }

  Widget _buildCard({required Widget child, EdgeInsetsGeometry? padding}) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      elevation: 2,
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(padding: padding ?? EdgeInsets.all(16), child: child),
    );
  }

  Widget _buildProfileSection() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Tourist Profile',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 12),
          Row(
            children: [
              CircleAvatar(
                radius: 32,
                backgroundImage: NetworkImage(
                  'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=64&h=64&fit=crop&crop=face',
                ),
                backgroundColor: Colors.grey.shade200,
              ),
              SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.userData.name.isNotEmpty
                          ? widget.userData.name
                          : "John Doe",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      widget.userData.passportNumber.isNotEmpty
                          ? widget.userData.passportNumber
                          : "A12345678",
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    SizedBox(height: 4),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade100,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.shield,
                            size: 14,
                            color: Colors.blue.shade700,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Verified Tourist',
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
          SizedBox(height: 16),
          Row(
            children: [
              Icon(Icons.location_on, color: Colors.blue.shade600),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Trip Itinerary',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      widget.userData.itinerary.isNotEmpty
                          ? widget.userData.itinerary
                          : "Delhi → Agra → Jaipur",
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Row(
            children: [
              Icon(Icons.calendar_today, color: Colors.green.shade600),
              SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Duration & Arrival',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    Text(
                      '${widget.userData.duration.isNotEmpty ? widget.userData.duration : "7 days"} • ${widget.userData.arrivalDate.isNotEmpty ? widget.userData.arrivalDate : "Dec 10, 2024"}',
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDIDSection() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Digital Identity (DID)',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 12),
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
                  'Your Decentralized Identity:',
                  style: TextStyle(color: Colors.blue.shade800),
                ),
                SizedBox(height: 8),
                SelectableText(
                  did,
                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: 'monospace',
                    backgroundColor: Colors.white,
                    color: Colors.blue.shade900,
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  'This unique identifier is stored securely on the blockchain and cannot be duplicated or forged.',
                  style: TextStyle(color: Colors.blue.shade600, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmergencyContacts() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Emergency Contacts',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          SizedBox(height: 12),
          Column(
            children: emergencyContacts.map((contact) {
              return Container(
                margin: EdgeInsets.only(bottom: 8),
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade50,
                  borderRadius: BorderRadius.circular(12),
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
                          contact['relation']!,
                          style: TextStyle(color: Colors.grey.shade600),
                        ),
                      ],
                    ),
                    Text(
                      contact['phone']!,
                      style: TextStyle(color: Colors.blue.shade600),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildSecurityFeatures() {
    return _buildCard(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Security Features Enabled',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.green.shade800,
              fontSize: 16,
            ),
          ),
          SizedBox(height: 8),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                '✓ Blockchain-verified identity',
                style: TextStyle(color: Colors.green),
              ),
              Text(
                '✓ Real-time safety monitoring',
                style: TextStyle(color: Colors.green),
              ),
              Text(
                '✓ Emergency alert system',
                style: TextStyle(color: Colors.green),
              ),
              Text(
                '✓ Location-based safety alerts',
                style: TextStyle(color: Colors.green),
              ),
              Text(
                '✓ 24/7 tourist support access',
                style: TextStyle(color: Colors.green),
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Digital ID Linked'),
        backgroundColor: Colors.blue.shade600,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const SizedBox(height: 24),
            Center(
              child: Column(
                children: [
                  Container(
                    width: 80,
                    height: 80,
                    decoration: BoxDecoration(
                      color: Colors.green.shade100,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check_circle,
                      color: Colors.green.shade600,
                      size: 40,
                    ),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    'Digital ID Linked Successfully!',
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your tourist identity has been verified and linked to your mobile wallet.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.grey.shade700),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            _buildProfileSection(),
            _buildDIDSection(),
            _buildEmergencyContacts(),
            _buildSecurityFeatures(),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _handleProceed,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blue.shade600,
                minimumSize: Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: const Text(
                'Proceed to App',
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
