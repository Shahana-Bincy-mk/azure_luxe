import 'package:azure_luxe/hotelsownerpage.dart';
import 'package:azure_luxe/vehicleownerpage.dart';
import 'package:azure_luxe/viewreviewpage.dart';
import 'package:flutter/material.dart';

class Ownerpage extends StatelessWidget {
  const Ownerpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
     appBar: AppBar(
        title: const Text(
          'Welcome Owner',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Color(0xFF1E3A5F),
        centerTitle: true,
        elevation: 0,
         iconTheme: const IconThemeData(color: Colors.white),
           actions: [
          IconButton(
            icon: const Icon(Icons.rate_review_outlined),
            onPressed: () {
              
               Navigator.push(context, MaterialPageRoute(builder: (context) => ViewReviewPage()));
              print("Review Page Selected");
            },
            tooltip: 'View Reviews',
          ),
          const SizedBox(width: 10), 
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
        child: Column(
          children: [
            // Vehicles Card with Image
            CategoryCard(
              title: 'Vehicles',
              imageUrl: 'assets/toyotainnova.jpg', 
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) => VehicleOwnersPage ()));
                print("Vehicles Selected");
              },
            ),

            const SizedBox(height: 20),

            // Hotels Card with Image
            CategoryCard(
              title: 'Hotels',
              imageUrl: 'assets/the.jpg', 
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) => HotelsOwnersPage ()));
                print("Hotels Selected");
              },
            ),
          ],
        ),
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final VoidCallback onTap;

  const CategoryCard({
    required this.title,
    required this.imageUrl,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 180, 
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(imageUrl), 
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.4),
              BlendMode.darken,
            ),
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Colors.white, 
              letterSpacing: 1.2,
            ),
          ),
        ),
      ), 
    );
  }
}