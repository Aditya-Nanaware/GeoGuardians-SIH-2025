import 'package:flutter/material.dart';

class SafeSpot {
  final String id;
  final String name;
  final String type; // police, hospital, embassy, tourist-center
  final String distance;
  final String walkTime;
  final double rating;
  final bool isOpen;
  final String phone;
  final String address;
  final List<String> services;

  SafeSpot({
    required this.id,
    required this.name,
    required this.type,
    required this.distance,
    required this.walkTime,
    required this.rating,
    required this.isOpen,
    required this.phone,
    required this.address,
    required this.services,
  });
}

class SafeSpotsFinderScreen extends StatefulWidget {
  final Function(String) onNavigate;
  final dynamic userData; // Replace with your UserData model

  const SafeSpotsFinderScreen({
    Key? key,
    required this.onNavigate,
    this.userData,
  }) : super(key: key);

  @override
  _SafeSpotsFinderScreenState createState() => _SafeSpotsFinderScreenState();
}

class _SafeSpotsFinderScreenState extends State<SafeSpotsFinderScreen> {
  String selectedFilter = 'all';
  String? showingDirectionsSpotId;

  final List<SafeSpot> safeSpots = [
    SafeSpot(
      id: '1',
      name: 'Central Police Station',
      type: 'police',
      distance: '2.5 km',
      walkTime: '8 min',
      rating: 4.5,
      isOpen: true,
      phone: '112',
      address: 'Chandni Chowk, Old Delhi',
      services: ['Emergency Response', '24/7 Available', 'Tourist Assistance'],
    ),
    SafeSpot(
      id: '2',
      name: 'All India Institute of Medical Sciences',
      type: 'hospital',
      distance: '3.2 km',
      walkTime: '12 min',
      rating: 4.8,
      isOpen: true,
      phone: '102',
      address: 'Ansari Nagar, New Delhi',
      services: ['Emergency Care', 'Ambulance', 'Pharmacy'],
    ),
    SafeSpot(
      id: '3',
      name: 'Tourist Information Center',
      type: 'tourist-center',
      distance: '1.8 km',
      walkTime: '6 min',
      rating: 4.2,
      isOpen: true,
      phone: '1363',
      address: 'Connaught Place, New Delhi',
      services: ['Information', 'Complaint Registration', 'Local Assistance'],
    ),
    SafeSpot(
      id: '4',
      name: 'US Embassy Consular Section',
      type: 'embassy',
      distance: '5.1 km',
      walkTime: '18 min',
      rating: 4.0,
      isOpen: false,
      phone: '+91-11-2419-8000',
      address: 'Chanakyapuri, New Delhi',
      services: [
        'Citizen Services',
        'Emergency Assistance',
        'Document Services',
      ],
    ),
    SafeSpot(
      id: '5',
      name: 'Ram Manohar Lohia Hospital',
      type: 'hospital',
      distance: '4.3 km',
      walkTime: '15 min',
      rating: 4.1,
      isOpen: true,
      phone: '102',
      address: 'Baba Khar Singh Marg, New Delhi',
      services: ['24/7 Emergency', 'Trauma Care', 'International Desk'],
    ),
  ];

  final Map<String, IconData> typeIcons = {
    'police': Icons.security,
    'hospital': Icons.local_hospital,
    'embassy': Icons.apartment,
    'tourist-center': Icons.info,
  };

  final Map<String, Color> typeColors = {
    'police': Colors.blue,
    'hospital': Colors.red,
    'embassy': Colors.green,
    'tourist-center': Colors.orange,
  };

  List<SafeSpot> get filteredSpots {
    if (selectedFilter == 'all') return safeSpots;
    return safeSpots.where((s) => s.type == selectedFilter).toList();
  }

