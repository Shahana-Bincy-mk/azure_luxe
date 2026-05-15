import 'package:flutter/material.dart';

class Vopage extends StatefulWidget {
  const Vopage({super.key});

  @override
  State<Vopage> createState() => _VehicleOwnersPageState();
}

class _VehicleOwnersPageState extends State<Vopage> {
  
  List<Map<String, String>> owners = [
    {'name': 'Luxury Sedans', 'image': 'assets/lu.jpg'},
    {'name': 'Safa Travels', 'image': 'assets/sa.jpg'},
    {'name': 'Elite Motors', 'image': 'assets/em.jpg'},
  ];

  
  void _addNewOwner() {
    String name = "";
    String image = "";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Vehicle Owner"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: "Owner/Company Name"),
              onChanged: (v) => name = v,
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Image Path (assets/...)"),
              onChanged: (v) => image = v,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              if (name.isNotEmpty) {
                setState(() {
                  owners.add({
                    'name': name, 
                    'image': image.isEmpty ? 'assets/default.jpg' : image
                  });
                });
                Navigator.pop(context);
              }
            },
            child: const Text("Add"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vehicle Owners Management',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1E3A5F),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: owners.length,
        itemBuilder: (context, index) {
          final owner = owners[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  owner['image']!,
                  width: 60,
                  height: 60,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.person, size: 40),
                ),
              ),
              title: Text(
                owner['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: const Text("Verified Partner"),
              
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: () {
                 
                  _confirmDelete(index);
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewOwner,
        backgroundColor: const Color(0xFF1E3A5F),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  
  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Delete Owner"),
        content: Text("Are you sure you want to remove ${owners[index]['name']}?"),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("No")),
          TextButton(
            onPressed: () {
              setState(() {
                owners.removeAt(index);
              });
              Navigator.pop(context);
            }, 
            child: const Text("Yes", style: TextStyle(color: Colors.red))
          ),
        ],
      ),
    );
  }
}