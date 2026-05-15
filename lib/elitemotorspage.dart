import 'package:flutter/material.dart';

class EldorMotorsPage extends StatefulWidget {
  const EldorMotorsPage({super.key});

  @override
  State<EldorMotorsPage> createState() => _EldorMotorsPageState();
}

class _EldorMotorsPageState extends State<EldorMotorsPage> {
 
  List<Map<String, dynamic>> vehicleList = [
    {
      "name": "Mahindra XUV 700",
      "type": "Premium SUV",
      "price": "₹3800",
      "capacity": "7 Seater",
      "imagePath": "assets/xuv700.jpg",
      "rating": 4.7,
    },
    {
      "name": "Toyota Rumion",
      "type": "New MUV",
      "price": "₹2900",
      "capacity": "7 Seater",
      "imagePath": "assets/rumion.jpg",
      "rating": 4.5,
    },
  ];

 
  void _addNewVehicle() {
    String name = "";
    String type = "";
    String price = "";
    String image ="";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add Vehicle to Eldor Motors"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: const InputDecoration(labelText: "Vehicle Name"),
             onChanged: (v) => name = v),
            TextField(decoration: const InputDecoration(labelText: "Type "),
            onChanged: (v) => type = v),
            TextField(decoration: const InputDecoration(labelText: "Price per Day"),
             onChanged: (v) => price = v),
             TextField(decoration: const InputDecoration(labelText: "Imagepath"),
             onChanged: (v) => image = v),
          ],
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
        title: const Text('Eldor Motors Inventory', 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: Color(0xFF1E3A5F),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: vehicleList.length,
        itemBuilder: (context, index) {
          final car = vehicleList[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(car['imagePath'], width: 70, height: 50, fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.directions_car)),
              ),
              title: Text(car['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${car['type']} • ${car['price']}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  setState(() {
                    vehicleList.removeAt(index);
                  });
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewVehicle,
        backgroundColor: Color(0xFF1E3A5F),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}