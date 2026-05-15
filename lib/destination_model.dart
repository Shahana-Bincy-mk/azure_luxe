import 'package:azure_luxe/offer_model.dart';
import 'package:flutter/material.dart';
import 'offer_model.dart';
class DestinationModel {
  final String name;
  final String location;
  final String imagePath;
  final String description;
  final double rating;
  final bool isPopular;
  final bool isOffer;
  final bool isBeach;
  final bool isMountain;
  final bool isForest;
  final bool isAllImage;
  
  DestinationModel({
  required this.name,
  required this.location,
required this.imagePath,
this.description ="",
 this.rating=0.0,
this .isPopular =false,
this .isOffer = false,
this .isBeach =false,
this .isMountain =false,
this .isForest =false,
this .isAllImage=false,

  });
  
}
List<DestinationModel> popularDestinations = [
  //1
  DestinationModel(
    name: "Anamudi",
    location: "Munnar, Idukki ",
    imagePath: "assets/munnar.jpg",
    
    rating: 4.8,
  ),
//2
  DestinationModel(
    name: "Varkala Beach",
    location: "Trivandrum, Kerala",
    imagePath: "assets/vvkala.jpg",
    
    rating:4.6,
  ),
  //3
  DestinationModel(
    name: "Wayanad",
    location: "Kerala, India",
    imagePath: "assets/waya.jpg",
  
    rating: 4.7,
  ),
  //4
  DestinationModel(name: "Chinnar", 
  location: "Idukki, kerala",
   imagePath: "assets/chinnar.jpg", 
   
    rating: 4.9,
    ),
    //5
  DestinationModel(name: "Meesapulimala",
 location: "Munnar, Idukki",
  imagePath: "assets/Meesapulimala.jpg", 
 
  rating: 4.8,
  ), 
  //6
  DestinationModel(
    name: "Thekkady",
    location: "Idukki, Kerala",
    imagePath: "assets/thekk.jpg",
    
    rating: 4.5,
  ),
];
List<DestinationModel> destinations = [
  //1
  DestinationModel(name: "Fort Kochi", 
  location: "Ernakulam, kerala",
    imagePath: "assets/fort.jpg",
   
    isOffer: true, rating: 4.6),
    //2
  DestinationModel(name: "Athirappally", 
  location: "Thrissur, kerala",
   imagePath: "assets/athira.jpg",
   
   isOffer: true, rating: 4.9),
   //3
  DestinationModel(name: "Bekal Fort",
   location: "Kasaragod, kerala",
    imagePath: "assets/bekal.jpg",
    
    isOffer: true, rating: 4.7),
    //4
  DestinationModel(name: "Nelliyampathy",
   location: "Palakkad, kerala",
    imagePath: "assets/neya.jpg",
    
     isOffer: true, rating: 4.3),
     //5
  DestinationModel(name: "Vagamon Hills",
   location: "Idukki, keraka",
    imagePath: "assets/vaga.jpg",
    
     isOffer: true, rating: 4.8),
     //6
  DestinationModel(name: "Wayanad",
   location: "Wayanad,India",
   imagePath: "assets/waya.jpg",
   
     isOffer: true, rating: 4.9),
  
  
];
List<DestinationModel> beachdestination =[
  //1
DestinationModel(name: "Kovalam Beach",
 location: "Thiruvanathapuram, kerala",
  imagePath: "assets/kovalam.jpg",
  
  rating: 4.9,
  isBeach: true),
  //2
 DestinationModel(name: "Varkala Beach",
 location: "Thiruvanathapuram, kerala",
  imagePath: "assets/vvkala.jpg", 
  
  rating: 4.8,
  isBeach: true),
  //3
   DestinationModel(name: "Kozhikode Beach",
 location: "Kozhikode, kerala",
  imagePath: "assets/kozhikod.jpg", 
  
  rating: 4.7,
  isBeach: true),
  //4
  DestinationModel(name: "Bekal Fort",
 location: "Kasaragod, kerala",
  imagePath: "assets/bekal.jpg", 
  
  rating: 4.6,
  isBeach: true),
  //5
 DestinationModel(name: "Fort Kochi",
 location: "Ernakulam, kerala",
  imagePath: "assets/fort.jpg", 
  
  rating: 4.8,
  isBeach: true),
  //6
   DestinationModel(name: "Muzhappilangad Beach",
 location: "kannur, kerala",
  imagePath: "assets/muzhappilangadi.jpg", 
 
  rating: 4.7,
  isBeach: true),
  ];
  List<DestinationModel> mountaindestination =[
    //1
    DestinationModel(name: "Anamudi",
 location: "Munnar ,Idukki",
  imagePath: "assets/munnar.jpg", 
 
  rating: 4.9,
  isMountain: true), 
  //2
DestinationModel(name: "Nelliampathy",
 location: "Palakkad, kerala",
  imagePath: "assets/neya.jpg", 
 
  rating: 4.5,
  isMountain: true),
  //3
  DestinationModel(name: "Meesapulimala",
 location: "Munnar, Idukki",
  imagePath: "assets/Meesapulimala.jpg", 
  
       rating: 4.8,
  isMountain: true), 
   //4
  DestinationModel(name: "Ranipuram",
 location: "Kasaragod, kerala",
  imagePath: "assets/ranipuram.jpg", 

  rating: 4.7,
  isMountain: true), 
  //5
  DestinationModel(name: "Vagamon Hills",
 location: "Idukki, kerala",
  imagePath: "assets/vaga.jpg", 
  
  rating: 4.6,
  isMountain: true), 
  //6
  DestinationModel(name: "Pythalmala",
 location: "Kannur, kerala",
  imagePath: "assets/pythalmala.jpg", 
  
  rating: 4.6,
  isMountain: true), 
 
  ];
