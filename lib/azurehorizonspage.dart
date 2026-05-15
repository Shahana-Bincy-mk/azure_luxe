import 'package:flutter/material.dart';

class AzureHorizonsPage extends StatefulWidget {
  const AzureHorizonsPage({super.key});

  @override
  State<AzureHorizonsPage> createState() => _AzureHorizonsPageState();
}

class _AzureHorizonsPageState extends State<AzureHorizonsPage> {
  
 
  List<Map<String, dynamic>> hotelList = [
    {
      "name": "Grand Azure Resort",
      "location": "Kochi, Kerala",
      "price": "₹7500",
      "rating": "4.8",
      "imagePath": "assets/kochiazuer.jpg",
      "category": "Resorts",
    },
    {
      "name": "Ocean Blue Resort",
      "location": "Varkala, Kerala",
      "price": "₹8000",
      "rating": "4.9",
      "imagePath": "assets/blue.jpg",
      "category": "Resorts",
    },
    {
      "name": "Green Valley Resort",
      "location": "Munnar, Kerala",
      "price": "₹6500",
      "rating": "4.7",
      "imagePath": "assets/green.jpg",
      "category": "Resorts",
    },
    {
      "name": "Zuri Kumarakom Resort",
      "location": "Kottayam, Kerala",
      "price": "₹15000",
      "rating": "4.9",
      "imagePath": "assets/zuri.jpg",
      "category": "Resorts",
    },
    {
      "name": "Vythiri Resort",
      "location": "Wayanad, Kerala",
      "price": "₹12000",
      "rating": "4.8",
      "imagePath": "assets/vythiri.jpg",
      "category": "Resorts",
    },
  ];

 
  void _addNewHotel() {
    String name = "";
    String location = "";
    String price = "";
    String image = "";      
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Resort"),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(decoration: const InputDecoration(labelText: "Resort Name"),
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
        title: const Text('Azure Horizons Inventory', 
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
                    const Icon(Icons.hotel, size: 40, color: Colors.grey),
                ),
              ),
              title: Text(hotel['name'], style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(hotel['location']),
                  Text("${hotel['price']} / Night", style: const TextStyle(color:
                   Colors.green, fontWeight: FontWeight.w600)),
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
        onPressed: _addNewHotel, 
        backgroundColor: const Color(0xFF1E3A5F) ,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}