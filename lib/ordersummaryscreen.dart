import 'package:flutter/material.dart';
import 'dart:async';
import 'package:my_projext/checkoutscreen.dart';
import 'package:my_projext/providers/cart_providers.dart';
import 'package:provider/provider.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


class OrderSummaryScreen extends StatefulWidget {
  const OrderSummaryScreen(
    {
      super.key,
      });

  @override
  State<OrderSummaryScreen> createState() => _OrderSummaryScreenState();
}



class _OrderSummaryScreenState extends State<OrderSummaryScreen> {
  
  bool showOrderPopup = false;
  int finalAmount=0;
  Future<void> placeOrder(int finalAmount) async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return;
    }

    final cartProvider = Provider.of<CartProvider>(
      context,
      listen: false,
    );

    await FirebaseFirestore.instance.collection("orders").add({
  "userId": user.uid,
  "status": "Placed",
  "orderDate": Timestamp.now(),
  "totalItems": cartProvider.totalItems,
  "totalAmount":finalAmount,

  // First product details (for Orders screen)
  "productNames": cartProvider.cartItems.map((item){
    return item.product.name;
  }).toList(),
  "quantities": cartProvider.cartItems.map((item){
    return item.product.name;
  }).toList(),

  // Complete cart
  "products": cartProvider.cartItems.map((item) {
    return {
      "productId": item.product.id,
      "name": item.product.name,
      "image": item.product.image,
      "price": item.product.price,
      "quantity": item.quantity,
      "totalPrice": item.totalPrice,
    };
  }).toList(),
});
  }

  @override
  Widget build(BuildContext context) {

     final cartProvider = Provider.of<CartProvider>(
    context,
    listen: true,
  );
     final cartItems = cartProvider.cartItems;

     int itemsTotal = cartProvider.totalPrice;

     int offer = 50;
      int taxes = 50;
     finalAmount = itemsTotal - offer + taxes;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          "Order Summary",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
        
                const Text(
                  "Items",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
        
                const SizedBox(height: 10),
        
                // Item Card
                 Container(
  padding: const EdgeInsets.all(15),

  decoration: BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(15),
  ),

  child: Column(
    children: cartItems.map((item) {

      return Padding(
        padding: const EdgeInsets.only(bottom: 15),

        child: Row(
          children: [

            Image.asset(
              item.product.image,
              height: 60,
              width: 60,
            ),

            const SizedBox(width: 12),


            Expanded(
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Text(
                    item.product.name,

                    style: const TextStyle(
                      fontWeight:
                          FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),


                  const SizedBox(height: 5),


                  Text(
                   "${item.quantity} x ${item.product.quantity}",
                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),


                  Text(
                    "₹${item.totalPrice}",

                    style: const TextStyle(
                      color: Colors.grey,
                    ),
                  ),

                ],
              ),
            ),


          ],
        ),
      );

    }).toList(),
  ),
   ),
        
                const SizedBox(height: 18),
        
                // Home + Landmark + Voice Note
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
        
                      // Home
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.location_on_outlined,
                              color: Color(0XFF154212)),
                          const SizedBox(width: 10),
        
                          const Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
        
                                Text(
                                  "Home",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
        
                                SizedBox(height: 3),
        
                                Text(
                                  "123, MG Road, Hyderabad",
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
        
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              "CHANGE",
                              style: TextStyle(
                                color: Color(0XFF154212),
                              ),
                            ),
                          ),
                        ],
                      ),
        
                      const SizedBox(height: 15),
        
                      // Landmark
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.place_outlined,
                              color: Color(0XFF154212)),
                          const SizedBox(width: 10),
        
                          const Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
        
                                Text(
                                  "Landmark",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
        
                                SizedBox(height: 3),
        
                                Text(
                                  "Behind Hanuman Temple",
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
        
                          TextButton(
                            onPressed: () {},
                            child: const Text(
                              "CHANGE",
                              style: TextStyle(
                                color: Color(0XFF154212),
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 15,),
        
                      // Voice Note
                      Container(
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFBCF0AE),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
        
                            const Icon(Icons.mic,
                                color: Color(0XFF154212)),
        
                            const SizedBox(width: 10),
        
                            const Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
        
                                  Text(
                                    "Voice Note",
                                    style: TextStyle(
                                      fontWeight:
                                          FontWeight.bold,
                                    ),
                                  ),
                                    Text("00:10"),
                                ],
                              ),
                            ),
        
                            TextButton(
                              onPressed: () {},
                              child: const Text("ADD",
                              style: TextStyle(
                                color: Color(0XFF154212),
                              ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
        
                const SizedBox(height: 15),
                // Date + Coupon
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
        
                      // Date
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_today_outlined,
                            color: Color(0XFF154212),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "04-02-2026",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text("12 PM to 1 PM"),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text("CHANGE",style: TextStyle(color: Color(0XFF154212)),),
                          ),
                        ],
                      ),
        
                      const Divider(),
        
                      // Coupon
                      Row(
                        children: [
                          const Icon(
                            Icons.discount_outlined,
                            color: Color(0XFF154212),
                          ),
                          const SizedBox(width: 10),
                          const Expanded(
                            child: Text(
                              "No Coupons Applied",
                              style: TextStyle(
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text("ADD",style: TextStyle(color: Color(0XFF154212),),),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
        
                const SizedBox(height: 15),
        
                // Booking
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Booking for someone else",
                        style: TextStyle(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text("Add Details",style: TextStyle(color: Color(0XFF154212)),),
                      ),
                    ],
                  ),
                ),
        
                const SizedBox(height: 15),
        
                // Payment Summary
                Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
        
                      const Text(
                        "Payment Summary",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
        
                      Divider(height: 15),
        
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Total Items"),
                          Text("${cartProvider.totalItems}")
                        ],
                      ),
        
                      const SizedBox(height: 8),
        
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text("Items Total"),
                          Text("₹$itemsTotal"),
                        ],
                      ),
        
                      const SizedBox(height: 8),
        
                      const Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Offer Applied"),
                          Text("-₹50"),
                        ],
                      ),
        
                      const SizedBox(height: 8),
        
                      const Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          Text("Taxes And Fees"),
                          Text("₹50"),
                        ],
                      ),
        
                      const Divider(),
        
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Amount To Pay",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "₹$finalAmount",
                            style: const TextStyle(
                              color: Color(0xff154212)
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
        
                const SizedBox(height: 20),
        
                const Text(
                  "Cancellation Policy\nPlease double check your order and address details before placing your order.",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
        
                const SizedBox(height: 25),
        
                SizedBox(
                  width: double.infinity,
                  height: 55,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                          const Color(0xFF154212),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                            BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () async{
                       await placeOrder(finalAmount);
                        setState(() {
                         showOrderPopup = true;
                       });
        
                    Timer(
                      const Duration(seconds: 2), 
                      () {
                      if (mounted){
                     Navigator.pushReplacement(
                     context,
                     MaterialPageRoute(
                      builder: (_) => CheckOutScreen(
                        totalAmount:finalAmount,
                        products:cartProvider.cartItems,
                      ),
                    ),
                  );
                 }
                });
                 },
                    child: const Text(
                      "Proceed To Pay",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),
        
              ],
            ),
          ),
        ),
        
       if (showOrderPopup)
        Container(
          width: double.infinity,
          height: double.infinity,
          color: Colors.white.withOpacity(0.5),
      ),

        if (showOrderPopup)
      Center(
        child: Container(
         width: 280,
      padding: const EdgeInsets.symmetric(
        horizontal: 20,
        vertical: 25,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: const [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            height: 70,
            width: 70,
            decoration: const BoxDecoration(
              color: Color(0xFF154212),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check,
              color: Colors.white,
              size: 40,
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Order Placed! 🎉",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            "Your order is confirmed and\nbeing prepared.",
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 14),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F1E7),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Column(
              children: [
                Text(
                  "Order ID",
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  "#ORD-7231",
                  style: TextStyle(
                    color: Colors.deepOrange,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            "Redirecting to tracking...",
            style: TextStyle(
              color: Colors.grey,
              fontSize: 13,
            ),
          ),

        ],
      ),
    ),
  ),
 ],
 ),
);
}
}