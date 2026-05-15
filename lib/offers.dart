import 'package:azure_luxe/athirappillydetailpage.dart';
import 'package:azure_luxe/bekalbeachpage.dart';
import 'package:azure_luxe/bn.dart';
import 'package:azure_luxe/fortkochibeachpage.dart';
import 'package:azure_luxe/home.dart';
import 'package:azure_luxe/nelliampathypage.dart';
import 'package:azure_luxe/offer_model.dart';
import 'package:azure_luxe/vagamonpage.dart';
import 'package:azure_luxe/wayanaddetailpage.dart';
import 'package:flutter/material.dart';

class Offers extends StatelessWidget {
  const Offers({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Special Offers", style: TextStyle(color: Colors.black,
         fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: GestureDetector(
          onTap: (){
           Navigator.push(context,
                           MaterialPageRoute(builder: (context)=> Bn ()),) ;
                           
          },
          child: Icon(Icons.arrow_back,
          color: Colors.black,),
        )
      ),
      body: ListView.builder(
        itemCount: travelOffer.length,
        itemBuilder: (context, index) {
          final  offer = travelOffer[index];
          return GestureDetector(
            onTap: () {
              if(offer.placeName =='Fort Kochi'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => FortKochiPage()));
                    }
                    if(offer.placeName ==  "Athirappally"){
                       Navigator.push(context, MaterialPageRoute(builder: (context) =>AthirappillyDetailPage()));
                    }
                    if(offer.placeName =='Bekal Fort'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => BekalFortPage()));
                    }
                    if(offer.placeName =="Nelliyampathi"){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => NelliampathyPage()));
                    }
                    if(offer.placeName =='Vagamon Hills'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) =>VagamonPage()));
                    }
                    if(offer.placeName =='Wayanad'){
                       Navigator.push(context, MaterialPageRoute(builder: (context) => WayanadDetailPage()));
                    }
            },
         child:  Container(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.2),
                  spreadRadius: 2,
                  blurRadius: 5,
                ),
              ],
            ),
            child: Row(
              children: [
                // Image Section
                ClipRRect(
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                  ),
                  child: Image.asset(
                    offer.imagePath,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
                // Details Section
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          offer.placeName,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          offer.offerDetails,
                          style: const TextStyle(color: Colors.green, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            Text(
                              "₹${offer.originalPrice}",
                              style: const TextStyle(
                                decoration: TextDecoration.lineThrough,
                                color: Colors.grey,
                              ),
                            ),
                            const SizedBox(width: 8),
                            Text(
                              "₹${offer.discountedPrice}",
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                                color: Colors.blue,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          );
        },
      ),
    );
  }
}