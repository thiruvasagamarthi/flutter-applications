
import 'package:flutter/material.dart';

void main() {
  runApp(const StudentRegistrationApp());
}

class StudentRegistrationApp extends StatelessWidget {
  const StudentRegistrationApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Student Registration',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        useMaterial3: true,
      ),
      home: const RegistrationPage(),
    );
  }
}

class RegistrationPage extends StatefulWidget {
  const RegistrationPage({super.key});

  @override
  State<RegistrationPage> createState() =>
      _RegistrationPageState();
}

class _RegistrationPageState extends State<RegistrationPage> {
  final _formKey = GlobalKey<FormState>();

  final name = TextEditingController();
  final regNo = TextEditingController();
  final dob = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final address = TextEditingController();

  String? gender;
  String? department;
  String? year;

  final List<Map<String, String>> students = [];

  void registerStudent() {
    if (_formKey.currentState!.validate()) {
      setState(() {
        students.add({
          'Name': name.text,
          'Register Number': regNo.text,
          'Date of Birth': dob.text,
          'Gender': gender!,
          'Department': department!,
          'Year': year!,
          'Email': email.text,
          'Phone': phone.text,
          'Address': address.text,
        });
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Student Registered Successfully!'),
        ),
      );

      _formKey.currentState!.reset();

      name.clear();
      regNo.clear();
      dob.clear();
      email.clear();
      phone.clear();
      address.clear();

      setState(() {
        gender = null;
        department = null;
        year = null;
      });
    }
  }

  Widget textField(
    String label,
    TextEditingController controller, {
    TextInputType keyboard = TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        validator: (value) {
          if (value == null || value.trim().isEmpty) {
            return 'Please enter $label';
          }
          return null;
        },
      ),
    );
  }

  Widget dropdown(
    String label,
    String? value,
    List<String> items,
    Function(String?) onChanged,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        items: items.map((item) {
          return DropdownMenuItem(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
        validator: (value) =>
            value == null ? 'Please select $label' : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Registration Form'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Icon(
              Icons.school,
              size: 65,
              color: Colors.blue,
            ),
            const Text(
              'COLLEGE STUDENT REGISTRATION',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            Form(
              key: _formKey,
              child: Column(
                children: [
                  textField('Student Name', name),
                  textField('Register Number', regNo),
                  textField('Date of Birth (DD/MM/YYYY)', dob),

                  dropdown(
                    'Gender',
                    gender,
                    ['Male', 'Female', 'Other'],
                    (value) => setState(() => gender = value),
                  ),

                  dropdown(
                    'Department',
                    department,
                    ['Computer Science',
                     'Information Technology',
                     'Computer Applications',
                     'Electronics',
                     'Mathematics'],
                    (value) =>
                        setState(() => department = value),
                  ),

                  dropdown(
                    'Year of Study',
                    year,
                    ['First Year', 'Second Year',
                     'Third Year', 'Fourth Year'],
                    (value) => setState(() => year = value),
                  ),

                  textField(
                    'Email Address',
                    email,
                    keyboard: TextInputType.emailAddress,
                  ),

                  textField(
                    'Mobile Number',
                    phone,
                    keyboard: TextInputType.phone,
                  ),

                  textField('Address', address),

                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: registerStudent,
                          icon: const Icon(Icons.save),
                          label: const Text('Register'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.all(15),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () {
                            _formKey.currentState!.reset();
                            name.clear();
                            regNo.clear();
                            dob.clear();
                            email.clear();
                            phone.clear();
                            address.clear();
                            setState(() {
                              gender = null;
                              department = null;
                              year = null;
                            });
                          },
                          child: const Text('Reset'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'REGISTERED STUDENTS',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            if (students.isEmpty)
              const Text('No students registered yet.'),

            ...students.asMap().entries.map((entry) {
              final index = entry.key;
              final student = entry.value;

              return Card(
                elevation: 3,
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: ListTile(
                  leading: CircleAvatar(
                    child: Text('${index + 1}'),
                  ),
                  title: Text(student['Name']!),
                  subtitle: Text(
                    'Reg No: ${student['Register Number']}\n'
                    'Department: ${student['Department']}\n'
                    'Year: ${student['Year']}\n'
                    'Email: ${student['Email']}',
                  ),
                  isThreeLine: true,
                  trailing: IconButton(
                    icon: const Icon(
                      Icons.delete,
                      color: Colors.red,
                    ),
                    onPressed: () {
                      setState(() {
                        students.removeAt(index);
                      });
                    },
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    name.dispose();
    regNo.dispose();
    dob.dispose();
    email.dispose();
    phone.dispose();
    address.dispose();
    super.dispose();
  }
}
