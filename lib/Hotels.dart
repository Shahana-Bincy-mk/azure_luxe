import 'package:azure_luxe/citystay.dart';
import 'package:azure_luxe/cloud9.dart';
import 'package:azure_luxe/grand.dart';
import 'package:azure_luxe/green.dart';
import 'package:azure_luxe/heritage.dart';
import 'package:azure_luxe/inn.dart';
import 'package:azure_luxe/lavender.dart';
import 'package:azure_luxe/leaf.dart';
import 'package:azure_luxe/lodge.dart';
import 'package:azure_luxe/luxe.dart';
import 'package:azure_luxe/ocean.dart';
import 'package:azure_luxe/private.dart';
import 'package:azure_luxe/sunset.dart';
import 'package:azure_luxe/vythiri.dart';
import 'package:azure_luxe/zuri.dart';
import 'package:flutter/material.dart';
import 'hotel_model.dart'; 


class Hotels extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<Hotels> {
  
  String selectedCategory = "All";

  @override
  Widget build(BuildContext context) {
    
    List<Hotel> filteredHotels = selectedCategory == "All"
        ? hotelList
        : hotelList.where((h) => h.category == selectedCategory).toList();

    return Scaffold(
      backgroundColor: Colors.white,
      
      
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Text("Find Your Stay", style: TextStyle(color: Colors.black,
             fontWeight: FontWeight.bold, )),
          ],
        ),
        
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          
          Padding(
            padding: EdgeInsets.all(16.0),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 5)],
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search hotels...",
                  prefixIcon: Icon(Icons.search, color: Colors.grey),
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(vertical: 15),
                ),
                 onSubmitted: (value) {
              String query =
              value .toLowerCase().trim();
              switch(query){
              case "grand azure resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Grand()));
      break;
       case "ocean blue resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Ocean()));
      break;
      case"green valley resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Green()));
      break;
     
      case"zuri kumarakom resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Zuri()));
      break;
      case "vythiri resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Vythiri()));
      break;
      case"luxe villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Luxe()));
      break;
       case"cloud9 villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Cloud9()));
      break;
       case"the heritage villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Heritage()));
      break;
       case "private pool villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Private()));
      break;
       case"sunset villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Sunset()));
      break;
       case "backpackers inn":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Inn()));
      break;
       case"travelers lodge":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Lodge()));
      break;
       case "city stay hotel":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Citystay()));
      break;
       case "green leaf stay":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Leaf()));
      break;
       case "lavender stay":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Lavender()));
      break;    
     default:
     ScaffoldMessenger.of(context).showSnackBar( 
      SnackBar(content: Text("Page not found"))
     );
      

              }
            },
              ),
            ),
          ),

         
          Container(
            height: 50,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 16),
              children: [
                _buildCategoryItem("All"),
                _buildCategoryItem("Resorts"),
                _buildCategoryItem("Villas"),
                _buildCategoryItem("Budget"),
              ],
            ),
          ),

          SizedBox(height: 10),

         
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.all(16),
              itemCount: filteredHotels.length,
              itemBuilder: (context, index) {
                return _buildHotelCard(filteredHotels[index]);
              },
            ),
          ),
        ],
      ),
    );
  }

  
  Widget _buildCategoryItem(String category) {
    bool isSelected = selectedCategory == category;
    return GestureDetector(
      onTap: () {
        setState(() {
          selectedCategory = category;
        });
      },
      child: Container(
        margin: EdgeInsets.only(right: 10),
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        decoration: BoxDecoration(
          color: isSelected ? Colors.blueAccent : Colors.white,
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: isSelected ? Colors.blueAccent : Colors.grey.shade300),
        ),
        child: Center(
          child: Text(
            category,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.grey,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
      ),
    );
  }

  
  Widget _buildHotelCard(Hotel hotel) {
    return InkWell(
      onTap: () {
       switch(hotel.name){
        case "Grand Azure Resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Grand()));
      break;
       case "Ocean Blue Resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Ocean()));
      break;
      case"Green Valley Resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Green()));
      break;
     
      case"Zuri Kumarakom Resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Zuri()));
      break;
      case "Vythiri Resort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Vythiri()));
      break;
      case"Luxe Villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Luxe()));
      break;
       case"Cloud9 Villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Cloud9()));
      break;
       case"The Heritage Villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Heritage()));
      break;
       case "Private Pool Villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Private()));
      break;
       case"Sunset Villa":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Sunset()));
      break;
       case "Backpackers Inn":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Inn()));
      break;
       case"Travelers Lodge":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Lodge()));
      break;
       case "City Stay Hotel":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Citystay()));
      break;
       case "Green Leaf Stay":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Leaf()));
      break;
       case "Lavender Stay":
      Navigator.push(context, MaterialPageRoute(builder: (context) => Lavender()));
      break;
       } 
      },
    
   child:  Container(
      margin: EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            child: Image.asset(
              hotel.imagePath,
              height: 180,
              width: double.infinity,
              fit: BoxFit.cover,
              
              errorBuilder: (context, error, stackTrace) => Container(
                height: 180, 
                color: Colors.grey[200], 
                child: Icon(Icons.image_not_supported)
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(hotel.name, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    Row(
                      children: [
                        Icon(Icons.star, color: Colors.amber, size: 18),
                        Text(hotel.rating, style: TextStyle(fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
                SizedBox(height: 5),
                Text(hotel.location, style: TextStyle(color: Colors.grey)),
                SizedBox(height: 10),
                Text("${hotel.price} / night", 
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.blueAccent)),
              ],
            ),
          ),
        ],
      ),
    ));
  }
}