import 'package:azure_luxe/anamudipage.dart';
import 'package:azure_luxe/athirappillydetailpage.dart';
import 'package:azure_luxe/bekalbeachpage.dart';
import 'package:azure_luxe/bn.dart';
import 'package:azure_luxe/chinnardetailpage.dart';
import 'package:azure_luxe/citystay.dart';
import 'package:azure_luxe/cloud9.dart';
import 'package:azure_luxe/eravikulamdetailpage.dart';
import 'package:azure_luxe/fortkochibeachpage.dart';
import 'package:azure_luxe/grand.dart';
import 'package:azure_luxe/green.dart';
import 'package:azure_luxe/heritage.dart';
import 'package:azure_luxe/honda.dart';
import 'package:azure_luxe/inn.dart';
import 'package:azure_luxe/innovapage.dart';
import 'package:azure_luxe/kovalambeachpage.dart';
import 'package:azure_luxe/kozhikodebeachpage.dart';
import 'package:azure_luxe/lavender.dart';
import 'package:azure_luxe/leaf.dart';
import 'package:azure_luxe/lodge.dart';
import 'package:azure_luxe/luxe.dart';
import 'package:azure_luxe/mahindra.dart';
import 'package:azure_luxe/meesapulimalapage.dart';
import 'package:azure_luxe/muzhappilangadbeach.dart';
import 'package:azure_luxe/nelliampathypage.dart';
import 'package:azure_luxe/ocean.dart';
import 'package:azure_luxe/private.dart';
import 'package:azure_luxe/pythalmalapage.dart';
import 'package:azure_luxe/ranipurampage.dart';
import 'package:azure_luxe/renault.dart';
import 'package:azure_luxe/silentvalleydetailpage.dart';
import 'package:azure_luxe/sunset.dart';
import 'package:azure_luxe/suzuki.dart';
import 'package:azure_luxe/swift.dart';
import 'package:azure_luxe/thekkadydetailpage.dart';
import 'package:azure_luxe/toyota.dart';
import 'package:azure_luxe/vagamonpage.dart';
import 'package:azure_luxe/varkalabeachpage.dart';
import 'package:azure_luxe/vythiri.dart';
import 'package:azure_luxe/wayanaddetailpage.dart';
import 'package:azure_luxe/zuri.dart';
import 'package:flutter/material.dart';
import 'global_or_sate.dart';

class Saved extends StatelessWidget {
  const Saved({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: Text("Saved Places", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white, 
        leading: GestureDetector(
          onTap: (){
           Navigator.push(context,
                           MaterialPageRoute(builder: (context)=> Bn ()),) ;
                           
          },
          child: Icon(Icons.arrow_back,
          color: Colors.black,),
        )
      ),
      body: savedPlaces.isEmpty
          ? Center(child: Text("No items saved yet!"))
          : ListView.builder(
              itemCount: savedPlaces.length,
              itemBuilder: (context, index) {
                final item = savedPlaces[index];
                return GestureDetector(
            onTap: (){
             switch (item.name) {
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
      case "Toyota Innova Crysta":
      Navigator.push(context, MaterialPageRoute(builder: (context)=>Innovapage()));
        break;       
    case "Maruti Suzuki Ertiga":
    Navigator.push(context, MaterialPageRoute(builder: (context)=>Suzuki()));
           break;    
     case "Mahindra XUV 700":
     Navigator.push(context, MaterialPageRoute(builder: (context)=>Mahindra()));
          break;     
      case "Toyota Rumion":
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Toyota()));
            break;   
       case "Suzuki Swift":
        Navigator.push(context, MaterialPageRoute(builder: (context)=>Swift()));
             break;  
       case "Honda City":
       Navigator.push(context, MaterialPageRoute(builder: (context)=>Honda()));
           break;    
      case "Renault Triber":
         Navigator.push(context, MaterialPageRoute(builder: (context)=>Renault()));
             break; 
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
         
    default:
       print("Page not found");
  } 
            },
                child:  Card(
                  margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
                  child: ListTile(
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.asset(item.image, width: 60, height: 60, fit: BoxFit.cover),
                    ),
                    title: Text(item.name, style: TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(item.location),
                    trailing: Text("₹${item.Price}", style: TextStyle(fontWeight: FontWeight.bold, color: Colors.green)),
                  ),
                ),
                );
              },
            ),
    );
  }
}