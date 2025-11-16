import 'package:flutter/material.dart';

class IncidentReportingScreen extends StatefulWidget {
  final dynamic userData; // Use your UserData model type if imported
  final void Function(String screen) onNavigate;

  const IncidentReportingScreen({
    super.key,
    required this.userData,
    required this.onNavigate,
  });

  @override
  _IncidentReportingScreenState createState() =>
      _IncidentReportingScreenState();
}

class _IncidentReportingScreenState extends State<IncidentReportingScreen> {
  final List<String> incidentTypes = [
    'Theft',
    'Accident',
    'Harassment',
    'Lost Item',
    'Medical Emergency',
    'Fraud/Scam',
    'Transportation Issue',
    'Accommodation Problem',
    'Other',
  ];

  String? selectedIncidentType;
  String description = '';
  bool showSuccess = false;

  void handleSubmit() {
    if (selectedIncidentType != null && description.isNotEmpty) {
      setState(() {
        showSuccess = true;
      });
      Future.delayed(Duration(seconds: 2), () {
        setState(() {
          showSuccess = false;
        });
        widget.onNavigate('dashboard');
      });
    } else {
      // Optionally show validation error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Please select incident type and enter description'),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    if (showSuccess) {
      return Scaffold(
        backgroundColor: Colors.grey.shade100,
        body: Center(
          child: Card(
            margin: EdgeInsets.symmetric(horizontal: 24),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Container(
                    width: 64,
                    height: 64,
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
                  SizedBox(height: 16),
                  Text(
                    'Incident Report Sent Successfully',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Your report has been received and will be reviewed by our support team.',
                    style: TextStyle(color: Colors.grey.shade600),
                    textAlign: TextAlign.center,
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
        title: Text('Report Incident'),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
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
                padding: EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Incident Details',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Please provide details about the incident you\'d like to report.',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      decoration: InputDecoration(
                        labelText: 'Incident Type',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      value: selectedIncidentType,
                      items: incidentTypes
                          .map(
                            (type) => DropdownMenuItem(
                              value: type,
                              child: Text(type),
                            ),
                          )
                          .toList(),
                      onChanged: (val) {
                        setState(() {
                          selectedIncidentType = val;
                        });
                      },
                      validator: (val) => val == null || val.isEmpty
                          ? 'Please select incident type'
                          : null,
                    ),
                    SizedBox(height: 16),
                    TextFormField(
                      maxLines: 4,
                      decoration: InputDecoration(
                        labelText: 'Description',
                        hintText: 'Please describe the incident in detail...',
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        filled: true,
                        fillColor: Colors.grey.shade50,
                      ),
                      onChanged: (val) => setState(() => description = val),
                    ),
                    SizedBox(height: 16),
                    // Photo upload placeholder
                    InkWell(
                      onTap: () {
                        // handle photo upload (not implemented here)
                      },
                      child: Container(
                        width: double.infinity,
                        height: 120,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Colors.grey.shade300,
                            width: 2,
                            style: BorderStyle.solid,
                          ),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.upload_file_outlined,
                              size: 48,
                              color: Colors.grey.shade400,
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Click to upload or drag and drop',
                              style: TextStyle(color: Colors.grey.shade500),
                            ),
                            Text(
                              'PNG, JPG up to 10MB',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade400,
                              ),
                            ),
                          ],
                        ),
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
              color: Colors.red.shade50,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Emergency?',
                      style: TextStyle(
                        color: Colors.red.shade800,
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'If this is an emergency, please call local emergency services immediately.',
                      style: TextStyle(color: Colors.red.shade700),
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Emergency Hotline: 112',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      'Tourist Helpline: 1363',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 24),
            ElevatedButton(
              onPressed: selectedIncidentType == null || description.isEmpty
                  ? null
                  : handleSubmit,
              style: ElevatedButton.styleFrom(
                minimumSize: Size(double.infinity, 48),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: Text('Submit Report'),
            ),
          ],
        ),
      ),
    );
  }
}
