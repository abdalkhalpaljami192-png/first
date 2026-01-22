import 'package:flutter/material.dart';
import 'widgets/custom_text_field.dart';
import 'widgets/custom_dropdown.dart';
import 'widgets/custom_date_field.dart';
import 'widgets/skill_chip.dart';
import 'widgets/custom_slider.dart';
import 'widgets/custom_button.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController ageController = TextEditingController();
  final TextEditingController bioController = TextEditingController();

  String? selectedGender;
  String? selectedCountry;
  String? selectedExperience;

  DateTime? birthDate;
  TimeOfDay? preferredTime;

  List<String> selectedSkills = [];
  final List<String> availableSkills = [
    'Flutter',
    'Dart',
    'Firebase',
    'API Integration',
    'State Management',
    'UI/UX Design',
    'Testing',
  ];

  double satisfactionRating = 3.0;
  double progressLevel = 50.0;
  RangeValues budgetRange = RangeValues(20, 80);

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    phoneController.dispose();
    ageController.dispose();
    bioController.dispose();
    super.dispose();
  }

  void toggleSkill(String skill) {
    setState(() {
      if (selectedSkills.contains(skill)) {
        selectedSkills.remove(skill);
      } else {
        selectedSkills.add(skill);
      }
    });
  }

  void submitForm() {
    if (_formKey.currentState!.validate()) {
      print('========== Form Data ==========');
      print('Name: ${nameController.text}');
      print('Email: ${emailController.text}');
      print('Password: ${passwordController.text}');
      print('Phone: ${phoneController.text}');
      print('Age: ${ageController.text}');
      print('Gender: $selectedGender');
      print('Country: $selectedCountry');
      print('Birth Date: $birthDate');
      print('Preferred Time: $preferredTime');
      print('Experience Level: $selectedExperience');
      print('Selected Skills: $selectedSkills');
      print('Bio: ${bioController.text}');
      print('Satisfaction Rating: $satisfactionRating');
      print('Progress Level: $progressLevel%');
      print(
        'Budget Range: \$${budgetRange.start.round()} - \$${budgetRange.end.round()}',
      );
      print('==============================');

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Form submitted successfully!')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Complete Form Example',
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.blueAccent,
        actions: [
          IconButton(
            icon: Icon(Icons.refresh, color: Colors.white),
            onPressed: () {
              setState(() {
                _formKey.currentState?.reset();
                nameController.clear();
                emailController.clear();
                passwordController.clear();
                phoneController.clear();
                ageController.clear();
                bioController.clear();
                selectedGender = null;
                selectedCountry = null;
                selectedExperience = null;
                birthDate = null;
                preferredTime = null;
                selectedSkills.clear();
                satisfactionRating = 3.0;
                progressLevel = 50.0;
                budgetRange = RangeValues(20, 80);
              });
            },
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Personal Information',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 15),
                CustomTextField(
                  controller: nameController,
                  label: 'Full Name *',
                  icon: Icons.person,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                CustomTextField(
                  controller: emailController,
                  label: 'Email Address *',
                  icon: Icons.email,
                  keyboardType: TextInputType.emailAddress,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter your email';
                    }
                    if (!value.contains('@')) {
                      return 'Please enter a valid email';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                CustomTextField(
                  controller: passwordController,
                  label: 'Password *',
                  icon: Icons.lock,
                  isPassword: true,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter password';
                    }
                    if (value.length < 6) {
                      return 'Password must be at least 6 characters';
                    }
                    return null;
                  },
                ),
                SizedBox(height: 10),
                CustomTextField(
                  controller: phoneController,
                  label: 'Phone Number',
                  icon: Icons.phone,
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 10),
                CustomTextField(
                  controller: ageController,
                  label: 'Age',
                  icon: Icons.cake,
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 25),

                Text(
                  'Demographics',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 15),
                CustomDropdown(
                  label: 'Gender',
                  hint: 'Select your gender',
                  icon: Icons.transgender,
                  value: selectedGender,
                  items: ['Male', 'Female'],
                  onChanged: (value) {
                    setState(() {
                      selectedGender = value;
                    });
                  },
                ),
                SizedBox(height: 10),
                CustomDropdown(
                  label: 'Country',
                  hint: 'Select your country',
                  icon: Icons.location_on,
                  value: selectedCountry,
                  items: ['Yemen', 'Saudi Arabia', 'Egypt'],
                  onChanged: (value) {
                    setState(() {
                      selectedCountry = value;
                    });
                  },
                ),
                SizedBox(height: 25),

                Text(
                  'Date & Time',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 15),
                Row(
                  children: [
                    Expanded(
                      child: CustomDateField(
                        label: 'Birth Date',
                        icon: Icons.calendar_today,
                        selectedDate: birthDate,
                        onDateSelected: (date) {
                          setState(() {
                            birthDate = date;
                          });
                        },
                      ),
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: CustomDateField(
                        label: 'Preferred Time',
                        icon: Icons.access_time,
                        isTimePicker: true,
                        selectedTime: preferredTime,
                        onTimeSelected: (time) {
                          setState(() {
                            preferredTime = time;
                          });
                        },
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 25),

                Text(
                  'Skills & Experience',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 15),
                CustomDropdown(
                  label: 'Experience Level',
                  hint: 'Select your experience level',
                  icon: Icons.work,
                  value: selectedExperience,
                  items: ['Beginner', 'Intermediate', 'Advanced', 'Expert'],
                  onChanged: (value) {
                    setState(() {
                      selectedExperience = value;
                    });
                  },
                ),
                SizedBox(height: 15),
                Text(
                  'Select Your Skills:',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children:
                      availableSkills.map((skill) {
                        return SkillChip(
                          label: skill,
                          isSelected: selectedSkills.contains(skill),
                          onTap: () => toggleSkill(skill),
                        );
                      }).toList(),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: bioController,
                  maxLines: 4,
                  decoration: InputDecoration(
                    hintText: 'Bio/Description',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(8),
                      borderSide: BorderSide(color: Colors.blue),
                    ),
                  ),
                ),
                SizedBox(height: 25),

                Text(
                  'Ratings & Preferences',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue,
                  ),
                ),
                SizedBox(height: 15),
                CustomSlider(
                  label: 'Satisfaction Rating',
                  value: satisfactionRating,
                  min: 1,
                  max: 5,
                  divisions: 4,
                  onChanged: (value) {
                    setState(() {
                      satisfactionRating = value;
                    });
                  },
                ),
                SizedBox(height: 15),
                CustomSlider(
                  label: 'Progress Level',
                  value: progressLevel,
                  min: 0,
                  max: 100,
                  divisions: 100,
                  showPercentage: true,
                  onChanged: (value) {
                    setState(() {
                      progressLevel = value;
                    });
                  },
                ),
                SizedBox(height: 15),
                Text(
                  'Budget Range: \$${budgetRange.start.round()} - \$${budgetRange.end.round()}',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500),
                ),
                RangeSlider(
                  values: budgetRange,
                  min: 0,
                  max: 200,
                  divisions: 40,
                  activeColor: Colors.blue,
                  labels: RangeLabels(
                    '\$${budgetRange.start.round()}',
                    '\$${budgetRange.end.round()}',
                  ),
                  onChanged: (values) {
                    setState(() {
                      budgetRange = values;
                    });
                  },
                ),
                SizedBox(height: 30),

                CustomButton(text: 'Submit Form', onPressed: submitForm),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
