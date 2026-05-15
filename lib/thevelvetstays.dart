import 'package:flutter/material.dart';

class VelvetStaysPage extends StatefulWidget {
  const VelvetStaysPage({super.key});

  @override
  State<VelvetStaysPage> createState() => _VelvetStaysPageState();
}

class _VelvetStaysPageState extends State<VelvetStaysPage> {
  
  
  List<Map<String, dynamic>> hotelList = [
    {
      "name": "Backpackers Inn",
      "location": "Fort Kochi, Kerala",
      "price": "₹1200",
      "rating": "4.2",
      "imagePath": "assets/inn.jpg",
      "category": "Budget",
    },
    {
      "name": "Travelers Lodge",
      "location": "Calicut, Kerala",
      "price": "₹1500",
      "rating": "4.0",
      "imagePath": "assets/lodge.jpg",
      "category": "Budget",
    },
    {
      "name": "City Stay Hotel",
      "location": "Trivandrum, Kerala",
      "price": "₹1800",
      "rating": "4.3",
      "imagePath": "assets/sity.jpg",
      "category": "Budget",
    },
    {
      "name": "Green Leaf Stay",
      "location": "Idukki, Kerala",
      "price": "₹2000",
      "rating": "4.4",
      "imagePath": "assets/leaf.jpg",
      "category": "Budget",
    },
    {
      "name": "Lavender Stay",
      "location": "Palakkad, Kerala",
      "price": "₹1500",
      "rating": "4.1",
      "imagePath": "assets/lavander.jpg",
      "category": "Budget",
    },
  ];

 
  void _addNewStay() {
    String name = "";
    String location = "";
    String price = "";
    String image = "";      
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Stay"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(decoration: const InputDecoration(labelText: "Hotel Name"),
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
        title: const Text('The Velvet Stays Inventory', 
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E3A5F),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: hotelList.length,
        itemBuilder: (context, index) {
          final hotel = hotelList[index];
          return Card(
            elevation: 4,
            margin: const EdgeInsets.only(bottom: 15),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  hotel['imagePath'], 
                  width: 80, 
                  height: 60, 
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => 
                    const Icon(Icons.apartment, size: 40, color: Colors.blueGrey),
                ),
              ),
              title: Text(hotel['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(hotel['location']),
                  Text("${hotel['price']} / Night", 
                    style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w600)),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  setState(() {
                    hotelList.removeAt(index); 
                  });
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewStay, 
        backgroundColor: const Color(0xFF1E3A5F),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}