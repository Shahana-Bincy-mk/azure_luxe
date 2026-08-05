import 'package:flutter/material.dart';
import 'package:pay/pay.dart';

class BookingPage extends StatefulWidget {
  final String? destinationName;
  final String? pricePerPerson;
  final String? category; 

  const BookingPage({
    Key? key,
    this.destinationName,
    this.pricePerPerson,
    this.category,
  }) : super(key: key);

  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  int count = 1; 
  late int unitPrice;

  @override
  void initState() {
    super.initState();
    if (widget.pricePerPerson != null) {
      unitPrice = int.tryParse(widget.pricePerPerson!) ?? 4500;
    } else {
      unitPrice = 4500;
    }
  }

 
  int get totalAmount => count * unitPrice;

  @override
  Widget build(BuildContext context) {
    String placeTitle = widget.destinationName ?? 'Booking Details';
    bool isHotel = widget.category?.toLowerCase() == 'hotel';

    return Scaffold(
      backgroundColor: const Color(0xFFFAFAFA),
      appBar: AppBar(
        title: const Text('Checkout', style: TextStyle(color: Colors.black)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                   
                    Text(
                      placeTitle,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      isHotel
                          ? '₹$unitPrice per room'
                          : '₹$unitPrice per trip',
                      style: const TextStyle(fontSize: 14, color: Colors.grey),
                    ),
                    const SizedBox(height: 24),

                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          isHotel ? 'Select Rooms' : 'Select Guests',
                          style: const TextStyle(
                              fontSize: 16, fontWeight: FontWeight.w500),
                        ),
                        Row(
                          children: [
                            IconButton(
                              onPressed: () {
                                if (count > 1) {
                                  setState(() {
                                    count--;
                                  });
                                }
                              },
                              icon: const Icon(Icons.remove_circle_outline),
                            ),
                            Text(
                              '$count',
                              style: const TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.bold),
                            ),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  count++;
                                });
                              },
                              icon: const Icon(Icons.add_circle_outline),
                            ),
                          ],
                        ),
                      ],
                    ),

                    const SizedBox(height: 32),

                    // PAYMENT METHOD SECTION
                    const Text(
                      'Payment Method',
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),

                    // GOOGLE PAY BUTTON WITH FUTURE BUILDER
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: Colors.grey.shade300),
                      ),
                      child: FutureBuilder<PaymentConfiguration>(
                        future: PaymentConfiguration.fromAsset(
                            'assets/gpay.json'),
                        builder: (context, snapshot) {
                          if (snapshot.hasData) {
                            return GooglePayButton(
                              paymentConfiguration: snapshot.data!,
                              paymentItems: [
                                PaymentItem(
                                  label: 'Total Booking Amount',
                                  amount: totalAmount.toString(),
                                  status: PaymentItemStatus.final_price,
                                )
                              ],
                              type: GooglePayButtonType.pay,
                              margin: const EdgeInsets.only(top: 8.0),
                              onPaymentResult: (result) {
                                debugPrint('Payment Result: $result');
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                      content: Text('Payment Successful!')),
                                );
                              },
                              loadingIndicator: const Center(
                                child: CircularProgressIndicator(),
                              ),
                              width: double.infinity,
                            );
                          } else {
                            return const Center(
                              child: CircularProgressIndicator(),
                            );
                          }
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // BOTTOM BAR - TOTAL AMOUNT DISPLAY
            Container(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -3),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Total Amount:',
                    style: TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w500),
                  ),
                  Text(
                    '₹$totalAmount',
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.blueAccent,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}