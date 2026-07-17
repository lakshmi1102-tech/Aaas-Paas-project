import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:intl/intl.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final user = FirebaseAuth.instance.currentUser;

    if (user == null) {
      return const Scaffold(
        body: Center(
          child: Text("User not logged in"),
        ),
      );
    }


    return Scaffold(
      appBar: AppBar(
        title: const Text("My Orders"),
        centerTitle: true,
      ),


      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection("orders")
            .where(
              "userId",
              isEqualTo: user.uid,
            )
              .orderBy(
               "orderDate",
             descending: true,
             )
           
            .snapshots(),


        builder: (context, snapshot) {


          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }


          if (!snapshot.hasData ||
              snapshot.data!.docs.isEmpty) {
            return const Center(
              child: Text(
                "No Orders Found",
                style: TextStyle(
                  fontSize: 18,
                ),
              ),
            );
          }


          final orders = snapshot.data!.docs;
       
          return ListView.builder(
            padding: const EdgeInsets.all(12),

            itemCount: orders.length,

            itemBuilder: (context, index) {


              final order = orders[index];

              final data =
                  order.data() as Map<String, dynamic>;


              Timestamp? timestamp =
                  data["orderDate"];


              String orderDate = "";

              if (timestamp != null) {
                orderDate =
                    DateFormat(
                      "dd MMM yyyy, hh:mm a",
                    ).format(
                      timestamp.toDate(),
                    );
              }


              List products =
                  data["products"] ?? [];


              return Card(

                elevation: 4,

                margin: const EdgeInsets.only(
                  bottom: 16,
                ),


                child: Padding(

                  padding:
                      const EdgeInsets.all(12),


                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,


                    children: [


                      Row(

                        mainAxisAlignment:
                            MainAxisAlignment.spaceBetween,

                        children: [


                          Text(
                            "Order #${order.id.substring(0,6)}",
                            style: const TextStyle(
                              fontWeight:
                                  FontWeight.bold,
                              fontSize: 16,
                            ),
                          ),


                          Container(

                            padding:
                                const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),

                            decoration:
                                BoxDecoration(
                              color:
                                  Colors.green.shade100,

                              borderRadius:
                                  BorderRadius.circular(20),
                            ),


                            child: Text(
                              data["status"] ?? "",
                              style: const TextStyle(
                                color: Colors.green,
                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          )

                        ],
                      ),



                      const SizedBox(height: 8),


                      Text(
                        "Date: $orderDate",
                      ),


                      Text(
                        "Total Items: ${data["totalItems"]}",
                      ),


                      Text(
                        "Amount Paid: ₹${data["totalAmount"]}",
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),


                      const Divider(),



                      const Text(
                        "Products",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),



                      const SizedBox(height: 8),



                      ListView.builder(

                        shrinkWrap: true,

                        physics:
                            const NeverScrollableScrollPhysics(),

                        itemCount:
                            products.length,


                        itemBuilder:
                            (context, productIndex) {


                          final product =
                              products[productIndex];


                          return Container(

                            margin:
                                const EdgeInsets.only(
                                  bottom: 10,
                                ),


                            child: Row(

                              children: [


                                ClipRRect(

                                  borderRadius:
                                      BorderRadius.circular(8),
                                  child: Image.asset(
                                      product["image"],
                                        height: 70,
                                          width: 70,
                                    fit:
                                        BoxFit.cover,
                                    errorBuilder:
                                        (context,
                                            error,
                                            stackTrace) {

                                      return Container(

                                        height: 70,

                                        width: 70,

                                        color:
                                            Colors.grey.shade300,
                                        child:
                                            const Icon(
                                              Icons.image,
                                            ),
                                      );
                                    },
                                  ),
                                ),



                                const SizedBox(
                                  width: 12,
                                ),



                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,


                                    children: [


                                      Text(

                                        product["name"],

                                        style:
                                            const TextStyle(
                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),


                                      Text(
                                        "Price: ₹${product["price"]}",
                                      ),


                                      Text(
                                        "Quantity: ${product["quantity"]}",
                                      ),


                                      Text(
                                        "Total: ₹${product["totalPrice"]}",
                                        style:
                                            const TextStyle(
                                          fontWeight:
                                              FontWeight.bold,
                                        ),
                                      ),

                                    ],
                                  ),
                                )

                              ],
                            ),
                          );
                        },
                      ),


                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}