import 'package:azure_luxe/bookingpage.dart';
import 'package:azure_luxe/global_or_sate.dart';
import 'package:azure_luxe/reviewspage.dart';
import 'package:azure_luxe/saved.dart';
import 'package:azure_luxe/saved_model.dart';
import 'package:flutter/material.dart';

class Vythiri extends StatefulWidget {
  @override
  State<Vythiri> createState() => _VythiriState();
}

class _VythiriState extends State<Vythiri> {
  
  final String name ="Vythiri Resort";

  final String location = "Wayanad, Kerala";

  final String imagePath ="assets/vythiri.jpg" ;

  final String category= "Resort";

  final String description = """Vythiri Resort is a stunning jungle getaway nestled deep within the lush tropical rainforests of Wayanad. This eco-friendly resort offers a unique opportunity to live amidst towering trees and flowing mountain streams, creating a peaceful sanctuary away from the city's hustle. The architecture seamlessly blends with the natural landscape, featuring iconic tree houses and spacious villas equipped with private pools. Guests can enjoy the cool climate of the Western Ghats while listening to the sounds of the forest, making it an ideal destination for honeymooners and nature enthusiasts. The resort's focus on authentic Kerala hospitality and its commitment to preserving the environment ensure a truly immersive wilderness experience.""";

  final double price = 12000;

 final double rating = 4.8;
bool isSaved=false;
  @override
  void initState() {
  super.initState();
  
  
  loadData().then((value) {
    setState(() {
      
  
  
  
      isSaved = savedPlaces.any((item) => item.name =="Vythiri Resort" );
    });
  });
}

  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
       leading: Padding(
          padding: const EdgeInsets.all(8.0),
          child: CircleAvatar(
            backgroundColor: Colors.black45,
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ),
        actions: [
          Padding(padding: const
          EdgeInsets.only(right: 10.0),
          child: CircleAvatar(
            backgroundColor: Colors.black45,
            child: IconButton(
               icon: Icon(
    isSaved ? Icons.favorite : Icons.favorite_border,
    color: isSaved ? Colors.red : Colors.white, 
  ),
  onPressed: () async{
     setState(() {
      isSaved = !isSaved; 
      if (isSaved) {
     
      savedPlaces.add(SavedModel(
        name:"Vythiri Resort" , 
        image: "assets/vythiri.jpg"  , 
        location:"Wayanad, Kerala",
         Price: 12000,
       
      ));
    }
    else {
      
      savedPlaces.removeWhere((item) => item.name =="Vythiri Resort");
    }
  });
  await saveData();

    if(isSaved){
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Saved to Wishlist!")),
      );
    } 
  },
            ),
            ),)
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image Header
            Container(
              height: 380,
              width: double.infinity,
              decoration: BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(imagePath),
                  fit: BoxFit.cover,
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title, Location and Rating
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            category,
                            style: TextStyle(fontSize: 18,color: Colors.blue),
                          ),
                          Row(
                            children: [
                              Icon(Icons.location_on, color: Colors.blue, size: 18),
                              SizedBox(width: 4),
                              Text(location, style: TextStyle(color: Colors.grey[700], fontSize: 16)),
                            ],
                          ),
                        ],
                      ),
                      InkWell(onTap: () {
                         Navigator.push(context, MaterialPageRoute(builder: (context)=>ReviewsPage()));
                      },
                      child: 
                      Column(
                        children: [
                          Icon(Icons.star, color: Colors.amber, size: 28),
                          Text("$rating", style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                          Text("Reviews",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blue,
                            
                          ),)
                        ],
                      ),)
                    ],
                  ),
                  
                  SizedBox(height: 30),

                  // Description Section
                  Text(
                    "Highlights",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 16, 
                      height: 1.6, 
                      color: Colors.black87,
                      letterSpacing: 0.5,
                    ),
                  ),

                  SizedBox(height: 40),

                  // Price and Booking
                  Container(
                    padding: EdgeInsets.all(15),
                    
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                           
                            Text(
                              "₹${price.toInt()}/ nigth",
                              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, 
                              color: Colors.blue),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=>BookingPage(
                              destinationName: "Vythiri Resort",
                              pricePerPerson:"12000"
                               ,category: "hotel",
                            )));
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.blue,
                            padding: EdgeInsets.symmetric(horizontal: 35, vertical: 15),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                          ),
                          child: Text("Book Now", style: TextStyle(color: Colors.white, fontSize: 18)),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}