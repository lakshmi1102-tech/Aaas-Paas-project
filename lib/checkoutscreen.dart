import 'package:flutter/material.dart';
import 'package:my_projext/homescreen.dart';
import 'package:my_projext/models/product_model.dart';
import 'package:provider/provider.dart';
import 'package:my_projext/providers/cart_providers.dart';
import 'package:my_projext/models/cart_item.dart';
   class CheckOutScreen extends StatefulWidget {

  final int totalAmount;
  final List<CartItem> products;


  const CheckOutScreen({
    super.key,
    required this.totalAmount,
    required this.products,
  });

  @override
  State<CheckOutScreen> createState() => _CheckOutScreenState();
}

class _CheckOutScreenState extends State<CheckOutScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6EF),

      appBar: AppBar(
        backgroundColor:Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
            
          }, 
        ),
        title: const Text(
          "Checkout",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              /// Top green check circle
              Container(
                height: 100,
                width: 100,
                decoration: const BoxDecoration(
                  color: Color(0xFF154212),
                  shape: BoxShape.circle,
                  border: Border()
                ),
                  child: Center(
                    child: Container(
                      width: 50,
                      height: 50,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: Colors.white
                      ),
                      child: const Icon(
                        Icons.check,
                        color: Color(0XFF154212),
                        size: 28,
                        
                      ),
                    ),
                  ),
            
              ),
        
              const SizedBox(height: 20),
        
              /// Order placed text
              const Text(
                "Order Placed!",
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
        
              const SizedBox(height: 8),
        
              const Text(
                "We'll send updates on WhatsApp.",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 15,
                ),
              ),
        
              const SizedBox(height: 25),
        
              /// What happens next
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "What happens next",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
        
              const SizedBox(height: 20),
        
              /// Progress row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  stepItem(
                    icon: Icons.shopping_bag,
                    title: "Merchant\npacking",
                    isActive: true,
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      height: 2,
                      color: Colors.grey.shade300,
                    ),
                  ),
                  stepItem(
                    icon: Icons.delivery_dining,
                    title: "On the way",
                    isActive: false,
                  ),
                  Expanded(
                    child: Container(
                      margin: const EdgeInsets.symmetric(horizontal: 8),
                      height: 2,
                      color: Colors.grey.shade300,
                    ),
                  ),
                  stepItem(
                    icon: Icons.home,
                    title: "Delivered",
                    isActive: false,
                  ),
                ],
              ),
        
              const SizedBox(height: 30),
        
              /// Order details card
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  children: [
                    /// Order id and delivery time
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: const [
                        Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [
                            Text(
                              "ORDER ID",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "#AP9876",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 16,
                              ),
                            ),
                          ],
                        ),
        
                        Column(
                          crossAxisAlignment:
                              CrossAxisAlignment.end,
                          children: [
                            Text(
                              "EXPECTED DELIVERY",
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 12,
                              ),
                            ),
                            SizedBox(height: 4),
                            Text(
                              "Tomorrow, 10am - 2pm",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 14,
                                color:Colors.red,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
        
                    const SizedBox(height: 18),
                  Column(
                    children:widget.products.map((item){
                    /// Product row
                  return  Padding(
                      padding: const EdgeInsets.only(bottom: 15),
                      child: Row(
                        children: [
                          Container(
                            height: 65,
                            width: 65,
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: const Color(0xFFDFF0D8),
                              borderRadius: BorderRadius.circular(14),
                            ),
                            child: Image.asset(
                              item.product.image,
                              fit: BoxFit.contain,
                            ),
                          ),
                      
                          const SizedBox(width: 12),
                      
                           Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                 item.product.name,
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                 "${item.quantity} x ${item.product.quantity}" ,
                                  style: TextStyle(
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                      
                           Text(
                            "${item.totalPrice}",
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                        ],
                      ),
                    );
           }).toList(),
              ),
        
                    const SizedBox(height: 18),
        
                    /// Total amount
                    Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Total Amount Paid",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        Text(
                         "₹${widget.totalAmount}",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 20,
                            color: Color(0xFF154212),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
        
              SizedBox(height: 30,),
        
              /// Track order button
              SizedBox(
                width: double.infinity,
                height: 55,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF154212),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  onPressed: () {
                    // next tracking screen ki velthundi
                  },
                  child: const Text(
                    "Track my order",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),
        
              const SizedBox(height: 14),
        
              TextButton(
                onPressed: () {
        
          Provider.of<CartProvider>(
           context,
           listen: false,
        ).clearCart();
        
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(
        builder: (context) => const Homescreen(),
            ),
            (route) => false,
          );
        },
                child: const Text(
                  "Continue shopping",
                  style: TextStyle(
                    color: Color(0xFF154212),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget stepItem({
    required IconData icon,
    required String title,
    required bool isActive,
  }) {
    return Column(
      children: [
        Container(
          height: 38,
          width: 38,
          decoration: BoxDecoration(
            color: isActive
                ? const Color(0xFF154212)
                : Colors.grey.shade200,
            shape: BoxShape.circle,
          ),
          child: Icon(
            icon,
            color: isActive ? Colors.white : Colors.grey,
            size: 20,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w500,
            color: isActive ? Colors.black : Colors.grey,
          ),
        ),
      ],
    );
  }
}