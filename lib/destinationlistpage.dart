import 'package:flutter/material.dart';


class DestinationModel {
  final String name, location, imagePath;
  final double rating;

  DestinationModel({
    required this.name,
    required this.location,
    required this.imagePath,
    required this.rating,
  });
}

class DestinationListPage extends StatefulWidget {
  const DestinationListPage({super.key});

  @override
  State<DestinationListPage> createState() => _DestinationListPageState();
}

class _DestinationListPageState extends State<DestinationListPage> {
  
  List<DestinationModel> destinations = [
    DestinationModel(name: "Athirappilly", location: "Thrissur, Kerala", imagePath: "assets/athira.jpg", rating: 4.9),
    DestinationModel(name: "Chinnar", location: "Idukki, Kerala", imagePath: "assets/chinnar.jpg", rating: 4.9),
    DestinationModel(name: "Pythalmala", location: "Kannur, Kerala", imagePath: "assets/pythalmala.jpg", rating: 4.6),
    DestinationModel(name: "Fort Kochi", location: "Ernakulam, Kerala", imagePath: "assets/fort.jpg", rating: 4.8),
    DestinationModel(name: "Muzhappilangad Beach", location: "Kannur, Kerala", imagePath: "assets/muzhappilangadi.jpg", rating: 4.7),
    DestinationModel(name: "Anamudi", location: "Munnar, Idukki", imagePath: "assets/munnar.jpg", rating: 4.9),
    DestinationModel(name: "Nelliampathy", location: "Palakkad, Kerala", imagePath: "assets/neya.jpg", rating: 4.5),
    DestinationModel(name: "Meesapulimala", location: "Munnar, Idukki", imagePath: "assets/Meesapulimala.jpg", rating: 4.8),
    DestinationModel(name: "Ranipuram", location: "Kasaragod, Kerala", imagePath: "assets/ranipuram.jpg", rating: 4.7),
    DestinationModel(name: "Vagamon Hills", location: "Idukki, Kerala", imagePath: "assets/vaga.jpg", rating: 4.6),
    DestinationModel(name: "Kovalam Beach", location: "Thiruvanathapuram, Kerala", imagePath: "assets/kovalam.jpg", rating: 4.9),
    DestinationModel(name: "Varkala Beach", location: "Thiruvanathapuram, Kerala", imagePath: "assets/vvkala.jpg", rating: 4.8),
    DestinationModel(name: "Eravikulam", location: "Munnar, Idukki", imagePath: "assets/eravikulam.jpg", rating: 4.7),
    DestinationModel(name: "Thekkady", location: "Idukki, Kerala", imagePath: "assets/thekk.jpg", rating: 4.5),
    DestinationModel(name: "Bekal Fort", location: "Kasaragod, Kerala", imagePath: "assets/bekal.jpg", rating: 4.6),
    DestinationModel(name: "Silent Valley", location: "Palakkad, Kerala", imagePath: "assets/silent.jpg", rating: 4.9),
    DestinationModel(name: "Wayanad", location: "Kerala, India", imagePath: "assets/waya.jpg", rating: 4.7),
    DestinationModel(name: "Kozhikode Beach", location: "Kozhikode, Kerala", imagePath: "assets/kozhikod.jpg", rating: 4.7),
  ];

  
  void _addNewDestination() {
    String name = "";
    String location = "";
    String image = "";
    double rating = 0.0;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Add New Destination"),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(decoration: const InputDecoration(labelText: "Place Name"), onChanged: (v) => name = v),
            TextField(decoration: const InputDecoration(labelText: "Location"), onChanged: (v) => location = v),
            TextField(decoration: const InputDecoration(labelText: "Image Path"), onChanged: (v) => image = v),
            TextField(decoration: const InputDecoration(labelText: "Rating (e.g. 4.5)"), keyboardType: TextInputType.number, onChanged: (v) => rating = double.tryParse(v) ?? 0.0),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              setState(() {
                destinations.add(DestinationModel(
                    name: name,
                    location: location,
                    imagePath: image,
                    rating: rating));
              });
              Navigator.pop(context);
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
        title: const Text('Azure Luxe Destinations',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xFF1E3A5F),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(15),
        itemCount: destinations.length,
        itemBuilder: (context, index) {
          final place = destinations[index];
          return Card(
            elevation: 3,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
            child: ListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.asset(
                  place.imagePath,
                  width: 65,
                  height: 65,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => const Icon(Icons.image, size: 40),
                ),
              ),
              title: Text(place.name, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text("${place.location}\n⭐ ${place.rating}"),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                onPressed: () {
                  setState(() {
                    destinations.removeAt(index);
                  });
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addNewDestination,
        backgroundColor: const Color(0xFF1E3A5F),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}