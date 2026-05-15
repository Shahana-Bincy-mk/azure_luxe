import 'package:flutter/material.dart';

class SafaTravelsPage extends StatefulWidget {
  const SafaTravelsPage({super.key});

  @override
  State<SafaTravelsPage> createState() => _SafaTravelsPageState();
}

class _SafaTravelsPageState extends State<SafaTravelsPage> {
  
  List<Map<String, dynamic>> vehicleList = [
    {
      "name": "Maruti Suzuki Ertiga",
      "type": "Budget MUV",
      "price": "₹2500",
      "capacity": "7 Seater",
      "imagePath": "assets/maruthi.jpg",
      "rating": 4.7,
    },
    {
      "name": "Suzuki Swift",
      "type": "Hatchback",
      "price": "₹1500",
      "capacity": "4 Seater",
      "imagePath": "assets/suzuki.jpg",
      "rating": 4.5,
    },
  ];

  
  void _addNewVehicle() {
    String name = "";
    String type = "";
    String price = "";
     String image="";
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Vehicle to Safa Travels"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: const InputDecoration(labelText: "Vehicle Name"),
              onChanged: (v) => name = v,
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Type "),
              onChanged: (v) => type = v,
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Price per Day"),
             
              onChanged: (v) => price = v,
            ),
            TextField(
              decoration: const InputDecoration(labelText: "Imagepatg"),
              
              onChanged: (v) => image = v,
            ), 
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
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
        title: const Text('Safa Travels Inventory', 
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
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  car['imagePath'], 
                  width: 70, 
                  height: 50, 
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                    const Icon(Icons.directions_car, size: 40),
                ),
              ),
              title: Text(car['name'], 
                style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${car['type']} • ${car['price']}\n${car['capacity']}"),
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