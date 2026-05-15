import 'package:flutter/material.dart';

class BookingPage extends StatefulWidget {
  final String destinationName;
  final String pricePerPerson;
  final String category;

  BookingPage({required this.destinationName,
   required this.pricePerPerson,
   required this .category
   });

  @override
  _BookingPageState createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  int guestCount = 1;
  int _selectedpayment =1;

  @override
  Widget build(BuildContext context) {
   
    int Price = int.parse(widget.pricePerPerson) ;
    int totalPrice =0;
    String unitText="";
      if (widget.category == 'hotel') {
    unitText = "per room";
    totalPrice = Price; 
  } else if (widget.category == 'transport') {
    unitText = "per trip"; 
    totalPrice = Price; 
  } else {
    unitText = "per person";
    totalPrice = Price * guestCount; 
  }
    return Scaffold(
       backgroundColor:Colors.white,
      appBar: AppBar(
        title: Text("Checkout", style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
      ),
      body:
       Padding(
       
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            
            Text(widget.destinationName, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            Text("₹$Price $unitText", style: TextStyle(color: Colors.grey[700])),
            SizedBox(height: 20),
            
            
            Text("Select Guests", style: TextStyle(fontWeight: FontWeight.bold)),
            Row(
              children: [
                IconButton(onPressed: () => setState(() => guestCount > 1 ? guestCount-- : null), icon: Icon(Icons.remove_circle_outline)),
                Text("$guestCount", style: TextStyle(fontSize: 18)),
                IconButton(onPressed: () => setState(() => guestCount++), icon: Icon(Icons.add_circle_outline)),
              ],
            ),

            Divider(height: 40),

            // Payment Options
            Text("Select Payment Method", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(height: 15),
            
            // Google Pay Option
            ListTile(
              leading: Icon(Icons.account_balance_wallet, color: Colors.blue),
              title: Text("Google Pay / UPI"),
              trailing: Radio(
                value: 1,
               groupValue:_selectedpayment, 
              activeColor: Color(0xFF2D5A27),
              onChanged: (val) {
                setState(() {
                 _selectedpayment =val!;
                });
              }),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade300)),
            ),
            
            SizedBox(height: 10),
            
            // Credit/Debit Card Option
            ListTile(
              leading: Icon(Icons.credit_card, color: Colors.orange),
              title: Text("Credit / Debit Card"),
              trailing: Radio(
                value: 2,
                 groupValue:_selectedpayment,
               activeColor: Color(0xFF2D5A27),
               onChanged: (val) {
              setState(() {
                 _selectedpayment =val!;
              });
               }),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10), side: BorderSide(color: Colors.grey.shade300)),
            ),

            Spacer(),

            // Total Price & Pay Button
            Container(
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(15)),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Total Amount"),
                      Text("₹$totalPrice", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue)),
                    ],
                  ),
                  ElevatedButton(
                    onPressed: () {
                      
                      showDialog(
                        context: context,
                        builder: (context) => AlertDialog(title: Text("Success"), content: Text("Booking Confirmed!")),
                      );
                    },
                    style: ElevatedButton.styleFrom(backgroundColor: Colors.blue, 
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15)),
                    child: Text("Pay Now", style: TextStyle(color: Colors.white)),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}