import 'package:flutter/material.dart';
import 'package:my_projext/models/product_model.dart';
import 'package:my_projext/ordersummaryscreen.dart';
import 'package:my_projext/cartbottomsheet.dart';
import 'package:provider/provider.dart';
import 'package:my_projext/providers/cart_providers.dart';


class ProductDetailsScreen extends StatelessWidget {
  final ProductModel product;

  const ProductDetailsScreen({
    super.key,
    required this.product,
  });

   final List<Map<String, String>> kiranaStores = const [
  {
    "name": "Shiva Kirana Store",
    "distance": "1 km away",
  },
  {
    "name": "Pallavi Grocery",
    "distance": "2 km away",
  },
  {
    "name": "Fresh Mart",
    "distance": "3 km away",
  },
];

void showCartBottomSheet(
  BuildContext context,
  ProductModel product,
) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(
        top: Radius.circular(25),
      ),
    ),
    builder: (_) => CartBottomSheetScreen(
      product: product,
    ),
  );
}
  @override
  Widget build(BuildContext context) {
      return Scaffold(
  backgroundColor: Colors.white,

  body: Column(
    children: [

      Expanded(
        child: SingleChildScrollView(
          child: Column(
            children: [

              Stack(
                children: [

                  Container(
                    height: 360,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0xFF69B158),
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(35),
                        bottomRight: Radius.circular(35),
                      ),
                    ),

                    child: SafeArea(
                      child: Column(
                        children: [

                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 10,
                            ),

                            child: Row(
                              mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,

                              children: [

                                CircleAvatar(
                                  radius: 22,
                                  backgroundColor: Colors.white,

                                  child: IconButton(
                                    onPressed: (){
                                      Navigator.pop(context);
                                    },

                                    icon: const Icon(
                                      Icons.arrow_back,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),


                                Row(
                                  children: [

                                    CircleAvatar(
                                      radius: 22,
                                      backgroundColor: Colors.white,

                                      child: IconButton(
                                        onPressed: () {},

                                        icon: const Icon(
                                          Icons.favorite_border,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),


                                    const SizedBox(width: 12),


                                    CircleAvatar(
                                      radius: 22,
                                      backgroundColor: Colors.white,

                                      child: IconButton(
                                        onPressed: () {},

                                        icon: const Icon(
                                          Icons.share,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ),

                                  ],
                                ),

                              ],
                            ),
                          ),


                          Expanded(
                            child: Center(

                              child: Image.asset(
                                product.image,

                                height: 260,

                                fit: BoxFit.contain,
                              ),

                            ),
                          ),

                        ],
                      ),
                    ),
                  ),


                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,

                    child: Container(
                      height: 50,

                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,

                          colors: [
                            Colors.white,
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),

                ],
              ),
           Padding(
             padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      // Product name + Price
      Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              product.name,

              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
          ),
          Text(
            "₹${product.price}",

            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFFA53C0B),
            ),
          ),
        ],
      ),
      const SizedBox(height: 6),
      Text(
        product.quantity,

        style: const TextStyle(
          color: Colors.grey,
          fontSize: 16,
          fontWeight: FontWeight.w500,
        ),
      ),
      const SizedBox(height: 20),
      const Divider(),
      const SizedBox(height: 10),
      const Text(
        "Description",

        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.black,
        ),
      ),
      const SizedBox(height: 10),
      Text(
        product.description,
        style: const TextStyle(
          fontSize: 15,
          color: Colors.black54,
          height: 1.6,
        ),
      ),

      const SizedBox(height: 20),

      const Divider(),

      const SizedBox(height: 10),

      // Nearby Stores

      Card(
        elevation: 3,

        shadowColor: Colors.black12,

        color: Colors.white,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(22),
        ),


        child: Padding(
          padding: const EdgeInsets.all(18),


          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              const Text(
                "Available At 3 Stores Nearby",

                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black87,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              ...kiranaStores.map(

                (store) => Container(

                  margin: const EdgeInsets.only(
                    bottom: 12,
                  ),


                  padding: const EdgeInsets.all(14),


                  decoration: BoxDecoration(

                    borderRadius:
                        BorderRadius.circular(16),


                    border: Border.all(
                      color: const Color(0xffDDDDDD),
                    ),

                  ),



                  child: Row(

                    children: [


                      Container(

                        height: 48,
                        width: 48,


                        decoration: BoxDecoration(

                          color: const Color(0xffEAF8EC),

                          borderRadius:
                              BorderRadius.circular(12),

                        ),


                        child: const Icon(

                          Icons.store,

                          color: Color(0xFF0A6B3A),

                          size: 25,

                        ),

                      ),

                      const SizedBox(width: 15),


                      Expanded(

                        child: Column(

                          crossAxisAlignment:
                              CrossAxisAlignment.start,
                          children: [

                            Text(

                              store["name"]!,

                              style: const TextStyle(

                                fontSize: 16,

                                fontWeight:
                                    FontWeight.w600,

                                color: Colors.black,

                              ),

                            ),

                            const SizedBox(height: 5),

                            Text(

                              store["distance"]!,

                              style: const TextStyle(

                                fontSize: 13,

                                color: Colors.grey,

                              ),

                            ),
                          ],

                        ),

                      ),



                      const Icon(

                        Icons.arrow_forward_ios,

                        size: 16,

                        color: Colors.grey,

                      ),

                    ],

                  ),

                ),

              ),

            ],

          ),

        ),

      ),

const SizedBox(height: 20),

],
),
),
],
),
),
),
],
),
bottomNavigationBar: SafeArea(
  child: Container(

    padding: const EdgeInsets.fromLTRB(
      16,
      12,
      16,
      16,
    ),

    decoration: const BoxDecoration(

      color: Colors.white,

      boxShadow: [

        BoxShadow(
          color: Color(0x18000000),
          blurRadius: 12,
          offset: Offset(0, -3),
        ),

      ],

    ),


    child: Row(

      children: [


        // ADD TO CART BUTTON

        Expanded(

          child: OutlinedButton(

            onPressed: () {

            Provider.of<CartProvider>(
              context,
              listen: false,).addToCart(product);
           showCartBottomSheet(
                context,
               product,
            );
         },


            style: OutlinedButton.styleFrom(

              minimumSize:
                  const Size(0, 55),


              side: const BorderSide(

                color: Color(0xFF0A6B3A),

                width: 1.5,

              ),


              shape:
                  RoundedRectangleBorder(

                borderRadius:
                    BorderRadius.circular(30),

              ),

            ),


            child: const Text(

              "Add to Cart",


              style: TextStyle(

                color: Color(0xFF0A6B3A),

                fontSize: 16,

                fontWeight:
                    FontWeight.w600,

              ),

            ),

          ),

        ),



        const SizedBox(width: 12),




        // BUY NOW BUTTON

        Expanded(

          child: ElevatedButton(


            onPressed: () {


              Navigator.push(

                context,

                MaterialPageRoute(
                  builder: (_) =>
                    OrderSummaryScreen(),

                ),

              );


            },



            style: ElevatedButton.styleFrom(


              backgroundColor:
                  const Color(0xFF0A6B3A),


              minimumSize:
                  const Size(0, 55),


              elevation: 0,


              shape:
                  RoundedRectangleBorder(

                borderRadius:
                    BorderRadius.circular(30),

              ),

            ),

            child: const Text(

              "Buy Now",

              style: TextStyle(

                color: Colors.white,

                fontSize: 16,

                fontWeight:
                    FontWeight.w600,

              ),

            ),

          ),

        ),

      ],

    ),

  ),

),

);
  }
}