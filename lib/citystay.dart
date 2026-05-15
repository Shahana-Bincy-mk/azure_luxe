import 'package:azure_luxe/bookingpage.dart';
import 'package:azure_luxe/global_or_sate.dart';
import 'package:azure_luxe/reviewspage.dart';
import 'package:azure_luxe/saved.dart';
import 'package:azure_luxe/saved_model.dart';
import 'package:flutter/material.dart';

class Citystay extends StatefulWidget {
  @override
  State<Citystay> createState() => _CitystayState();
}

class _CitystayState extends State<Citystay> {
  
  final String name = "City Stay Hotel";

  final String location = "Trivandrum, Kerala";

  final String imagePath = "assets/sity.jpg";

  final String category= "Budget";

  final String description = """Located in the vibrant heart of Kerala’s capital, our City Stay hotels in Trivandrum offer the perfect base for both business and leisure travelers. Strategically positioned near major landmarks like the Padmanabhaswamy Temple, the Secretariat, and the Central Railway Station, these hotels combine urban convenience with exceptional comfort. Guests can enjoy modern rooms equipped with premium amenities, high-speed internet, and sophisticated dining options. Whether you are in the city for a quick business meeting or exploring the historic streets of Thiruvananthapuram, our city stay provides a seamless and comfortable experience amidst the bustling urban landscape.""";

  final double price = 1800;

 final double rating = 4.3;
 bool isSaved =false;

  @override
  void initState() {
  super.initState();
  
  
  loadData().then((value) {
    setState(() {
      
      isSaved = savedPlaces.any((item) => item.name =="City Stay Hotel" );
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
        name: "City Stay Hotel" , 
        image: "assets/sity.jpg" , 
        location: "Trivandrum, Kerala",
         Price: 1800,
       
      ));
    }
    else {
      
      savedPlaces.removeWhere((item) => item.name =="City Stay Hotel");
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
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> BookingPage(
                              destinationName:"City Stay Hotel",
                              pricePerPerson:"1800",
                              category: "hotel",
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