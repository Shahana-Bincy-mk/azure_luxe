import 'package:azure_luxe/bn.dart';
import 'package:azure_luxe/home.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatefulWidget {

  SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
   final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController phoneController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final _formkey =GlobalKey <FormState>();

 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
          child:Form( 
            key: _formkey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 80),
              
              Text(
                'Sign Up',
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color:Color(0xFF1E3A5F), 
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              
             
              _buildTextField(label: 'Full Name',
              icon: Icons.person,
              controller: nameController,
               validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your name';
    }
    if (value.length < 3) {
      return 'Name must be at least 3 characters long';
    }
    return null;
  },
              ),
              const SizedBox(height: 20),
              _buildTextField(label: 'Email ID',
               icon: Icons.email,
               controller: emailController,
               validator: (value) {
  if (value == null || value.isEmpty) {
    return 'please enter email';
  }
  
  // check email format
  String pattern = r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$';
  RegExp regex = RegExp(pattern);
  
  if (!regex.hasMatch(value)) {
    return 'please enter a valid email address';
  }
  
  return null;
},
               ),
              const SizedBox(height: 20),
              _buildTextField(label: 'Phone Number', 
              icon: Icons.phone_android,
              controller: phoneController,
              validator: (value) {
  if (value == null || value.isEmpty) {
    return "please enter your phone number";
  }
  
  
  RegExp phoneRegex = RegExp(r'^[0-9]+$');
  if (!phoneRegex.hasMatch(value)) {
    return "please enter numbers only";
  }

  
  
  if (value.length != 10) {
    return "phone number must be 10 digits";
  }

  return null;
},
              ),
              const SizedBox(height: 20),
              _buildTextField(label: 'Password',
               icon: Icons.lock,
                isObscure: true,
                controller: passwordController,
                 validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Please enter your password';
    }
    if (value.length < 6) {
      return 'Password must be at least 6 characters long';
    }
    return null;
  },
                ),
              
              const SizedBox(height: 40),
              
             
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
 
  if (_formkey.currentState!.validate()) {
    
    
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const Bn()),
    );
    
  } else {
   
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter valid details'),
        backgroundColor: Colors.black,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
},
                  style: ElevatedButton.styleFrom(
                    backgroundColor:Color(0xFF1E3A5F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Sign Up',
                    style: TextStyle(color: Colors.white, 
                    fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              
              const SizedBox(height: 20),
               Row(
                 children: [
    Expanded(child: Divider()),
    Padding(
      padding: EdgeInsets.symmetric(horizontal: 10),
      child: Text("OR"),
    ),
    Expanded(child: Divider()),
  ],
              ),
            SizedBox(height: 20),
OutlinedButton.icon(
  onPressed: () {
    // Google Sign-in logic
  },
  icon: Image.asset(
    'assets/hgooo.jpg',
    height: 60,
  ),
  label: Text("Sign In with Google"),
  style: OutlinedButton.styleFrom(
    minimumSize: Size(double.infinity, 50),
    side: BorderSide(color: Colors.grey),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(10), 
    ),
  ),
),
              
              SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(" Have an Account?Login "),
                  GestureDetector(
                  onTap: (){
                    Navigator.pushAndRemoveUntil(
           context,
          MaterialPageRoute(builder: (context) => Bn()), 
             (Route<dynamic> route) => false,
             );
                  },
                    child: const Text(
                      'Login',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        decoration: TextDecoration.underline,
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

  Widget _buildTextField({required String label, 
  required IconData icon,
  required TextEditingController
  controller,
  String? Function(String?)? validator,
   bool isObscure = false
   }) {
    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: isObscure,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.black),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color:Color(0xFF1E3A5F) ),
        ),
      ),
    );
  }
}