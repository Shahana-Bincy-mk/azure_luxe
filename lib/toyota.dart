import 'package:azure_luxe/bookingpage.dart';
import 'package:azure_luxe/global_or_sate.dart';
import 'package:azure_luxe/reviewspage.dart';
import 'package:azure_luxe/saved.dart';
import 'package:azure_luxe/saved_model.dart';
import 'package:flutter/material.dart';

class Toyota extends StatefulWidget {
  @override
  State<Toyota> createState() => _ToyotaState();
}

class _ToyotaState extends State<Toyota> {
  
  final String name = "Toyota Rumion" ;

  final String  type= "New MUV";

  final String imagePath ="assets/rumion.jpg" ;

  final String description = """ The Toyota Rumion is a premium 7-seater MUV that combines Toyota's legendary reliability with superior travel comfort. Designed for perfect family getaways, it features a spacious cabin with flexible seating and an efficient AC system with rear vents for a pleasant journey. It comes equipped with advanced safety features, including up to six airbags, ensuring peace of mind on every trip. With its stylish design and smooth performance, the Rumion is an excellent choice for a high-quality travel experience.""";

  final double price = 2900;

  final String capacity= "7 Seater";

  final String owner="Elite Motors" ;

  final double rating = 4.5;
bool isSaved=false;
  @override
   void initState() {
  super.initState();
  
  
  loadData().then((value) {
    setState(() {
      
  
  
 
      isSaved = savedPlaces.any((item) => item.name =="Toyota Rumion" );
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
        name:"Toyota Rumion" , 
        image: "assets/rumion.jpg"   , 
        location:"New MUV",
         Price: 2900,
       
      ));
    }
    else {
      
      savedPlaces.removeWhere((item) => item.name =="Toyota Rumion");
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
                            style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            type,
                            style: TextStyle(fontSize: 14,color: Colors.grey[600]),
                          ),
                          Row(
                            children: [
                             
                          const Icon(Icons.person_pin, color: Colors.blue, size: 20),
                          Text(" Owned by: $owner", style: const TextStyle(fontWeight: FontWeight.w500)),
                            ],
                          ),
                          SizedBox(height: 25,),
                          Container(
                            padding: EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.blue[50],
                              borderRadius: BorderRadius.circular(10)
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.event_seat,color: Colors.blue,),
                                SizedBox(width: 8,),
                                Text(capacity,style: TextStyle(fontWeight: FontWeight.bold,
                                color: Colors.blue
                                ),)
                              ],
                            ),
                          )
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
                    "Vehicle Specifications",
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
                              "₹${price.toInt()}",
                              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, 
                              color: Colors.blue),
                            ),
                          ],
                        ),
                        ElevatedButton(
                          onPressed: () {
                            Navigator.push(context, MaterialPageRoute(builder: (context)=> BookingPage(
                              destinationName: "Toyota Rumion",
                              pricePerPerson:"2900"
                               ,category:  "transport"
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