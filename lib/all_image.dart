import 'package:azure_luxe/anamudipage.dart';
import 'package:azure_luxe/athirappillydetailpage.dart';
import 'package:azure_luxe/bekalbeachpage.dart';
import 'package:azure_luxe/chinnardetailpage.dart';
import 'package:azure_luxe/eravikulamdetailpage.dart';
import 'package:azure_luxe/fortkochibeachpage.dart';
import 'package:azure_luxe/kovalambeachpage.dart';
import 'package:azure_luxe/kozhikodebeachpage.dart';
import 'package:azure_luxe/meesapulimalapage.dart';
import 'package:azure_luxe/muzhappilangadbeach.dart';
import 'package:azure_luxe/nelliampathypage.dart';
import 'package:azure_luxe/pythalmalapage.dart';
import 'package:azure_luxe/ranipurampage.dart';
import 'package:azure_luxe/silentvalleydetailpage.dart';
import 'package:azure_luxe/thekkadydetailpage.dart';
import 'package:azure_luxe/vagamonpage.dart';
import 'package:azure_luxe/varkalabeachpage.dart';
import 'package:azure_luxe/wayanaddetailpage.dart';
import 'package:flutter/material.dart';
import 'destination_model.dart';

class AllImage extends StatelessWidget {
  const AllImage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar:AppBar(
        title: Text('All Destination',
        style: TextStyle(color: Colors.black,
        fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        centerTitle: true,
      ) ,
      body: ListView.builder(
        itemCount: allimagedestination.length,
        padding: EdgeInsets.symmetric(horizontal: 20),
        itemBuilder: (context,index){
          final AllImage =allimagedestination[index];
          return GestureDetector(
            onTap: (){
               switch (AllImage.name) {
    case "Kovalam Beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => KovalamBeachPage()));
      break;
    case "Varkala Beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => VarkalaBeachPage()));
      break;
    case "Kozhikode Beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => KozhikodeBeachPage()));
      break;
    case "Bekal Fort":
      Navigator.push(context, MaterialPageRoute(builder: (context) => BekalFortPage()));
      break;
    case  "Fort Kochi ":
      Navigator.push(context, MaterialPageRoute(builder: (context) => FortKochiPage()));
      break;
    case "Muzhappilangad Beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => MuzhappilangadBeachPage()));
      break;
      case "Athirappilly":
      Navigator.push(context, MaterialPageRoute(builder: (context) => AthirappillyDetailPage()));
      break;
    case "Silent Valley":
      Navigator.push(context, MaterialPageRoute(builder: (context) => SilentValleyDetailPage()));
      break;
    case "Wayanad":
      Navigator.push(context, MaterialPageRoute(builder: (context) => WayanadDetailPage()));
      break;
    case "Eravikulam":
      Navigator.push(context, MaterialPageRoute(builder: (context) => EravikulamDetailPage()));
      break;
    case "Thekkady":
      Navigator.push(context, MaterialPageRoute(builder: (context) => ThekkadyDetailPage()));
      break;
    case "Chinnar":
      Navigator.push(context, MaterialPageRoute(builder: (context) => ChinnarDetailPage()));
      break;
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
                  image: AssetImage(AllImage.imagePath),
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
                              AllImage.name,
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
                                    AllImage.rating.toString(),
                                    style: TextStyle(color: Colors.white, 
                                    fontWeight: FontWeight.bold),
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
                              AllImage.location,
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