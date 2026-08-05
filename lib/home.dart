import 'package:azure_luxe/Beach.dart';
import 'package:azure_luxe/Forest.dart';
import 'package:azure_luxe/Hotels.dart';
import 'package:azure_luxe/Mountain.dart';
import 'package:azure_luxe/Transport.dart';
import 'package:azure_luxe/all_image.dart';
import 'package:azure_luxe/anamudipage.dart';
import 'package:azure_luxe/athirappillydetailpage.dart';
import 'package:azure_luxe/bekalbeachpage.dart';
import 'package:azure_luxe/chinnardetailpage.dart';

import 'package:azure_luxe/fortkochibeachpage.dart';
import 'package:azure_luxe/meesapulimalapage.dart';
import 'package:azure_luxe/models.dart';
import 'package:azure_luxe/nelliampathypage.dart';
import 'package:azure_luxe/profile.dart';
import 'package:azure_luxe/ranipurampage.dart';
import 'package:azure_luxe/silentvalleydetailpage.dart';
import 'package:azure_luxe/thekkadydetailpage.dart';
import 'package:azure_luxe/vagamonpage.dart';
import 'package:azure_luxe/varkalabeachpage.dart';
import 'package:azure_luxe/wayanaddetailpage.dart';
import 'package:flutter/material.dart';
import 'destination_model.dart';
import 'dart:io';
import 'package:shared_preferences/shared_preferences.dart';
import 'eravikulamdetailpage.dart';
import 'global_data.dart';
import 'hotel_model.dart';
import 'dart:io';

import 'kovalambeachpage.dart';
import 'kozhikodebeachpage.dart';
import 'muzhappilangadbeach.dart';
import 'pythalmalapage.dart';
File? selectedProfileImage;



