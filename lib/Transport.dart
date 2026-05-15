import 'package:azure_luxe/honda.dart';
import 'package:azure_luxe/innovapage.dart';
import 'package:azure_luxe/mahindra.dart';
import 'package:azure_luxe/renault.dart';
import 'package:azure_luxe/suzuki.dart';
import 'package:azure_luxe/swift.dart';
import 'package:azure_luxe/toyota.dart';
import 'package:flutter/material.dart';
import 'transport_model.dart';

class Transportpage extends StatelessWidget {
  const Transportpage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Choose Your Ride", style: TextStyle(color: Colors.black,
         fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        iconTheme: IconThemeData(color: Colors.black,),
      ),
      body: ListView.builder(
        padding: EdgeInsets.all(16),
        itemCount: transportList.length,
        itemBuilder: (context, index) {
          final car = transportList[index];
          return GestureDetector(
            onTap: () {
              
              //print("${car.name} selected");
              if(car.name =="Toyota Innova Crysta"){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Innovapage()));
              }
               if(car.name =="Maruti Suzuki Ertiga"){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Suzuki()));
              }
               if(car.name =="Mahindra XUV 700"){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Mahindra()));
              }
               if(car.name =="Toyota Rumion"){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Toyota()));
              }
               if(car.name =="Suzuki Swift"){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Swift()));
              }
               if(car.name =="Honda City"){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Honda()));
              }
               if(car.name =="Renault Triber"){
                Navigator.push(context, MaterialPageRoute(builder: (context)=>Renault()));
              }

            },
            child: _buildTransportCard(car),
          );
        },
      ),
    );
  }

  Widget _buildTransportCard(Transport car) {
    return Container(
      margin: EdgeInsets.only(bottom: 15),
      padding: EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 8)],
      ),
      child: Row(
        children: [
          
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Image.asset(car.imagePath, width: 100, height: 80, fit: BoxFit.cover),
          ),
          SizedBox(width: 15),
          
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(car.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                Text(car.type, style: TextStyle(color: Colors.grey, fontSize: 13)),
                SizedBox(height: 5),
                Row(
                  children: [
                    Icon(Icons.person, size: 14, color: Colors.blueAccent),
                    SizedBox(width: 4),
                    Text(car.capacity, style: TextStyle(fontSize: 12)),
                    SizedBox(width: 15),
                    Icon(Icons.star, size: 14, color: Colors.amber),
                    Text(car.rating.toString(), style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  ],
                ),
              ],
            ),
          ),
          
          Column(
            children: [
              Text(car.price, style: TextStyle(color: Colors.blueAccent, fontWeight: FontWeight.bold)),
              Text("/day", style: TextStyle(fontSize: 10, color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}