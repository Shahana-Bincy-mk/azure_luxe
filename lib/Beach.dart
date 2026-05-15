import 'package:azure_luxe/bekalbeachpage.dart';
import 'package:azure_luxe/fortkochibeachpage.dart';
import 'package:azure_luxe/kovalambeachpage.dart';
import 'package:azure_luxe/kozhikodebeachpage.dart';
import 'package:azure_luxe/muzhappilangadbeach.dart';
import 'package:azure_luxe/varkalabeachpage.dart';
import 'package:flutter/material.dart';
import 'destination_model.dart';
import 'fortkochibeachpage.dart';
class Beach extends StatelessWidget {
  const Beach({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar:AppBar(
        title: Text('Beaches',
        style: TextStyle(color: Colors.black,
        fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        centerTitle: true,
      ) ,
      body: ListView.builder(
        itemCount: beachdestination.length,
        padding: EdgeInsets.symmetric(horizontal: 20),
        itemBuilder: (context,index){
          final BeachItem =beachdestination[index];
          return GestureDetector(
            onTap: (){
               switch (BeachItem.name) {
    case "Fort Kochi":
      Navigator.push(context, MaterialPageRoute(builder: (context) => FortKochiPage()));
      break;
    case "Kozhikode Beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => KozhikodeBeachPage()));
      break;
    case "Varkala Beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => VarkalaBeachPage()));
      break;
    case "Bekal Fort":
      Navigator.push(context, MaterialPageRoute(builder: (context) =>BekalFortPage()));
      break;
    case "Kovalam Beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => KovalamBeachPage()));
      break;
    case "Muzhappilangad Beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => MuzhappilangadBeachPage()));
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
                  image: AssetImage(BeachItem.imagePath),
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
                              BeachItem.name,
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
                                    BeachItem.rating.toString(),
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
                              BeachItem.location,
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