import 'package:azure_luxe/global_data.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class EditProfileScreen extends StatefulWidget {
  
  final String currentName;
  final String currentEmail;
  final String currentPhone;
  final String currentGender;
  final String currentBirth;

  const EditProfileScreen({Key? key, 
  required this.currentName,
   required this.currentEmail,
    required this.currentPhone, 
    required this.currentGender,
      required this.currentBirth,
      }) : super(key: key);

  @override
  _EditProfileScreenState createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  
  late TextEditingController _nameController;
  late TextEditingController _emailController ;
  late TextEditingController _phoneController ;
  late TextEditingController _dobController ;

  String? _selectedGender ;

  @override
  void initState() {
    super.initState();
    
    _nameController = TextEditingController(text: widget.currentName);
    _emailController = TextEditingController(text: widget.currentEmail);
  _phoneController = TextEditingController(text: widget.currentPhone);
  _dobController = TextEditingController(text: widget.currentBirth);
  _selectedGender = widget.currentGender;
  }

  @override
  void dispose() {
    
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _dobController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text('Edit Profile', style: TextStyle(color: Colors.black)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView( 
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
           

            const SizedBox(height: 10), 

            // 1. Full Name
            _buildTextField(
              controller: _nameController,
              label: 'Full Name',
              icon: Icons.person_outline,
            ),
            const SizedBox(height: 16),

            // 2. Email Address
            _buildTextField(
              controller: _emailController,
              label: 'Email Address',
              icon: Icons.mail_outline,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),

            // 3. Phone Number
            _buildTextField(
              controller: _phoneController,
              label: 'Phone Number',
              icon: Icons.phone_outlined,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: 16),

            
            DropdownButtonFormField<String>(
              value: _selectedGender,
              decoration: InputDecoration(
                labelText: 'Gender',
                prefixIcon: Icon(Icons.people_outline, color: Colors.blueGrey),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(10),
                  borderSide: BorderSide(color: Colors.blueAccent),
                ),
              ),
              items: ['Male', 'Female', 'Other'].map((String gender) {
                return DropdownMenuItem<String>(
                  value: gender,
                  child: Text(gender),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedGender = newValue;
                });
              },
            ),
            const SizedBox(height: 16),

            // 5. Date of Birth
            _buildTextField(
              controller: _dobController,
              label: 'Date of Birth',
              icon: Icons.calendar_today_outlined,
             
              
              onTap: () async {
               DateTime? pickedDate=await
               showDatePicker(context: context,
               initialDate: DateTime.now(),
                firstDate: DateTime(1950),
                 lastDate: DateTime.now(),);
                 if(pickedDate !=null){
                  setState(() {
                    _dobController.text =
                    '${pickedDate.day}-${pickedDate.month}-${pickedDate.year}';
                  });
                 }
              },
            ),

            const SizedBox(height: 24), 

            
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      setState(() {
                        _nameController.clear();
                        _emailController.clear();
                        _phoneController.clear();
                        _dobController.clear();
                        _selectedGender =null;

                      });
                    },
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: BorderSide(color: Colors.red.withOpacity(0.5)),
                      padding: EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Text('Clear'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () async {
                      final prefs =await
                      SharedPreferences.getInstance();
                       await prefs.setString('userName', _nameController.text);
                     await prefs.setString('userEmail', _emailController.text);
                     await prefs.setString('userPhone', _phoneController.text);
                     await prefs.setString('userGender', _selectedGender ?? "Female");
                     await prefs.setString('userDOB', _dobController.text);

                     setState(() {
                       globalUserName =_nameController.text;
                       globalEmail =_emailController.text;
                       globalPhone =_phoneController.text;
                       globalGender =_selectedGender ?? 'Female';
                       globalDOB =_dobController.text;
                     });
                     
                     Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blueAccent,
                      padding: EdgeInsets.symmetric(vertical: 16),
                      elevation: 0,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: Text('Save'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

 
  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType? keyboardType,
    VoidCallback? onTap,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      readOnly: onTap != null, 
      onTap: onTap,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: Colors.blueGrey),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide(color: Colors.blueAccent),
        ),
      ),
    );
  }
}