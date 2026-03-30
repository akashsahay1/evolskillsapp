import 'package:evolskillsapp/screens/welcome.dart';
import 'package:evolskillsapp/services/api_service.dart';
import 'package:flutter/material.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  int step = 1;

  //--------------------------------
  // Controllers
  //--------------------------------

  final firstNameController = TextEditingController();
  final lastNameController = TextEditingController();
  final dobController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final contactController = TextEditingController();
  final bloodController = TextEditingController();
  final stateController = TextEditingController();
  final cityController = TextEditingController();
  final addressController = TextEditingController();

  final collegeController = TextEditingController();
  final cgpaController = TextEditingController();
  final courseController = TextEditingController();
  final graduationController = TextEditingController();

  final interestController = TextEditingController();
  final linkedinController = TextEditingController();
  final denaurlenController = TextEditingController();
  final xController = TextEditingController();

  //--------------------------------
  // Dropdown values
  //--------------------------------

  String? gender;
  String? role;
  String? country;
  String? poe;
  String? howKnow;
  String? referredBy;

  List<String> selectedLanguages = [];

  bool volunteer = false;

  //--------------------------------
  // Lists
  //--------------------------------

  final genders = ["Male", "Female", "Other"];

  final roles = [
    "Student",
    "Working Professional/Corporate",
    "Business/Brand",
    "Creator/Influencer",
    "Mentor/Trainer/Instructor",
    "HR / Talent Acquisition",
  ];

  final languages = [
    "Hindi",
    "English",
    "Gujarati",
    "Marathi",
    "Bengali",
    "Punjabi",
    "Tamil",
    "Telugu",
  ];

  final countries = [
    "Afghanistan",
    "Albania",
    "Algeria",
    "Andorra",
    "Angola",
    "Antigua and Barbuda",
    "Argentina",
    "Armenia",
    "Australia",
    "Austria",
    "Azerbaijan",
    "Bahamas",
    "Bahrain",
    "Bangladesh",
    "Barbados",
    "Belarus",
    "Belgium",
    "Belize",
    "Benin",
    "Bhutan",
    "Bolivia",
    "Bosnia and Herzegovina",
    "Botswana",
    "Brazil",
    "Brunei",
    "Bulgaria",
    "Burkina Faso",
    "Burundi",
    "Cabo Verde",
    "Cambodia",
    "Cameroon",
    "Canada",
    "Central African Republic",
    "Chad",
    "Chile",
    "China",
    "Colombia",
    "Comoros",
    "Congo (Congo-Brazzaville)",
    "Costa Rica",
    "Croatia",
    "Cuba",
    "Cyprus",
    "Czech Republic",
    "Denmark",
    "Djibouti",
    "Dominica",
    "Dominican Republic",
    "DR Congo (Congo-Kinshasa)",
    "Ecuador",
    "Egypt",
    "El Salvador",
    "Equatorial Guinea",
    "Eritrea",
    "Estonia",
    "Eswatini",
    "Ethiopia",
    "Fiji",
    "Finland",
    "France",
    "Gabon",
    "Gambia",
    "Georgia",
    "Germany",
    "Ghana",
    "Greece",
    "Grenada",
    "Guatemala",
    "Guinea",
    "Guinea-Bissau",
    "Guyana",
    "Haiti",
    "Honduras",
    "Hungary",
    "Iceland",
    "India",
    "Indonesia",
    "Iran",
    "Iraq",
    "Ireland",
    "Israel",
    "Italy",
    "Ivory Coast",
    "Jamaica",
    "Japan",
    "Jordan",
    "Kazakhstan",
    "Kenya",
    "Kiribati",
    "Kosovo",
    "Kuwait",
    "Kyrgyzstan",
    "Laos",
    "Latvia",
    "Lebanon",
    "Lesotho",
    "Liberia",
    "Libya",
    "Liechtenstein",
    "Lithuania",
    "Luxembourg",
    "Madagascar",
    "Malawi",
    "Malaysia",
    "Maldives",
    "Mali",
    "Malta",
    "Marshall Islands",
    "Mauritania",
    "Mauritius",
    "Mexico",
    "Micronesia",
    "Moldova",
    "Monaco",
    "Mongolia",
    "Montenegro",
    "Morocco",
    "Mozambique",
    "Myanmar",
    "Namibia",
    "Nauru",
    "Nepal",
    "Netherlands",
    "New Zealand",
    "Nicaragua",
    "Niger",
    "Nigeria",
    "North Korea",
    "North Macedonia",
    "Norway",
    "Oman",
    "Pakistan",
    "Palau",
    "Palestine",
    "Panama",
    "Papua New Guinea",
    "Paraguay",
    "Peru",
    "Philippines",
    "Poland",
    "Portugal",
    "Qatar",
    "Romania",
    "Russia",
    "Rwanda",
    "Saint Kitts and Nevis",
    "Saint Lucia",
    "Saint Vincent and the Grenadines",
    "Samoa",
    "San Marino",
    "Sao Tome and Principe",
    "Saudi Arabia",
    "Senegal",
    "Serbia",
    "Seychelles",
    "Sierra Leone",
    "Singapore",
    "Slovakia",
    "Slovenia",
    "Solomon Islands",
    "Somalia",
    "South Africa",
    "South Korea",
    "South Sudan",
    "Spain",
    "Sri Lanka",
    "Sudan",
    "Suriname",
    "Sweden",
    "Switzerland",
    "Syria",
    "Taiwan",
    "Tajikistan",
    "Tanzania",
    "Thailand",
    "Timor-Leste",
    "Togo",
    "Tonga",
    "Trinidad and Tobago",
    "Tunisia",
    "Turkey",
    "Turkmenistan",
    "Tuvalu",
    "Uganda",
    "Ukraine",
    "United Arab Emirates",
    "United Kingdom",
    "United States",
    "Uruguay",
    "Uzbekistan",
    "Vanuatu",
    "Vatican City",
    "Venezuela",
    "Vietnam",
    "Yemen",
    "Zambia",
    "Zimbabwe",
  ];

  final poeList = [
    "To Learn New Skills",
    "For Certification & Career Growth",
    "As a Mentor / Trainer",
    "To Join a Live Project / Internship",
    "For Job / Placement Opportunities",
  ];

  final howKnowList = [
    "Friend or Word of Mouth",
    "WhatsApp Forward/Group",
    "Social Media",
    "College Announcement",
    "Google/Search Engine",
  ];

  final referredList = [
    "College Faculty",
    "EvolSkills Team Member",
    "Campus Bee",
    "Social Media",
  ];

  //--------------------------------
  // Input style
  //--------------------------------

  InputDecoration field(String label) {
    return InputDecoration(
      hintText: label,
      hintStyle: const TextStyle(color: Colors.grey),
      filled: true,
      fillColor: const Color(0xff1c1c1c),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    );
  }

  //--------------------------------
  // Text Field
  //--------------------------------

  Widget textField(
    TextEditingController controller,
    String label, {
    bool required = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        style: const TextStyle(color: Colors.white),
        decoration: field(label),
        validator: (value) {
          if (required && (value == null || value.trim().isEmpty)) {
            return "This field is required";
          }
          return null;
        },
      ),
    );
  }

  //--------------------------------
  // Bottom Sheet Dropdown
  //--------------------------------

  Widget dropdownField(
    String label,
    String? value,
    List<String> options,
    Function(String) onSelected,
  ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: const Color(0xff1c1c1c),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (_) {
              return SizedBox(
                height: 400,
                child: ListView.builder(
                  itemCount: options.length,
                  itemBuilder: (_, index) {
                    final option = options[index];

                    return ListTile(
                      title: Text(
                        option,
                        style: const TextStyle(color: Colors.white),
                      ),
                      onTap: () {
                        Navigator.pop(context);
                        onSelected(option);
                      },
                    );
                  },
                ),
              );
            },
          );
        },
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xff1c1c1c),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  value ?? label,
                  style: TextStyle(
                    color: value == null ? Colors.grey : Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  //--------------------------------
  // Language Multi Select
  //--------------------------------

  Widget languageSelector() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: GestureDetector(
        onTap: () {
          showModalBottomSheet(
            context: context,
            backgroundColor: const Color(0xff1c1c1c),
            shape: const RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            builder: (_) {
              return StatefulBuilder(
                builder: (context, setModalState) {
                  return SizedBox(
                    height: 400,
                    child: ListView(
                      children: languages.map((lang) {
                        bool selected = selectedLanguages.contains(lang);

                        return CheckboxListTile(
                          value: selected,
                          title: Text(
                            lang,
                            style: const TextStyle(color: Colors.white),
                          ),
                          activeColor: const Color(0xffFFD400),
                          onChanged: (value) {
                            if (value == true) {
                              if (selectedLanguages.length >= 3) return;

                              setModalState(() {
                                selectedLanguages.add(lang);
                              });
                            } else {
                              setModalState(() {
                                selectedLanguages.remove(lang);
                              });
                            }

                            setState(() {});
                          },
                        );
                      }).toList(),
                    ),
                  );
                },
              );
            },
          );
        },
        child: Container(
          height: 56,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: const Color(0xff1c1c1c),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  selectedLanguages.isEmpty
                      ? "Languages (Max 3)"
                      : selectedLanguages.join(", "),
                  style: TextStyle(
                    color: selectedLanguages.isEmpty
                        ? Colors.grey
                        : Colors.white,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),

              const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }

  //--------------------------------
  // Step Indicator
  //--------------------------------

  Widget stepIndicator() {
    return Row(
      children: [stepCircle(1), line(), stepCircle(2), line(), stepCircle(3)],
    );
  }

  Widget stepCircle(int number) {
    bool active = step == number;

    return GestureDetector(
      onTap: () {
        if (number > step) {
          if (!_formKey.currentState!.validate()) return;
        }

        setState(() => step = number);
      },
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: active ? const Color(0xffFFD400) : const Color(0xff1c1c1c),
          border: Border.all(color: Colors.grey),
        ),
        child: Center(
          child: Text(
            number.toString(),
            style: TextStyle(
              color: active ? Colors.black : Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  Widget line() {
    return Expanded(child: Container(height: 2, color: Colors.grey));
  }

  //--------------------------------
  // STEP 1
  //--------------------------------

  Widget stepOne() {
    return Column(
      children: [
        textField(firstNameController, "First Name", required: true),
        textField(lastNameController, "Last Name", required: true),
        textField(dobController, "Date of Birth", required: true),

        dropdownField("Gender", gender, genders, (v) {
          setState(() => gender = v);
        }),

        textField(
          usernameController,
          "Username (Lowercase without spaces)",
          required: true,
        ),
        textField(emailController, "Email Address", required: true),
        textField(passwordController, "New Password", required: true),
        textField(
          confirmPasswordController,
          "Confirm Password",
          required: true,
        ),
      ],
    );
  }

  //--------------------------------
  // STEP 2
  //--------------------------------

  Widget stepTwo() {
    return Column(
      children: [
        dropdownField("User Role", role, roles, (v) {
          setState(() => role = v);
        }),

        textField(contactController, "Contact Number", required: true),

        languageSelector(),

        textField(bloodController, "Blood Group"),

        dropdownField("Country", country, countries, (v) {
          setState(() => country = v);
        }),

        textField(stateController, "State", required: true),
        textField(cityController, "City", required: true),
        textField(addressController, "Address", required: true),
      ],
    );
  }

  //--------------------------------
  // STEP 3
  //--------------------------------

  Widget stepThree() {
    return Column(
      children: [
        textField(collegeController, "School/College", required: true),
        textField(cgpaController, "CGPA", required: true),
        textField(courseController, "Course", required: true),
        textField(graduationController, "Year of Graduation", required: true),

        textField(interestController, "Interests"),
        textField(linkedinController, "Linkedin url"),
        textField(denaurlenController, "Denaurlen url"),
        textField(xController, "X url"),

        dropdownField("Purpose of enrollment", poe, poeList, (v) {
          setState(() => poe = v);
        }),

        dropdownField("How you know about us", howKnow, howKnowList, (v) {
          setState(() => howKnow = v);
        }),

        dropdownField("Referred By", referredBy, referredList, (v) {
          setState(() => referredBy = v);
        }),

        Row(
          children: [
            Checkbox(
              value: volunteer,
              onChanged: (v) {
                setState(() => volunteer = v!);
              },
            ),

            const Expanded(
              child: Text(
                "Join me as a Skill Me More Volunteer",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),

        const SizedBox(height: 20),

        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xffFFD400),
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            onPressed: () {
              if (_formKey.currentState!.validate()) {
                createAccount();
              }
            },
            child: const Text(
              "Create Account",
              style: TextStyle(color: Colors.black),
            ),
          ),
        ),
      ],
    );
  }

  //--------------------------------
  // CREATE ACCOUNT FUNCTION
  //--------------------------------

  Future<void> createAccount() async {
    if (!_formKey.currentState!.validate()) return;

    Map<String, dynamic> userData = {
      "addaccount": 1,
      "first_name": firstNameController.text,
      "last_name": lastNameController.text,
      "dob": dobController.text,
      "username": usernameController.text,
      "email": emailController.text,
      "password": passwordController.text,

      "gender": gender,
      "role": role,
      "languages": selectedLanguages,
      "country": country,

      "contact": contactController.text,
      "blood_group": bloodController.text,
      "state": stateController.text,
      "city": cityController.text,
      "address": addressController.text,

      "college": collegeController.text,
      "cgpa": cgpaController.text,
      "course": courseController.text,
      "graduation": graduationController.text,

      "interests": interestController.text,
      "linkedin": linkedinController.text,
      "denaurlen": denaurlenController.text,
      "x": xController.text,

      "purpose": poe,
      "howKnow": howKnow,
      "referredBy": referredBy,
      "volunteer": volunteer,
    };

    final res = await ApiService.signup(userData);

    // ✅ IMPORTANT FIX
    if (!mounted) return;

    if (res['status'] == 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Signup failed. Try again.")),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Account Created Successfully")),
    );

    Navigator.push(context, MaterialPageRoute(builder: (_) => const Welcome()));
  }

  //--------------------------------
  // Navigation
  //--------------------------------

  Widget navigation() {
    return Row(
      children: [
        if (step > 1)
          Expanded(
            child: ElevatedButton(
              onPressed: () {
                setState(() => step--);
              },
              child: const Text("Back"),
            ),
          ),

        if (step > 1) const SizedBox(width: 12),

        if (step < 3)
          Expanded(
            child: ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffFFD400),
              ),
              onPressed: () {
                if (_formKey.currentState!.validate()) {
                  setState(() => step++);
                }
              },
              child: const Text("Next", style: TextStyle(color: Colors.black)),
            ),
          ),
      ],
    );
  }

  //--------------------------------
  // UI
  //--------------------------------

  Widget _socialIconWidget(Widget child, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 56,
        height: 56,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1C1E),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.white24),
        ),
        child: Center(child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Form(
            key: _formKey,

            child: Column(
              children: [
                Image.asset("assets/images/splash_branding.png", height: 70),

                const SizedBox(height: 20),

                const Text(
                  "Create your BeeID",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 6),

                const Text(
                  "Join the SkillABillion movement",
                  style: TextStyle(color: Colors.grey),
                ),

                const SizedBox(height: 24),

                // Social sign-up options (only on step 1)
                if (step == 1) ...[
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _socialIconWidget(Image.asset('assets/images/google.png', width: 22, height: 22), () {}),
                      const SizedBox(width: 16),
                      _socialIconWidget(
                        const Icon(Icons.apple, color: Colors.white, size: 28),
                        () {},
                      ),
                      const SizedBox(width: 16),
                      _socialIconWidget(
                        ClipRRect(
                          borderRadius: BorderRadius.circular(6),
                          child: Image.asset('assets/images/denaurlen.jpg', width: 28, height: 28, fit: BoxFit.cover),
                        ),
                        () {},
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(child: Divider(color: Colors.white24, thickness: 1)),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 14),
                        child: Text("OR", style: TextStyle(color: Colors.white38, fontSize: 12)),
                      ),
                      Expanded(child: Divider(color: Colors.white24, thickness: 1)),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],

                stepIndicator(),

                const SizedBox(height: 30),

                if (step == 1) stepOne(),
                if (step == 2) stepTwo(),
                if (step == 3) stepThree(),

                const SizedBox(height: 20),

                navigation(),

                const SizedBox(height: 20),

                // Already have account link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Already have an account? ",
                      style: TextStyle(color: Colors.grey, fontSize: 14),
                    ),
                    GestureDetector(
                      onTap: () => Navigator.pop(context),
                      child: const Text(
                        "Sign In",
                        style: TextStyle(
                          color: Color(0xFFFFD700),
                          fontWeight: FontWeight.bold,
                          fontSize: 14,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
