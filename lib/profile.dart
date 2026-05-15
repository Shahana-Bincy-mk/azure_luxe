import 'dart:ffi';
import 'dart:io';
import 'package:azure_luxe/global_data.dart';
import 'package:azure_luxe/editprofilescreen.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:azure_luxe/settings.dart';
class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  File? image; 
  final ImagePicker picker = ImagePicker();

  @override
  void initState() {
    super.initState();
    _loadSavedImage(); 
  }

 
  Future<void> _loadSavedImage() async {
    final prefs = await SharedPreferences.getInstance();
    String? imagePath = prefs.getString('profile_pic');
    
      setState(() {
        if (imagePath != null) {
        globalProfileImage = File(imagePath);}
        globalUserName = prefs.getString('userName') ?? "Bincy";
    globalEmail = prefs.getString('userEmail') ?? "bincy@email.com";
    globalPhone = prefs.getString('userPhone') ?? "+91 9633500763";
    globalGender = prefs.getString('userGender') ?? "Female";
    globalDOB = prefs.getString('userDOB') ?? "09-05-2003";
      });
    
  }

  
  Future<void> _pickImage() async {
    final XFile? pickedFile = await picker.pickImage(source: ImageSource.gallery);

    if (pickedFile != null) {
      setState(() {
        image = File(pickedFile.path);
        globalProfileImage =File(pickedFile.path);
        
      });

      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('profile_pic', pickedFile.path);
    }
  }

  @override

  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Profile", 
        style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
      ),
      body: Center(
        child: Column(
          children: [
            const SizedBox(height: 30),
            
            
            Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
  radius: 60,
  backgroundColor: Colors.grey[300],
  
  backgroundImage: globalProfileImage != null
      ? FileImage(globalProfileImage!)
      : (image != null ? FileImage(image!) : null),
  
 
  child: (globalProfileImage == null && image == null)
      ? const Icon(Icons.person, size: 60, color: Colors.white)
      : null,
),
                
               
                Positioned(
                  bottom: 0,
                  right: 4,
                  child: GestureDetector(
                    onTap: _pickImage,
                    child: const CircleAvatar(
                      radius: 20,
                      backgroundColor: Color(0xFF1E3A5F),
                      child: Icon(Icons.camera_alt, color: Colors.white, size: 20),
                    ),
                  ),
                  
                ),
              ],
            ),
            
            const SizedBox(height: 20),
            
            
             Text(
              "$globalUserName",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold,letterSpacing: 0.5 ),
            ),
           
Padding(
  padding: const EdgeInsets.all(15.0),
  child: Column(
    children: [
      // 1. Your Profile
      ListTile(
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.grey.withOpacity(0.1), shape: BoxShape.circle),
          child: const Icon(Icons.person_outline, color: Colors.blueGrey),
        ),
        title: const Text('Your Profile', style: TextStyle(fontWeight: FontWeight.w500)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white),
        onTap: () {
          Navigator.push(
  context,
  MaterialPageRoute(
    builder: (context) => EditProfileScreen(
      currentName: globalUserName,
      currentEmail: globalEmail,
      currentPhone: globalPhone,
      currentGender: globalGender,
      currentBirth: globalDOB,
    ),
  ),
).then((value) {
  setState(() {}); 
});
        },
      ),
      
      Divider(height: 20, thickness: 0.5), 

      // 2. Settings
      ListTile(
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.grey.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(Icons.settings_outlined, color: Colors.blueGrey),
        ),
        title: Text('Settings', style: TextStyle(fontWeight: FontWeight.w500)),
        trailing: Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white),
        onTap: () {
          Navigator.push(context, MaterialPageRoute(builder:(context)=>SettingsPage ()));
        },
      ),

      Divider(height: 20, thickness: 0.5),

      // 3. Logout
      ListTile(
        leading: Container(
          padding: EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.red.withOpacity(0.1), shape: BoxShape.circle),
          child: Icon(Icons.logout, color: Colors.redAccent),
        ),
        title: Text('Logout', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.w500)),
        onTap: () {
          
        },
      ),
    ],
  ),
)
          ],
        ),
      ),
    );
  }
}