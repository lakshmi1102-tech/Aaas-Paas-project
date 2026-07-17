import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:my_projext/models/product_model.dart';
import 'package:my_projext/providers/cart_providers.dart';
import 'package:my_projext/productdetailsscreen.dart';

class CartBottomSheetScreen extends StatefulWidget {
  final ProductModel product;

  const CartBottomSheetScreen({
    super.key,
    required this.product,
  });

  @override
  State<CartBottomSheetScreen> createState() =>
      _CartBottomSheetScreenState();
}

class _CartBottomSheetScreenState
    extends State<CartBottomSheetScreen> {
  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.60,
      minChildSize: 0.60,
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
            children: [

              Stack(
                children: [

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
                            Color(0xCCFFFFFF),
                            Color(0x80FFFFFF),
                            Color(0x00FFFFFF),
                          ],
                        ),
                      ),
                    ),
                  ),

                  Positioned(
                    top: 20,
                    left: 20,
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(
                          Icons.keyboard_arrow_down,
                        ),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                    ),
                  ),

                  Positioned(
                    top: 20,
                    right: 75,
                    child: CircleAvatar(
                      radius: 22,
                      backgroundColor: Colors.white,
                      child: IconButton(
                        icon: const Icon(
                          Icons.favorite_border,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ),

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
                padding:
                    const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [

                    Text(
                      widget.product.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      "₹${widget.product.price}",
                      style: const TextStyle(
                        fontSize: 24,
                        color: Color(0xFFA53C0B),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 20),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    widget.product.quantity,
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 16,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),

          Consumer<CartProvider>(
  builder: (context, cartProvider, child) {
    bool isInCart = cartProvider.isInCart(widget.product);
    int quantity = cartProvider.getQuantity(widget.product);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 10),
      padding: const EdgeInsets.all(6),
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(35),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: isInCart
          ? Row(
              children: [

                // Quantity Section
                Expanded(
                  flex: 4,
                  child: Container(
                    height: 56,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.grey.shade100,
                    ),

                    child: Row(
                      mainAxisAlignment:
                          MainAxisAlignment.spaceEvenly,
                      children: [

                        IconButton(
                          onPressed: () {
                            cartProvider.decrement(
                              widget.product,
                            );
                          },
                          icon: const Icon(
                            Icons.remove,
                            color: Color(0xFF0A6B3A),
                          ),
                        ),

                        Text(
                          "$quantity",
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        IconButton(
                          onPressed: () {
                            cartProvider.increment(
                              widget.product,
                            );
                          },
                          icon: const Icon(
                            Icons.add,
                            color: Color(0xFF0A6B3A),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                // Cart Button
                Expanded(
                  flex: 5,
                  child: SizedBox(
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                ProductDetailsScreen(
                              product: widget.product,
                            ),
                          ),
                        );
                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color(0xFF0A6B3A),
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(30),
                        ),
                      ),

                      child: const Row(
                        mainAxisAlignment:
                            MainAxisAlignment.spaceEvenly,
                        children: [

                          Icon(
                            Icons.shopping_cart_outlined,
                            color: Colors.white,
                          ),

                          Text(
                            "Cart",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          Icon(
                            Icons.arrow_forward,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            )
          : SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  cartProvider.addToCart(
                    widget.product,
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor:
                      const Color(0xFF0A6B3A),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(35),
                  ),
                ),

                child: const Row(
                  mainAxisAlignment:
                      MainAxisAlignment.spaceBetween,
                  children: [

                    Text(
                      "Add to Cart",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    Icon(
                      Icons.arrow_forward,
                      color: Colors.white,
                    ),
                  ],
                ),
              ),
            ),
    );
  },
),

const SizedBox(height: 10),
                ],
          ),
        );
      },
    );
  }
}