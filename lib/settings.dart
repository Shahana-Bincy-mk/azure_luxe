import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  @override
  _SettingsPageState createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _isNotificationEnabled = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          const SizedBox(height: 10),
          
          
          
          
          

          // 2. Notifications
          _buildSettingsTile(
            icon: Icons.notifications_none_rounded,
            title: "Notifications",
            trailing: Switch(
              value: _isNotificationEnabled,
              activeColor: Colors.blueAccent,
              onChanged: (value) {
                setState(() {
                  _isNotificationEnabled = value;
                });
              },
            ),
          ),

          // 3. Privacy
          _buildSettingsTile(
            icon: Icons.lock_outline_rounded,
            title: "Privacy",
            onTap: () {
   
            },
          ),

          // 4. Language
          _buildSettingsTile(
            icon: Icons.language_rounded,
            title: "Language",
            subtitle: "English",
            onTap: () {
           
            },
          ),

          // 5. Password
          _buildSettingsTile(
            icon: Icons.security_rounded,
            title: "Password",
            onTap: () {
             
            },
          ),

          // 6. About
          _buildSettingsTile(
            icon: Icons.info_outline_rounded,
            title: "About",
            onTap: () {
              showAboutDialog(
                context: context,
                applicationName: "Azure Luxe",
                applicationVersion: "1.0.0",
                applicationIcon: const Icon(Icons.travel_explore, color: Colors.blueAccent),
                children: [
                  const Text("Azure Luxe is your ultimate travel companion."),
                ],
              );
            },
          ),

          const SizedBox(height: 40),

         
          
        ],
      ),
    );
  }

  
  Widget _buildSettingsTile({
    required IconData icon,
    required String title,
    String? subtitle,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.blueAccent.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: Colors.blueAccent, size: 24),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500),
      ),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: trailing ?? const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}