  Widget buildFilterChip(String key, String label, int count) {
    final selected = selectedFilter == key;
    final colors = selected ? Colors.blue : Colors.grey;

    return ChoiceChip(
      label: Text('$label ($count)'),
      selected: selected,
      onSelected: (_) {
        setState(() {
          selectedFilter = key;
          showingDirectionsSpotId = null;
        });
      },
      selectedColor: Colors.blue[100],
      backgroundColor: Colors.grey[200],
      labelStyle: TextStyle(color: selected ? Colors.blue : Colors.grey[700]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: BackButton(onPressed: () => Navigator.pop(context)),
        title: Text('Nearby Safe Spots'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // Current Location Info
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    CircleAvatar(
                      radius: 24,
                      backgroundColor: Colors.blue[100],
                      child: Icon(Icons.place, color: Colors.blue[700]),
                    ),
                    SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'You are at Red Fort, Delhi',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Finding safe spots within 10 km radius',
                            style: TextStyle(color: Colors.grey[600]),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),

            // Map preview
            Card(
              child: Stack(
                children: [
                  SizedBox(
                    height: 200,
                    width: double.infinity,
                    child: Image.network(
                      'https://images.unsplash.com/photo-1477959858617-67f85cf4f1df?w=400&h=200',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Positioned.fill(
                    child: Container(
                      alignment: Alignment.center,
                      color: Colors.black26,
                      child: Container(
                        color: Colors.white70,
                        padding: EdgeInsets.all(12),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('Interactive Map View'),
                            Text(
                              'Showing ${filteredSpots.length} safe spots nearby',
                              style: TextStyle(color: Colors.grey[700]),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Filters
            SizedBox(
              height: 40,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  buildFilterChip('all', 'All Spots', safeSpots.length),
                  buildFilterChip(
                    'police',
                    'Police',
                    safeSpots.where((s) => s.type == 'police').length,
                  ),
                  buildFilterChip(
                    'hospital',
                    'Medical',
                    safeSpots.where((s) => s.type == 'hospital').length,
                  ),
                  buildFilterChip(
                    'tourist-center',
                    'Tourist Help',
                    safeSpots.where((s) => s.type == 'tourist-center').length,
                  ),
                  buildFilterChip(
                    'embassy',
                    'Embassy',
                    safeSpots.where((s) => s.type == 'embassy').length,
                  ),
                ],
              ),
            ),
            SizedBox(height: 16),

            // Safe spots list
            ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemCount: filteredSpots.length,
              separatorBuilder: (_, __) => SizedBox(height: 12),
              itemBuilder: (context, index) {
                final spot = filteredSpots[index];
                final spotTypeColor = typeColors[spot.type] ?? Colors.grey;
                final spotIcon = typeIcons[spot.type] ?? Icons.place;
                return Card(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Header with icon, name, open status
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CircleAvatar(
                              backgroundColor: spotTypeColor.withOpacity(0.1),
                              child: Icon(spotIcon, color: spotTypeColor),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    spot.name,
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 4),
                                  Text(
                                    spot.address,
                                    style: TextStyle(color: Colors.grey[600]),
                                  ),
                                  SizedBox(height: 4),
                                  Row(
                                    children: [
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: spotTypeColor.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          spot.type
                                              .replaceAll('-', ' ')
                                              .toUpperCase(),
                                          style: TextStyle(
                                            color: spotTypeColor,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                      SizedBox(width: 8),
                                      Container(
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: spot.isOpen
                                              ? Colors.green.withOpacity(0.2)
                                              : Colors.red.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(
                                            12,
                                          ),
                                        ),
                                        child: Text(
                                          spot.isOpen ? 'OPEN' : 'CLOSED',
                                          style: TextStyle(
                                            color: spot.isOpen
                                                ? Colors.green
                                                : Colors.red,
                                            fontWeight: FontWeight.bold,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        // Stats row
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [
                            Column(
                              children: [
                                Text(
                                  'Distance',
                                  style: TextStyle(color: Colors.grey),
                                ),
                                Text(
                                  spot.distance,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  'Walk Time',
                                  style: TextStyle(color: Colors.grey),
                                ),
                                Text(
                                  spot.walkTime,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                              ],
                            ),
                            Column(
                              children: [
                                Text(
                                  'Rating',
                                  style: TextStyle(color: Colors.grey),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.star,
                                      size: 16,
                                      color: Colors.amber,
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      spot.rating.toString(),
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 12),
                        // Services
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: spot.services
                              .map(
                                (service) => Chip(
                                  label: Text(
                                    service,
                                    style: TextStyle(fontSize: 12),
                                  ),
                                ),
                              )
                              .toList(),
                        ),
                        SizedBox(height: 12),
                        // Actions
                        Row(
                          children: [
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  // TODO: Show directions
                                  setState(() {
                                    showingDirectionsSpotId =
                                        showingDirectionsSpotId == spot.id
                                        ? null
                                        : spot.id;
                                  });
                                },
                                icon: Icon(Icons.navigation),
                                label: Text('Directions'),
                              ),
                            ),
                            SizedBox(width: 12),
                            Expanded(
                              child: OutlinedButton.icon(
                                onPressed: () {
                                  // TODO: Initiate call
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(
                                      content: Text('Calling ${spot.phone}'),
                                    ),
                                  );
                                },
                                icon: Icon(Icons.phone),
                                label: Text('Call'),
                              ),
                            ),
                          ],
                        ),
                        if (showingDirectionsSpotId == spot.id)
                          Padding(
                            padding: const EdgeInsets.only(top: 12),
                            child: Container(
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.blue[50],
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Directions to ${spot.name}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                      color: Colors.blue[700],
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    '1. Head southeast on Red Fort Road toward Netaji Subhash Marg',
                                  ),
                                  Text(
                                    '2. Turn right onto Netaji Subhash Marg',
                                  ),
                                  Text(
                                    '3. Continue for ${spot.distance} until you reach ${spot.name}',
                                  ),
                                  SizedBox(height: 8),
                                  Text(
                                    'Estimated walking time: ${spot.walkTime}',
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  SizedBox(height: 8),
                                  Align(
                                    alignment: Alignment.centerRight,
                                    child: TextButton(
                                      onPressed: () {
                                        setState(() {
                                          showingDirectionsSpotId = null;
                                        });
                                      },
                                      child: Text('Close Directions'),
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
              },
            ),

            SizedBox(height: 16),

            // Emergency Quick Actions
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(Icons.phone),
                        SizedBox(width: 8),
                        Text(
                          'Emergency Quick Actions',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Calling Emergency Services (112)'),
                          ),
                        );
                      },
                      icon: Icon(Icons.phone),
                      label: Text('Call Emergency Services'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                      ),
                    ),
                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    'Calling Tourist Helpline (1363)',
                                  ),
                                ),
                              );
                            },
                            child: Text('Tourist Helpline'),
                          ),
                        ),
                        SizedBox(width: 12),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {
                              widget.onNavigate('live-location');
                            },
                            child: Text('Share Location'),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
