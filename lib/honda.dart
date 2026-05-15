import 'package:azure_luxe/bookingpage.dart';
import 'package:azure_luxe/global_or_sate.dart';
import 'package:azure_luxe/reviewspage.dart';
import 'package:azure_luxe/saved.dart';
import 'package:azure_luxe/saved_model.dart';
import 'package:flutter/material.dart';

class Honda extends StatefulWidget {
  @override
  State<Honda> createState() => _HondaState();
}

class _HondaState extends State<Honda> {
  
  final String name ="Honda City";

  final String  type= "Premium Sedan";

  final String imagePath = "assets/honda.jpg" ;

  final String description = """ The Honda City is a legendary premium sedan known for its elegant design and sophisticated comfort. Perfectly accommodating up to five passengers, it offers a luxurious cabin with ample legroom and an advanced climate control system. Prioritizing passenger safety, it comes equipped with multiple airbags and top-notch safety features. Whether for business trips or small family outings, the Honda City provides a smooth and prestigious travel experience.""";

  final double price = 2500;

  final String capacity= "5 Seater";

  final String owner="Luxury Sedans" ;

  final double rating = 4.8;
  bool isSaved =false;

  @override
  void initState() {
  super.initState();
  
  
  loadData().then((value) {
    setState(() {
      
      isSaved = savedPlaces.any((item) => item.name =="Honda City" );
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
        name:"Honda City" , 
        image:  "assets/honda.jpg"  , 
        location: "Premium Sedan",
         Price: 2500,
       
      ));
    }
    else {
      
      savedPlaces.removeWhere((item) => item.name =="Honda City");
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
                               destinationName: "Honda City" ,
                              pricePerPerson:"2500"
                              ,category: "transport",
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