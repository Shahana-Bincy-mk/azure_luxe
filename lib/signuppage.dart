import 'package:azure_luxe/bn.dart';
import 'package:azure_luxe/home.dart';
import 'package:flutter/material.dart';

class SignUpPage extends StatelessWidget {
   final TextEditingController nameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  SignUpPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 30.0),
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
              
             
              _buildTextField(label: 'Full Name', icon: Icons.person,controller: nameController),
              const SizedBox(height: 20),
              _buildTextField(label: 'Email ID', icon: Icons.email,controller: emailController),
              const SizedBox(height: 20),
              _buildTextField(label: 'Phone Number', icon: Icons.phone_android,controller: phoneController),
              const SizedBox(height: 20),
              _buildTextField(label: 'Password', icon: Icons.lock, isObscure: true,controller: passwordController),
              
              const SizedBox(height: 40),
              
             
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: () {
                    if (nameController.text.isNotEmpty &&
                     emailController.text.isNotEmpty &&
      phoneController.text.isNotEmpty &&
       passwordController.text.isNotEmpty
       ) {
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Please enter valid details'),
        backgroundColor: Colors.black,
        behavior: SnackBarBehavior.floating,
      ),
    );
  } else {
     print("Sign Up Success!");
    Navigator.pushReplacement(
  context,
  MaterialPageRoute(builder: (context) => const Bn()),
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
    'assets/goo.png',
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
    );
  }

  
  Widget _buildTextField({required String label, 
  required IconData icon,
  required TextEditingController
  controller,
   bool isObscure = false}) {
    return TextField(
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