import 'package:azure_luxe/azureluxeadmin.dart';
import 'package:azure_luxe/bn.dart';
import 'package:azure_luxe/ownerpage.dart';
import 'package:azure_luxe/signuppage.dart';
import 'package:flutter/material.dart';

class MultiRoleLoginPage extends StatefulWidget {
  @override
  _MultiRoleLoginPageState createState() => _MultiRoleLoginPageState();
}

class _MultiRoleLoginPageState extends State<MultiRoleLoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final _formkey =GlobalKey<FormState>();

  void handleLogin() {
    if (_formkey.currentState!.validate()){
    String email = emailController.text.trim();
    String password = passwordController.text.trim();
if (email == 'admin@gmail.com' && password == 'admin123') {
      print('Navigating to admin page');
       Navigator.push(context, MaterialPageRoute(builder: (context) => AzureLuxeAdmin()));
    } 
    else if (email == "owner@gmail.com" && password == "owner123") {
      print("Navigating to owner page");
       Navigator.push(context, MaterialPageRoute(builder: (context) => Ownerpage()));
    } 
    else{
      print('Navigating to user page');
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (context)=>SignUpPage()));
    }
  }
 else{
  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please enter valid details')));
 }
  }
    

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white ,
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Form(
            key:  _formkey ,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                
                const Text(
                  'Sign In',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color:Color(0xFF1E3A5F),
                  ),
                ),
                const SizedBox(height: 40),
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
                const SizedBox(height: 20),
SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  onPressed: handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:Color(0xFF1E3A5F),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text(
                    'Sign In',
                    style: TextStyle(color: Colors.white, 
                    fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              
                
               
                const SizedBox(height: 20),

                
                TextButton(
                  onPressed: () {
                    
                  },
                  child: const Text(
                    'Forgot Password? Reset Here',
                  style: TextStyle(color:Colors.black,
                  fontWeight: FontWeight.normal),
                  ),
                ),
                const SizedBox(height: 20 ),

                
                const Row(
                  children: [
                    Expanded(child: Divider()),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 10),
                      child: Text('OR'),
                    ),
                    Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 20),

                
                OutlinedButton.icon(
                  onPressed: () {
                    
                  },
                   icon: Image.asset(
    'assets/hgooo.jpg',
    height: 60,
  ),
                  label: const Text('Sign In With Google'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: Size(double.infinity, 50),
                    side: BorderSide(color: Colors.grey),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)
                    )
                  ),
                ),
                const SizedBox(height: 15),

                
                TextButton(
                  onPressed: () {
                   
                  },
                  child: const Text(
                    'New to Azure Luxe? Register',
                   style: TextStyle(color: Colors.black,
                 fontWeight: FontWeight.normal
                   ),
                  ),
                ),
              ],
            ),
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