import 'package:azure_luxe/anamudipage.dart';
import 'package:azure_luxe/destination_model.dart';
import 'package:azure_luxe/meesapulimalapage.dart';
import 'package:azure_luxe/nelliampathypage.dart';
import 'package:azure_luxe/pythalmalapage.dart';
import 'package:azure_luxe/ranipurampage.dart';
import 'package:azure_luxe/vagamonpage.dart';
import 'package:flutter/material.dart';
import 'destination_model.dart';

class Mountain extends StatelessWidget {
  const Mountain({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar:AppBar(
        title: Text('Mountains',
        style: TextStyle(color: Colors.black,
        fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        centerTitle: true,
      ) ,
      body: ListView.builder(
        itemCount: mountaindestination.length,
        padding: EdgeInsets.symmetric(horizontal: 20),
        itemBuilder: (context,index){
          final Mountain =mountaindestination[index];
          return GestureDetector(
            onTap: (){
             switch (Mountain.name) {
    case "Anamudi":
      Navigator.push(context, MaterialPageRoute(builder: (context) => AnamudiPage()));
      break;
    case "Nelliampathy":
      Navigator.push(context, MaterialPageRoute(builder: (context) => NelliampathyPage()));
      break;
    case "Meesapulimala":
      Navigator.push(context, MaterialPageRoute(builder: (context) => MeesapulimalaPage()));
      break;
    case "Ranipuram":
      Navigator.push(context, MaterialPageRoute(builder: (context) => RanipuramPage()));
      break;
    case "Vagamon Hills":
      Navigator.push(context, MaterialPageRoute(builder: (context) => VagamonPage()));
      break;
    case "Pythalmala":
      Navigator.push(context, MaterialPageRoute(builder: (context) => PythalmalaPage()));
      break;
    default:
      
      print("Page not found");
  } 
            },
             child: Container(
              margin: EdgeInsets.only(bottom: 25),
              height: 280,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(25),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: Offset(0, 5),
                  ),
                ],
                image: DecorationImage(
                  image: AssetImage(Mountain.imagePath),
                  fit: BoxFit.cover,
                ),
              ),
              child: Stack(
                children: [
                  
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      gradient: LinearGradient(
                        begin: Alignment.bottomCenter,
                        end: Alignment.topCenter,
                        colors: [
                          Colors.black.withOpacity(0.8),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(20),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(child:Text(
                              Mountain.name,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ), ),
                            
                          
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.3),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                children: [
                                  Icon(Icons.star, color: Colors.amber, size: 18),
                                  SizedBox(width: 5),
                                  Text(
                                    Mountain.rating.toString(),
                                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 5),
                        Row(
                          children: [
                            Icon(Icons.location_on, color: Colors.white70, size: 18),
                            SizedBox(width: 5),
                            Text(
                              Mountain.location,
                              style: TextStyle(color: Colors.white70, fontSize: 16),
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
        
        ),
    );
  }
}