class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  final List<CategoryModel>
  travelCategories =[
    CategoryModel(name: 'Beach', image: 'assets/bbeach.jpg',page: Beach(), ),
CategoryModel(name: 'Mountain', image: 'assets/mountains.jpg',page: Mountain(),),
CategoryModel(name: 'Forest', image: 'assets/forest.jpg', page: Forest(), ),
CategoryModel(name: 'Hotels', image: 'assets/hotel.jpg', page: Hotels(),),
CategoryModel(name: 'Transport', image: 'assets/transport.jpg', page: const Transportpage(),),
 ];
  String? _profileImagePath;
  @override
   void initState() {
    super.initState();
    _loadSavedProfile(); 
  }

  
  Future<void> _loadSavedProfile() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      _profileImagePath = prefs.getString('profile_pic');
      globalUserName =prefs.getString('userName') ??'User';
    });
  }
  Widget build(BuildContext context) {
   

    final offerList =
    destinations.where((d)=>
    d.isOffer).toList();
    return Scaffold(
      backgroundColor:Color(0xFFF9F9F9),//Off-white background
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Container(
              height: 120,
              padding: const EdgeInsets.only(top: 40,left: 20,right: 25,
             ),
              decoration: const BoxDecoration(
                color: Color(0xFF1E3A5F),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                )
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment:MainAxisAlignment.spaceBetween,
                    children: [
                       Text("Hello,$globalUserName",
                      style: TextStyle(fontSize: 20,fontWeight: FontWeight.bold,
                      color:Colors.white,letterSpacing: 0.5),),
                      GestureDetector(
                        onTap: (){
                          Navigator.push(context,
                           MaterialPageRoute(builder: (context)=> Profile()),)
                          .then((value) {
                          _loadSavedProfile();
                          });  
                        },
                        child: CircleAvatar(
                          radius: 22,
                          backgroundColor: Colors.white,
                          key: ValueKey(_profileImagePath),
                         backgroundImage:( _profileImagePath != null 
                         && _profileImagePath!.isNotEmpty)
                         ? FileImage(File(_profileImagePath !)) 
                         : null,
                        child:( _profileImagePath == null ||
                        _profileImagePath!.isEmpty)
                        ? const Icon(Icons.person, color: Colors.white) 
                         : null,
                        ),
                      )
                    ],
                  )
                ],
              ),

            ),
         Transform.translate(offset: const Offset(0, -25),
         child: Container(
          height: 50,
          margin: const EdgeInsets.symmetric(horizontal: 25),
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(25),
            boxShadow:[ BoxShadow(color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 2,),],
          ),
          child:  TextField(
            decoration: InputDecoration(
              hintText: "Search your destination...",
              hintStyle: TextStyle(color: Colors.grey),
              prefixIcon: Icon(Icons.search,
              color: Colors.grey,),
              border: InputBorder.none,
              contentPadding:EdgeInsets.symmetric(vertical: 12),
            ),
            onSubmitted: (value) {
              String query =
              value .toLowerCase().trim();
              switch(query){
                 case "anamudi":
      Navigator.push(context, MaterialPageRoute(builder: (context) => AnamudiPage()));
      break;
    case "nelliampathy":
      Navigator.push(context, MaterialPageRoute(builder: (context) => NelliampathyPage()));
      break;
    case "meesapulimala":
      Navigator.push(context, MaterialPageRoute(builder: (context) => MeesapulimalaPage()));
      break;
    case "ranipuram":
      Navigator.push(context, MaterialPageRoute(builder: (context) => RanipuramPage()));
      break;
    case "vagamon hills":
      Navigator.push(context, MaterialPageRoute(builder: (context) => VagamonPage()));
      break;
    case "pythalmala":
      Navigator.push(context, MaterialPageRoute(builder: (context) => PythalmalaPage()));
      break;
 case "athirappilly":
      Navigator.push(context, MaterialPageRoute(builder: (context) => AthirappillyDetailPage()));
      break;
    case "silent valley":
      Navigator.push(context, MaterialPageRoute(builder: (context) => SilentValleyDetailPage()));
      break;
    case "wayanad":
      Navigator.push(context, MaterialPageRoute(builder: (context) => WayanadDetailPage()));
      break;
    case "eravikulam":
      Navigator.push(context, MaterialPageRoute(builder: (context) => EravikulamDetailPage()));
      break;
    case "thekkady":
      Navigator.push(context, MaterialPageRoute(builder: (context) => ThekkadyDetailPage()));
      break;
    case "chinnar":
      Navigator.push(context, MaterialPageRoute(builder: (context) => ChinnarDetailPage()));
      break;
       case "fort kochi":
      Navigator.push(context, MaterialPageRoute(builder: (context) => FortKochiPage()));
      break;
    case "kozhikode beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => KozhikodeBeachPage()));
      break;
    case "varkala beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => VarkalaBeachPage()));
      break;
    case "bekal fort":
      Navigator.push(context, MaterialPageRoute(builder: (context) =>BekalFortPage()));
      break;
    case "kovalam beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => KovalamBeachPage()));
      break;
    case "muzhappilangad beach":
      Navigator.push(context, MaterialPageRoute(builder: (context) => MuzhappilangadBeachPage()));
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
          const SizedBox(height: 2,),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: travelCategories.length,
              padding: const EdgeInsets.symmetric(horizontal: 15),
              itemBuilder:(context,index){
                return InkWell(
                  onTap: (){
                 Navigator.push(context, MaterialPageRoute(builder: (context)=>
                 travelCategories[index].page!),);
                  },
                  child: Padding(padding: const EdgeInsets.only(right: 20),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 35,
                        backgroundImage: AssetImage(travelCategories[index].image),
                        ),
                        const SizedBox(height: 8,),
                        Text(travelCategories[index].name)
                      
                    ],
                  ),),
                );
                 Padding(padding: const EdgeInsets.only(right: 20),
                child: Column(
                 children: [
                  CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage(travelCategories[index] .image),
                  ),
                  SizedBox(height: 8,),
                  Text(travelCategories[index] .name),
                 ], 
                ),);
              } 
              ),
          ),
           const SizedBox(height: 0.2),

         
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Popular",
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(context, MaterialPageRoute(builder: (context)=> AllImage()),);
                  },
                  child: const Text("See all"),
                ),
              ],
            ),
          ),

          
          SizedBox(
            height: 280,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 20),
              itemCount: popularDestinations.length,
              itemBuilder: (context, index) {
                final destination = popularDestinations[index];
                
                return InkWell(
                  onTap: () {
                    if(destination.name =='Anamudi'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => AnamudiPage()));
                    }
                    if(destination.name =='Varkala Beach'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => VarkalaBeachPage()));
                    }
                    if(destination.name =='Wayanad'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => WayanadDetailPage()));
                    }
                    if(destination.name =='Chinnar'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => ChinnarDetailPage()));
                    }
                    if(destination.name =='Meesapulimala'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) =>MeesapulimalaPage()));
                    }
                    if(destination.name =='Thekkady'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => ThekkadyDetailPage()));
                    }
                  },
                
                
                  child:Container(
                  width: 220,
                  margin: const EdgeInsets.only(right: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
                        child: Image.asset(
                          destination.imagePath,
                          height: 170,
                          width: 220,
                          fit: BoxFit.cover,
                        ),
                      ),
                      
                      Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              destination.name,
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 5),
                            Row(
                              children: [
                                const Icon(Icons.location_on, size: 14, color: Colors.grey),
                                Text(destination.location, style: const TextStyle(color: Colors.grey)),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
);
              },
            ),
          ),
          
          
const Padding(
  padding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
  child: Text(
    "Special Offers",
    style: TextStyle(
      fontSize: 20, 
      fontWeight: FontWeight.bold,
      color: Colors.black,
    ),
  ),
),

// 2. Horizontal Scrollable Offer List
SizedBox(
  height: 180, 
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.only(left: 20),
    itemCount: offerList.length, 
    itemBuilder: (context, index) {
      final offer = offerList[index];
      
     
      return InkWell(
        onTap: () {
          if(offer.name =='Fort Kochi'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => FortKochiPage()));
                    }
                    if(offer.name ==  "Athirappally"){
                       Navigator.push(context, MaterialPageRoute(builder: (context) =>AthirappillyDetailPage()));
                    }
                    if(offer.name =='Bekal Fort'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => BekalFortPage()));
                    }
                    if(offer.name =="Nelliyampathy"){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => NelliampathyPage()));
                    }
                    if(offer.name =='Vagamon Hills'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) =>VagamonPage()));
                    }
                    if(offer.name =='Wayanad'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => WayanadDetailPage()));
                    }
        },
      child:Container(
        width: 320, 
        margin: const EdgeInsets.only(right: 15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          image: DecorationImage(
            image: AssetImage(offer.imagePath),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.bottomLeft,
              colors: [
                Colors.black.withOpacity(0.8),
                Colors.transparent,
              ],
            ),
          ),
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                offer.name,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                offer.location,
                style: const TextStyle(
                  color: Colors.white70, 
                  fontSize: 15,
                ),
              ),
            ],
          ),
        ),
      ),
  );
    },
  ),
),


const SizedBox(height: 30),
          ], 
         
        ),
        
      ),
       );
  }
}