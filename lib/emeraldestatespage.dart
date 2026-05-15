import 'package:flutter/material.dart';

class EmeraldEstatesPage extends StatefulWidget {
  const EmeraldEstatesPage({super.key});

  @override
  State<EmeraldEstatesPage> createState() => _EmeraldEstatesPageState();
}

class _EmeraldEstatesPageState extends State<EmeraldEstatesPage> {
  
  
  List<Map<String, dynamic>> villaList = [
    {
      "name": "Luxe Villa",
      "location": "Munnar, Kerala",
      "price": "₹12000",
      "rating": "4.9",
      "imagePath": "assets/villamunnar.jpg",
      "category": "Villas",
    },
    {
      "name": "Cloud9 Villa",
      "location": "Vagamon, Kerala",
      "price": "₹10000",
      "rating": "4.8",
      "imagePath": "assets/cloud9.jpg",
      "category": "Villas",
    },
    {
      "name": "The Heritage Villa",
      "location": "Thrissur, Kerala",
      "price": "₹9500",
      "rating": "4.7",
      "imagePath": "assets/the.jpg",
      "category": "Villas",
    },
    {
      "name": "Private Pool Villa",
      "location": "Marari, Kerala",
      "price": "₹15000",
      "rating": "5.0",
      "imagePath": "assets/private.jpg",
      "category": "Villas",
    },
    {
      "name": "Sunset Villa",
      "location": "Kovalam, Kerala",
      "price": "₹11000",
      "rating": "4.8",
      "imagePath": "assets/lam.jpg",
      "category": "Villas",
    },
  ];

  
  void _addNewVilla() {
    String name = "";
    String location = "";
    String price = "";
    String image = "";      
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Villa"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(decoration: const InputDecoration(labelText: "Villa Name"), 
              onChanged: (v) => name = v),
              TextField(decoration: const InputDecoration(labelText: "Location"),
               onChanged: (v) => location = v),
              TextField(decoration: const InputDecoration(labelText: "Price per Night"),
               onChanged: (v) => price = v),
              TextField(decoration: const InputDecoration(labelText: "Image Path"),
               onChanged: (v) => image = v),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
             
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
        title: const Text('Emerald Estates Inventory', 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E3A5F),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: villaList.length,
        itemBuilder: (context, index) {
          final villa = villaList[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  villa['imagePath'], 
                  width: 80, 
                  height: 60, 
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                    const Icon(Icons.holiday_village, size: 40, color: Colors.green),
                ),
              ),
              title: Text(villa['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(villa['location']),
                  Text("${villa['price']} / Night", 
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w600)),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  setState(() {
                    villaList.removeAt(index); 
                  });
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewVilla, 
        backgroundColor: const Color(0xFF1E3A5F),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}