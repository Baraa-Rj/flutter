import 'package:flutter/material.dart';

void main() {
  runApp(const CombinedPracticeApp());
}

class CombinedPracticeApp extends StatelessWidget {
  const CombinedPracticeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Combined Practice',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      home: const RegistrationForm(),
    );
  }
}

class RegistrationForm extends StatefulWidget {
  const RegistrationForm({super.key});

  @override
  State<RegistrationForm> createState() => _RegistrationFormState();
}

class _RegistrationFormState extends State<RegistrationForm> {
  // TextEditingControllers for text inputs
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  // Dropdown selections
  String? _selectedGender;
  String? _selectedCountry;

  // Display result
  String _result = '';

  // Options for dropdowns
  final List<String> _genders = ['Male', 'Female', 'Other'];
  final List<String> _countries = ['Pakistan', 'USA', 'UK', 'Canada', 'Australia'];

  void _submitForm() {
    // Validate all fields are filled
    if (_nameController.text.isEmpty ||
        _emailController.text.isEmpty ||
        _selectedGender == null ||
        _selectedCountry == null) {
      setState(() {
        _result = 'Error: Please fill all fields!';
      });
      return;
    }

    // Show the result
    setState(() {
      _result = '''
Registration Successful!

Name: ${_nameController.text}
Email: ${_emailController.text}
Gender: $_selectedGender
Country: $_selectedCountry
''';
    });
  }

  void _clearForm() {
    _nameController.clear();
    _emailController.clear();
    setState(() {
      _selectedGender = null;
      _selectedCountry = null;
      _result = '';
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: const Text('Registration Form'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'User Registration',
              style: TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.purple,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Name TextField
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Full Name',
                hintText: 'Enter your full name',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 20),

            // Email TextField
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Email',
                hintText: 'example@email.com',
                border: OutlineInputBorder(),
                prefixIcon: Icon(Icons.email),
              ),
            ),
            const SizedBox(height: 20),

            // Gender Dropdown
            const Text(
              'Gender',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              child: DropdownButton<String>(
                hint: const Text('Select Gender'),
                value: _selectedGender,
                isExpanded: true,
                underline: const SizedBox(),
                items: _genders.map((String gender) {
                  return DropdownMenuItem<String>(
                    value: gender,
                    child: Text(gender),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedGender = newValue;
                  });
                },
              ),
            ),
            const SizedBox(height: 20),

            // Country Dropdown
            const Text(
              'Country',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey),
                borderRadius: BorderRadius.circular(4),
              ),
              child: DropdownButton<String>(
                hint: const Text('Select Country'),
                value: _selectedCountry,
                isExpanded: true,
                underline: const SizedBox(),
                items: _countries.map((String country) {
                  return DropdownMenuItem<String>(
                    value: country,
                    child: Text(country),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedCountry = newValue;
                  });
                },
              ),
            ),
            const SizedBox(height: 30),

            // Submit Button
            ElevatedButton(
              onPressed: _submitForm,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.all(16),
                backgroundColor: Colors.purple,
                foregroundColor: Colors.white,
              ),
              child: const Text(
                'Submit',
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 10),

            // Clear Button
            OutlinedButton(
              onPressed: _clearForm,
              child: const Text(
                'Clear Form',
                style: TextStyle(fontSize: 18),
              ),
            ),
            const SizedBox(height: 30),

            // Result Display
            if (_result.isNotEmpty)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: _result.startsWith('Error')
                      ? Colors.red.withValues(alpha: 0.1)
                      : Colors.purple.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: _result.startsWith('Error') ? Colors.red : Colors.purple,
                  ),
                ),
                child: Text(
                  _result,
                  style: TextStyle(
                    fontSize: 16,
                    color: _result.startsWith('Error')
                        ? Colors.red[900]
                        : Colors.purple[900],
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
