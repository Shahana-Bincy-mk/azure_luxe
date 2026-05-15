class Transport {
  final String name;      
  final String type;     
  final String price;     
  final String capacity;  
  final String imagePath; 
  final double rating;    
  final String owner;     

  Transport({
    required this.name,
    required this.type,
    required this.price,
    required this.capacity,
    required this.imagePath,
    required this.rating,
    required this.owner, 
  });
}

List<Transport> transportList = [
  Transport(
    name: "Toyota Innova Crysta",
    type: "Premium SUV",
    price: "₹3500",
    capacity: "7 Seater",
    imagePath: "assets/toyotainnova.jpg",
    rating: 4.9,
    owner: "Luxury Sedans"
  ),
 
  Transport(
    name: "Maruti Suzuki Ertiga",
    type: "Budget MUV",
    price: "₹2500",
    capacity: "7 Seater",
    imagePath: "assets/maruthi.jpg",
    rating: 4.7,
    owner: "Safa Travels"
  ),
Transport(name: "Mahindra XUV 700",
 type: "Premium SUV",
  price: "3800",
   capacity: "7 Seater",
    imagePath:"assets/xuv700.jpg" , 
    rating: 4.7,
     owner: "Elite Motors"),
     Transport(name: "Toyota Rumion",
      type: "New MUV", price: "2900",
       capacity: "7 Seater",
        imagePath: "assets/rumion.jpg",
         rating: 4.5,
          owner: "Elite Motors"),
          Transport
          (name: "Suzuki Swift",
           type: "Hatchback",
            price: "1500", 
            capacity: "4 Seater",
             imagePath: "assets/suzuki.jpg",
              rating: 4.5,
               owner: "Safe Travels" ),
               Transport(name: "Honda City",
                type: "Premium Sedan",
                 price: "2500", 
                 capacity: "5 Seater",
                  imagePath: "assets/honda.jpg", 
                  rating: 4.8,
                   owner: "Luxury Sedans"),
                   Transport(name: "Renault Triber",
                    type: "Budget MUV",
                     price: "2200",
                      capacity: "7 Seater",
                       imagePath: "assets/triber.jpg", 
                       rating: 4.3,
                        owner:"Luxury Sedans" )
  

];