List<DestinationModel> forestdestination=[
  //1
  DestinationModel(
    name: "Silent Valley",
    location: "Palakkad, kerala",
    imagePath: "assets/silent.jpg",
    
    rating: 4.9,
    isForest: true
  ), 
  //2
 DestinationModel(
    name: "Wayanad",
    location: "Kerala, India",
    imagePath: "assets/waya.jpg",
     
         rating: 4.9,
    isForest: true
  ), 
  //3
  DestinationModel(
    name: "Eravikulam",
    location: "Munnar, Idukki",
    imagePath: "assets/eravikulam.jpg",
    
    rating: 4.7,
    isForest: true
  ), 
  //4
  DestinationModel(
    name: "Thekkady",
    location: "Idukki, Kerala",
    imagePath: "assets/thekk.jpg",
   
         rating: 4.5,
    isForest: true
  ),
  //5
   DestinationModel(name: "Athirappilly", 
  location: "Thrissur, kerala",
   imagePath: "assets/athira.jpg", 
   
    rating: 4.9,
    isForest: true),
    //6
   DestinationModel(name: "Chinnar", 
  location: "Idukki, kerala",
   imagePath: "assets/chinnar.jpg", 
   
      rating: 4.9,
    isForest: true),
     ];
    List<DestinationModel> allimagedestination=[
      //1
      DestinationModel(name: "Athirappilly", 
  location: "Thrissur, kerala",
   imagePath: "assets/athira.jpg", 
   description: '''Athirappilly, located in Thrissur district, is the 
   largest waterfall in Kerala. Often referred to as
    the 'Niagara of India,' it is surrounded by dense 
    forests. Famous for its natural beauty and film
     shootings, this destination offers a breathtaking 
     experience for travelers. ''',
    rating: 4.9,
    isAllImage: true),
    //2
   DestinationModel(name: "Chinnar", 
  location: "Idukki, kerala",
   imagePath: "assets/chinnar.jpg", 
    description:'''Located in the Idukki district, Chinnar Wildlife 
   Sanctuary is a unique rain-shadow region in
    Kerala. It is famous for the rare Star Tortoise and 
    the Grizzled Giant Squirrel. For those interested
     in trekking and wildlife spotting, Chinnar offers
      an exceptional travel experience.''' ,
      rating: 4.9,
    isAllImage: true),
    //3
    DestinationModel(name: "Pythalmala",
 location: "Kannur, kerala",
  imagePath: "assets/pythalmala.jpg", 
  description:'''Paithalmala is a stunning hill station located in 
  the Kannur district as part of the Western Ghats.
   Situated at an altitude of about 1372 meters
    above sea level, it is a favorite spot for trekking
     enthusiasts. The breathtaking views of the
      mountain ranges from the top and the serene
       climate offer a unique experience for visitors. ''' ,
  rating: 4.6,
  isAllImage: true), 
  //4
  DestinationModel(name: "Fort Kochi ",
 location: "Ernakulam, kerala",
  imagePath: "assets/fort.jpg", 
  description: ''' Fort Kochi is a beautiful area in Kochi where 
    history and heritage blend perfectly. It is world
    -famous for its ancient Chinese fishing nets,
     colonial-era buildings, and the Jewish
      Synagogue. For those who love art and culture or
       wish to spend evenings by the beach, Fort Kochi
        offers a wonderful experience.''',
  rating: 4.8,
  isAllImage: true),
  //5
   DestinationModel(name: "Muzhappilangad Beach",
 location: "kannur, kerala",
  imagePath: "assets/muzhappilangadi.jpg", 
  description:'''Located in Kannur district, Muzhappilangad
   Beach is one of the longest drive-in beaches in 
   Asia. Its most unique feature is that you can drive
    your vehicle right along the sandy shores next to
     the waves. It offers a distinct experience for
      adventure lovers and those wishing to spend
       time with family. ''' ,
  rating: 4.7,
  isAllImage: true),
  //6
   DestinationModel(name: "Anamudi",
 location: "Munnar ,Idukki",
  imagePath: "assets/munnar.jpg",
  description:'''Anamudi is located in Munnar, within the
     Eravikulam National Park of Idukki district.Being
      the highest peak in South India,it stands tall
       amidst the beautiful tea plantations and misty
         hills of Munnar. For those who love trekking and 
        want to experience the natural charm of Munnar,
         Anamudi offers a breathtaking sight''', 
  rating: 4.9,
  isAllImage: true), 
  //7
DestinationModel(name: "Nelliampathy",
 location: "Palakkad, kerala",
  imagePath: "assets/neya.jpg", 
  description:''' Nelliyampathy, located in Palakkad district, is 
    often called 'The Poor Man's Ooty.' It is famous 
    for its beautiful tea and coffee plantations and
     mist-covered hills. The Pothundi Dam and
      various viewpoints offer a wonderful travel
       experience for visitors.'''  ,
  rating: 4.5,
  isAllImage: true),
  //8
  DestinationModel(name: "Meesapulimala",
 location: "Munnar, Idukki",
  imagePath: "assets/Meesapulimala.jpg", 
  description: '''Meesapulimala is located in Munnar, Idukki
   district. As one of the highest peaks in the
    Western Ghats, it is a paradise for trekking
     enthusiasts. The journey through the clouds and
      the breathtaking views of the mountain ranges
       make Meesapulimala a unique destination. ''' ,
       rating: 4.8,
  isAllImage: true), 
   //9
  DestinationModel(name: "Ranipuram",
 location: "Kasaragod, kerala",
  imagePath: "assets/ranipuram.jpg", 
  description: ''' Ranipuram, located in Kasaragod district, is a 
beautiful hill station in Kerala. Often referred to as
 the 'Ooty of Kerala,' it is situated about 750 
 meters above sea level. Lush green meadows,
  cool breezes, and scenic trekking trails make
   Ranipuram a favorite destination for travelers.''',
  rating: 4.7,
  isAllImage: true), 
  //10
  DestinationModel(name: "Vagamon Hills",
 location: "Idukki, kerala",
  imagePath: "assets/vaga.jpg", 
  description: '''Vagamon, situated on the border of Idukki and
     Kottayam districts, is a beautiful hill station in 
     Kerala. Its lush green meadows, pine forests, and
      Kurisumala attract many travelers. For those 
      seeking a peaceful atmosphere and cool climate,
       Vagamon is a perfect choice. ''',
  rating: 4.6,
  isAllImage: true),
  //11 
  DestinationModel(name: "Kovalam Beach",
 location: "Thiruvanathapuram, kerala",
  imagePath: "assets/kovalam.jpg",
  description: '''Kovalam, located in Thiruvananthapuram
   district, is one of the most famous international
    tourist destinations in Kerala. Its Lighthouse
     Beach, blue waters, and stunning sunset views
      attract travelers from all over the world. It is also
       well-known for Ayurvedic treatments and
        delicious seafood. ''' , 
  rating: 4.9,
  isAllImage: true),
  //12
 DestinationModel(name: "Varkala Beach",
 location: "Thiruvanathapuram ,kerala",
  imagePath: "assets/vvkala.jpg", 
  description:''' Varkala Beach, located in the
     Thiruvananthapuram district, is famous for its
     unique red cliffs and beautiful coastline. These 
     cliffs overlooking the Arabian Sea make Varkala
      distinct from other beaches in Kerala. It is a
       favorite destination for travelers seeking natural
        beauty and a peaceful atmosphere.''' ,
  rating: 4.8,
  isAllImage: true),
  //13
  DestinationModel(
    name: "Eravikulam",
    location: "Munnar, Idukki",
    imagePath: "assets/eravikulam.jpg",
    description: '''Eravikulam National Park, located in Munnar, is
     one of the premier wildlife sanctuaries in Kerala. 
     It is home to the endangered Nilgiri Tahr. The
      park is also famous for the Neelakurinji flowers
       that bloom once every twelve years. With its
        scenic mountain views and misty climate,
         Eravikulam offers an unforgettable experience for
          visitors ''',
    rating: 4.7,
    isAllImage: true
  ), 
  //14
  DestinationModel(
    name: "Thekkady",
    location: "Idukki, Kerala",
    imagePath: "assets/thekk.jpg",
    description:'''Located in the Idukki district, Thekkady is
     world-famous for its wildlife sanctuary and spice
      plantations. The boat safari through Periyar Lake
       is the major attraction here. If you're lucky, you 
       can spot wild elephant herds and other wildlife
        along the lake's banks.''' ,
    rating: 4.5,
    isAllImage: true
  ),
  //15
  DestinationModel(name: "Bekal Fort",
 location: "Kasaragod, kerala",
  imagePath: "assets/bekal.jpg", 
  description: ''' Bekal Fort, located in Kasaragod district, is one
     of the largest and best-preserved forts in Kerala.
      Offering stunning views of the Arabian Sea, this
       fort is famous for its unique architecture and
        beautiful gardens. It is a favorite spot for both 
        history enthusiasts and photography lovers.''',
  rating: 4.6,
  isAllImage: true),
  //6
  DestinationModel(
    name: "Silent Valley",
    location: "Palakkad, kerala",
    imagePath: "assets/silent.jpg",
    description:'''Silent Valley National Park, located in Palakkad
     district, is one of the most biodiverse rainforests
      in India. Famous for the rare Lion-tailed Macaque 
      and other unique wildlife, it is an area where
       nature is preserved in its pristine form. The 
       silence of the forest and the presence of the
        Kunthi River offer a peaceful experience for 
        visitors." ''' ,
    rating: 4.9,
    isAllImage: true
  ), 
  //17
 DestinationModel(
    name: "Wayanad",
    location: "Kerala, India",
    imagePath: "assets/waya.jpg",
    description: '''Wayanad is one of the most beautiful forest
     regions in Kerala. As part of the Western Ghats,
      this wildlife sanctuary is a natural habitat for
       elephants, tigers, and other rare species. A 
       journey through the lush green and misty forest
        paths offers an unforgettable experience for
         nature lovers.''',
    rating: 4.7,
    isAllImage: true
  ),
  //18
   DestinationModel(name: "Kozhikode Beach",
 location: "Kozhikode, kerala",
  imagePath: "assets/kozhikod.jpg", 
  description:'''Kozhikode Beach, representing the rich heritage
   of Malabar, is a favorite spot for travelers. Apart
    from its beautiful sunset views and centuries-old 
    piers, the beach is famous for its unique local
     snacks (like pickled fruits and shaved ice). It
      offers a wonderful experience for those looking 
      to spend a peaceful evening. ''' ,
  rating: 4.7,
  isAllImage: true),
    ]; 