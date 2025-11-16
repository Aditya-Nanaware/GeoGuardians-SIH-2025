import 'package:flutter/material.dart';
import 'package:geoguardians/Model/user_data.dart';
import 'package:geoguardians/Screens/success_screen.dart';

class RegistrationScreen extends StatefulWidget {
  final UserData userData;

  const RegistrationScreen({Key? key, required this.userData})
    : super(key: key);

  @override
  _RegistrationScreenState createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _nameController;
  late TextEditingController _passportController;
  late TextEditingController _itineraryController;
  late TextEditingController _durationController;
  late TextEditingController _arrivalDateController;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(text: widget.userData.name);
    _passportController = TextEditingController(
      text: widget.userData.passportNumber,
    );
    _itineraryController = TextEditingController(
      text: widget.userData.itinerary,
    );
    _durationController = TextEditingController(text: widget.userData.duration);
    _arrivalDateController = TextEditingController(
      text: widget.userData.arrivalDate,
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _passportController.dispose();
    _itineraryController.dispose();
    _durationController.dispose();
    _arrivalDateController.dispose();
    super.dispose();
  }

  void _submit() {
    if (_formKey.currentState!.validate()) {
      // Update userData values
      widget.userData.name = _nameController.text;
      widget.userData.passportNumber = _passportController.text;
      widget.userData.itinerary = _itineraryController.text;
      widget.userData.duration = _durationController.text;
      widget.userData.arrivalDate = _arrivalDateController.text;

      // Navigate to SuccessScreen with updated data
      // Navigator.pushReplacementNamed(
      //   context,
      //   '/success',
      //   arguments: widget.userData,
      // );

      // Or if not using named routes:
       Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SuccessScreen(userData: widget.userData)));
    }
  }

  // Date picker helper for arrival date
  Future<void> _pickDate() async {
    DateTime? selected = await showDatePicker(
      context: context,
      initialDate: widget.userData.arrivalDate.isNotEmpty
          ? DateTime.tryParse(widget.userData.arrivalDate) ?? DateTime.now()
          : DateTime.now(),
      firstDate: DateTime(2023),
      lastDate: DateTime(2026),
    );
    if (selected != null) {
      setState(() {
        _arrivalDateController.text = selected.toIso8601String().substring(
          0,
          10,
        );
      });
    }
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
    bool readOnly = false,
    VoidCallback? onTap,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(icon, size: 18, color: Colors.grey.shade700),
            SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                color: Colors.grey.shade700,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
        SizedBox(height: 6),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          readOnly: readOnly,
          onTap: onTap,
          decoration: InputDecoration(
            filled: true,
            fillColor: Colors.grey.shade50,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide(color: Colors.blue.shade500, width: 2),
            ),
            contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          ),
        ),
        SizedBox(height: 16),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        elevation: 1,
        backgroundColor: Colors.white,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.grey.shade700),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Digital ID Registration',
          style: TextStyle(color: Colors.grey.shade900),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(24),
              ),
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  children: [
                    _buildTextField(
                      controller: _nameController,
                      label: 'Full Name',
                      icon: Icons.person,
                      validator: (val) => val == null || val.isEmpty
                          ? 'Please enter your full name'
                          : null,
                    ),
                    _buildTextField(
                      controller: _passportController,
                      label: 'Passport/Aadhaar Number',
                      icon: Icons.description,
                      validator: (val) => val == null || val.isEmpty
                          ? 'Please enter your ID number'
                          : null,
                    ),
                    _buildTextField(
                      controller: _itineraryController,
                      label: 'Trip Itinerary',
                      icon: Icons.location_on,
                      validator: (val) => val == null || val.isEmpty
                          ? 'Please enter your itinerary'
                          : null,
                    ),
                    _buildTextField(
                      controller: _durationController,
                      label: 'Duration (e.g., 7 days)',
                      icon: Icons.access_time,
                      validator: (val) => val == null || val.isEmpty
                          ? 'Please enter trip duration'
                          : null,
                    ),
                    _buildTextField(
                      controller: _arrivalDateController,
                      label: 'Arrival Date',
                      icon: Icons.calendar_today,
                      validator: (val) => val == null || val.isEmpty
                          ? 'Please select arrival date'
                          : null,
                      readOnly: true,
                      onTap: _pickDate,
                    ),
                    SizedBox(height: 12),
                    ElevatedButton(
                      onPressed: _submit,
                      style: ElevatedButton.styleFrom(
                        minimumSize: Size(double.infinity, 52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        backgroundColor: Colors.blue.shade600,
                      ),
                      child: Text(
                        'Register Digital ID',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
