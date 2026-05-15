import 'package:azure_luxe/destinationlistpage.dart';
import 'package:azure_luxe/hopage.dart';
import 'package:azure_luxe/hotelsownerpage.dart';
import 'package:azure_luxe/vehicleownerpage.dart';
import 'package:azure_luxe/vopage.dart';
import 'package:azure_luxe/viewreviewpage.dart';
import 'package:flutter/material.dart';




class AzureLuxeAdmin extends StatelessWidget {
  const AzureLuxeAdmin({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Welcome Admin',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor:  Color(0xFF1E3A5F),
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.white),
        actions: [
          IconButton(
            icon: const Icon(Icons.rate_review_outlined),
            onPressed: () {
               Navigator.push(context, MaterialPageRoute(builder: (context) =>ViewReviewPage ()));
              print("Review Page Selected");
            },
            tooltip: 'View Reviews',
          ),
          const SizedBox(width: 10),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 30.0),
        child: Column(
          children: [
           
            AdminCategoryCard(
              title: 'Destinations List',
              imageUrl: 'assets/bbeach.jpg', 
              onTap: () {
                print("Destinations Selected");
                 Navigator.push(context, MaterialPageRoute(builder: (context) =>DestinationListPage()));
              },
            ),

            const SizedBox(height: 20),

            
            AdminCategoryCard(
              title: 'Vehicles Owner',
              imageUrl: 'assets/toyotainnova.jpg', 
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) =>Vopage()));
                print("Vehicles Owner Selected");
              },
            ),

            const SizedBox(height: 20),

            
            AdminCategoryCard(
              title: 'Hotels Owner',
              imageUrl: 'assets/the.jpg', 
              onTap: () {
                 Navigator.push(context, MaterialPageRoute(builder: (context) => Hopage()));
                print("Hotels Owner Selected");
              },
            ),
          ],
        ),
      ),
    );
  }
}


class AdminCategoryCard extends StatelessWidget {
  final String title;
  final String imageUrl;
  final VoidCallback onTap;

  const AdminCategoryCard({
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
        height: 160, 
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(imageUrl),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.45), 
              BlendMode.darken,
            ),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.1),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Center(
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.1,
            ),
          ),
        ),
      ),
    );
  }
}