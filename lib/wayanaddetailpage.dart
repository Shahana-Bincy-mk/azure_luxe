import 'package:azure_luxe/bookingpage.dart';
import 'package:azure_luxe/global_or_sate.dart';
import 'package:azure_luxe/reviewspage.dart';
import 'package:azure_luxe/saved.dart';
import 'package:azure_luxe/saved_model.dart';
import 'package:flutter/material.dart';

class WayanadDetailPage extends StatefulWidget {
  
  @override
  State<WayanadDetailPage> createState() => _WayanadDetailPageState();
}

class _WayanadDetailPageState extends State<WayanadDetailPage> {
  final String name = "Wayanad";

  final String location = "Kerala, India";

  final String imagePath = "assets/waya.jpg";

  final String description = """Wayanad is one of the most beautiful forest regions in Kerala. As part of the Western Ghats, this wildlife sanctuary is a natural habitat for elephants, tigers, and other rare species. A journey through the lush green and misty forest paths offers an unforgettable experience for nature lovers.""";

  final double price = 5000;

  final String offerDetails = "Exclusive Deal on Resort Booking";

  final String discountedPrice = "4200";

  final double rating = 4.7;
bool isSaved=false;
  @override
  void initState() {
  super.initState();
  
  
  loadData().then((value) {
    setState(() {
      
  
  
  final String  type= "New MUV";
      isSaved = savedPlaces.any((item) => item.name == "Wayanad");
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
        name:"Wayanad", 
        image:   "assets/waya.jpg"  , 
        location:"Kerala, India",
         Price: 5000,
       
      ));
    }
    else {
      
      savedPlaces.removeWhere((item) => item.name =="Wayanad");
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
              height: 400,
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
                          Row(
                            children: [
                              Icon(Icons.location_on, color: Color(0xFF2D5A27), size: 18),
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
                          Icon(Icons.star, color: Colors.amber, size: 24),
                          Text("$rating", style: TextStyle(fontWeight: FontWeight.bold)),
                           Text("Reviews",
                          style: TextStyle(
                            fontSize: 12,
                            color: Colors.blue,
                            
                          ),)
                        ],
                      ),)
                    ],
                  ),
                  
                  SizedBox(height: 20),

                  // Offer Section
                  if (offerDetails.isNotEmpty)
                    Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.orange[50],
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.orangeAccent),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.local_offer, color: Colors.orange, size: 20),
                          SizedBox(width: 10),
                          Text(offerDetails, style: TextStyle(color: Colors.orange[900], fontWeight: FontWeight.w500)),
                        ],
                      ),
                    ),

                  SizedBox(height: 25),

                  // Overview Section
                  Text(
                    "The Experience",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 12),
                  Text(
                    description,
                    style: TextStyle(fontSize: 16, height: 1.6, color: Colors.black87),
                  ),

                  SizedBox(height: 40),

                  // Price and Booking
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "₹${price.toInt()}",
                            style: TextStyle(
                              decoration: TextDecoration.lineThrough,
                              color: Colors.grey,
                              fontSize: 16,
                            ),
                          ),
                          Text(
                            "₹$discountedPrice",
                            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold,
                             color:Color(0xFF2D5A27)),
                          ),
                        ],
                      ),
                      ElevatedButton(
                        onPressed: () {
                          Navigator.push(context, MaterialPageRoute(builder: (context)=> BookingPage(
                             destinationName:"Wayanad",
                              pricePerPerson:"5000"
                              ,category: "place",
                          )));
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF2D5A27),
                          padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        child: Text("Book Now", style: TextStyle(color: Colors.white, fontSize: 18)),
                      ),
                    ],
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