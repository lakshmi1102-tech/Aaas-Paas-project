import 'package:flutter/material.dart';
// import 'package:my_projext/amulmilkscreen.dart';
import 'package:my_projext/productdetailsscreen.dart';
import 'package:my_projext/providers/cart_providers.dart';
import 'package:provider/provider.dart';
import 'package:my_projext/models/product_model.dart';


class CartBottomSheetScreen extends StatefulWidget {
       final ProductModel product;

  const CartBottomSheetScreen(
    {
      super.key,
      required this.product,
      }
      );

  @override
  State<CartBottomSheetScreen> createState() =>
      _CartBottomSheetScreenState();
}

class _CartBottomSheetScreenState extends State<CartBottomSheetScreen> {
  
  @override
  Widget build(BuildContext context) {
     final cartProvider = Provider.of<CartProvider>(
                        context,
                     listen: false,
                  );

    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.60,
      minChildSize: 0.6,
      maxChildSize: 0.95,
      builder: (context, scrollController) {
        return Container(
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Stack(
                children: [
                  // Green background container
                  Container(
                    height: 300,
                    width: double.infinity,
                    decoration: const BoxDecoration(
                      color: Color(0xFF69B158),
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      ),
                    ),
                    child: Center(
                      child: Image.asset(
                        widget.product.image,
                        height: 300,
                      ),
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      height: 100,
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(30),
                          topRight: Radius.circular(30),
                        ),
                        gradient: LinearGradient(
                          begin: Alignment.bottomCenter,
                          end: Alignment.topCenter,
                          colors: [
                           Color(0xCCFFFFFF), // white with ~80% opacity
                           Color(0x80FFFFFF), // white with ~50% opacity
                          Color(0x00FFFFFF),
                          ],
                          stops: [0.0, 0.5, 1.0],
                        ),
                      ),
                    ),
                  ),

                  // Down arrow button
                  Positioned(
                    top: 20,
                    left: 20,
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.keyboard_arrow_down),
                        onPressed: () => Navigator.pop(context),
                      ),
                    ),
                  ),

                  // Favorite button
                  Positioned(
                    top: 20,
                    right: 75,
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.favorite_border),
                        onPressed: () {},
                      ),
                    ),
                  ),

                  // Share button
                  Positioned(
                    top: 20,
                    right: 20,
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(Icons.share),
                        onPressed: () {},
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children:  [
                    Text(
                     widget.product.name,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                     "₹${widget.product.price}",
                      style: TextStyle(
                        fontSize: 24,
                        color: Color(0xFFA53C0B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

               Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                   widget.product.quantity,
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              Container(
                padding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 8,),
                margin: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: Colors.grey.shade200,width: 2)
                ),
                width: double.infinity,
                height: 80,
              child: ElevatedButton(

                 style: ElevatedButton.styleFrom(

                backgroundColor: const Color(0xFF0A6B3A),

                shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(35),
             ),
            ),


      onPressed: () {
      cartProvider.addToCart(
        widget.product,
      );

      Navigator.pop(context);

    },


    child: const Row(

      mainAxisAlignment:
          MainAxisAlignment.spaceBetween,

      children: [

        Text(
          "Add to Cart",
          style: TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),


        Icon(
          Icons.arrow_forward,
          color: Colors.white,
          size: 30,
        ),

      ],

    ),

  ),
),
  const SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }
}