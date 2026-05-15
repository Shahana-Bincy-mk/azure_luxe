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
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  void handleLogin() {
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();

    if (email.isEmpty || password.isEmpty) {
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please enter valid details")),
      );
      return;
    }

    
    if (email == "admin@azure.com" && password == "admin123") {
      print("Navigating to admin page");
       Navigator.push(context, MaterialPageRoute(builder: (context) => AzureLuxeAdmin()));
    } 
    
    
    else if (email == "owner@azure.com" && password == "owner123") {
      print("Navigating to owner page");
       Navigator.push(context, MaterialPageRoute(builder: (context) => Ownerpage()));
    } 
    
    
    else {
      print("Navigating to user page");
     
       Navigator.push(context, MaterialPageRoute(builder: (context) =>SignUpPage ()));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(30.0),
          child: Column(
            children: [
              
              Text(
                "Sign In",
                style: TextStyle(
                  fontSize: 35, 
                  fontWeight: FontWeight.bold, 
                  color:Color(0xFF1E3A5F), // Azure Blue
                ),
              ),
              SizedBox(height: 50),
              
              
              TextField(
                controller: _emailController,
                decoration: InputDecoration(
                  labelText: "Email ID",
                  prefixIcon: Icon(Icons.email),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              SizedBox(height: 20),
              
             
              TextField(
                controller: _passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: "Password",
                  prefixIcon: Icon(Icons.lock),
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              SizedBox(height: 30),
              
             
              ElevatedButton(
                onPressed: handleLogin,
                child: Text("Sign in", style: TextStyle(color: Colors.white, fontSize: 18)),
                style: ElevatedButton.styleFrom(
                  backgroundColor:Color(0xFF1E3A5F) ,
                  minimumSize: Size(double.infinity, 55),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
              ),
              
              SizedBox(height: 20),
              TextButton(
                onPressed: () {
                    },
                child: Text("Forgot Password? Reset Here"),
              ),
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
 SizedBox(height: 8),
              TextButton(
                onPressed: () {
                   Navigator.push(context, MaterialPageRoute(builder: (context) =>SignUpPage ()));
                    },
                child: Text("New to Azure Luxe? Register"
               ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}