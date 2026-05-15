
import 'package:flutter/material.dart';
import 'package:azure_luxe/luxurysedanspage.dart';
import 'package:azure_luxe/safatravelspage.dart';
import 'package:azure_luxe/elitemotorspage.dart';
class VehicleOwnersPage extends StatelessWidget {
  const VehicleOwnersPage({super.key});

  @override
  Widget build(BuildContext context) {
   
    final List<Map<String, String>> owners = [
      {'name': 'Luxury Sedans', 'image': 'assets/lu.jpg'},
      {'name': 'Safa Travels', 'image': 'assets/sa.jpg'},
      {'name': 'Elite Motors', 'image': 'assets/em.jpg'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Vehicle Owners',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF1E3A5F),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: ListView.builder(
          itemCount: owners.length,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Widget nextPage;

  switch (index) {

    case 0:
      nextPage = const LuxurySedansPage();
      break;

    case 1:
      nextPage = const SafaTravelsPage();
      break;

    case 2:
      nextPage = const EldorMotorsPage  ();
      break;

    default:
      nextPage = const LuxurySedansPage();
  }

  Navigator.push(
    context,
    MaterialPageRoute(
      builder: (context) => nextPage,
    ),
  );
                print("${owners[index]['name']} selected");
              },
              child: Container(
                margin: const EdgeInsets.only(bottom: 20),
                width: double.infinity,
                height: 230, 
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  image: DecorationImage(
                    image: AssetImage(owners[index]['image']!),
                    fit: BoxFit.cover,
                    colorFilter: ColorFilter.mode(
                      Colors.black.withOpacity(0.5),
                      BlendMode.darken,
                    ),
                  ),
                ),
                child: Center(
                  child: Text(
                    owners[index]['name']!,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}