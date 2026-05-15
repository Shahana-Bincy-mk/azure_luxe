import 'package:flutter/material.dart';

class Hopage extends StatefulWidget {
  const Hopage({super.key});

  @override
  State<Hopage> createState() => _HotelsOwnersPageState();
}

class _HotelsOwnersPageState extends State<Hopage> {
 
  List<Map<String, String>> owners = [
    {'name': 'Azure Horizons', 'image': 'assets/ah.jpg'},
    {'name': 'Emerald Estates', 'image': 'assets/ee.jpg'},
    {'name': 'The Velvet Stays', 'image': 'assets/th.jpg'},
  ];

  
  void _addNewHotelOwner() {
    String name = "";
    String image = "";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Hotel Owner"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: "Hotel/Owner Name"),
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
                    'image': image.isEmpty ? 'assets/hotel_default.jpg' : image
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
          'Hotel Owners Management',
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
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.hotel, size: 40),
                ),
              ),
              title: Text(
                owner['name']!,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
              subtitle: const Text("Premium Hospitality Partner"),
              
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
        onPressed: _addNewHotelOwner,
        backgroundColor: const Color(0xFF1E3A5F),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  
  void _confirmDelete(int index) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Remove Owner"),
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
            child: const Text("Yes", style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}