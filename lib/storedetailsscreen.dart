  import 'package:flutter/material.dart';
import 'package:my_projext/cartbottomsheet.dart';
import 'package:my_projext/models/product_model.dart';

class StoreDetailsScreen extends StatelessWidget {
  final String imagePath;
  final String storeName;
  final String rating;

   StoreDetailsScreen({
    Key? key,
    required this.imagePath,
    required this.storeName,
    required this.rating,
  }) : super(key: key);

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
      builder: (_) =>  CartBottomSheetScreen(
        product: product,
      ),
    );
  }
    final List<ProductModel> groceryProducts = [
    ProductModel(
    id: "1",
    name: "Amul Taaza Milk",
    image: "assets/images/milk.jpg",
    category: "Groceries",
    quantity: "1 Ltr",
    price: 120,
    description: "Fresh Amul milk",
  ),
  ProductModel(
    id: "2",
    name: "Milk",
    image: "assets/images/eggs.jpg",
    category: "Groceries",
    quantity: "1 Ltr",
    price: 120,
    description: "Fresh Amul milk",
  ),
  ProductModel(
    id: "3",
    name: "Eggs",
    image: "assets/images/eggs.jpg",
    category: "Groceries",
    quantity: "8 pcs",
    price: 80,
    description: "Farm fresh eggs",
  ),
  ProductModel(
    id: "4",
    name: "Curd",
    image: "assets/images/dairy.jpg",
    category: "Dairy",
    quantity: "500 g",
    price: 45,
    description: "Fresh curd",
  ),
];
  final List<ProductModel> vegetableProducts = [
  ProductModel(
    id: "5",
    name: "Tomato",
    image: "assets/images/milk.jpg",
    category: "Vegetables",
    quantity: "1 kg",
    price: 40,
    description:
        "Fresh farm tomatoes. Rich in vitamins and perfect for curries, salads, and daily cooking.",
  ),

  ProductModel(
    id: "6",
    name: "Onion",
    image: "assets/images/eggs.jpg",
    category: "Vegetables",
    quantity: "1 kg",
    price: 35,
    description:
        "Fresh onions with excellent quality. Ideal for cooking and everyday kitchen use.",
  ),

  ProductModel(
    id: "7",
    name: "Potato",
    image: "assets/images/milk.jpg",
    category: "Vegetables",
    quantity: "1 kg",
    price: 30,
    description:
        "Fresh potatoes carefully selected for quality. Suitable for fries, curries, and snacks.",
  ),
  ProductModel(
    id: "8",
    name: "grains",
    image: "assets/images/milk.jpg",
    category: "Grains",
    quantity: "1 kg",
    price: 30,
    description:
        "Fresh potatoes carefully selected for quality. Suitable for fries, curries, and snacks.",
  ),
];


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:const Color.fromARGB(255, 14, 1, 1),

      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: const BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                blurRadius: 10,
                color: Colors.black12,
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    showCartBottomSheet(context,groceryProducts.first);
                  },
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    side: const BorderSide(
                      color: Color(0xff0A6B3A),
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Add to Cart",
                    style: TextStyle(
                      color: Color(0xff0A6B3A),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(width: 15),

              Expanded(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xff0A6B3A),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Buy Now",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                    Image.asset(
                      imagePath,
                      height: 330,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      height: 80,
                      right: 0,
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [
                          Colors.grey.shade200,
                          Colors.grey.shade200.withOpacity(0.2),
                         ],
                         ),
                        ),
                      ),),
                  

                  Positioned(
                    top: 10,
                    left: 16,
                    child: CircleAvatar(
                      backgroundColor: Colors.white,
                      child: IconButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        icon: const Icon(Icons.arrow_back),
                      ),
                    ),
                  ),

                Positioned(
                  top: 10,
                  right: 70,
                  child: CircleAvatar(
                    radius: 22,
                    backgroundColor: Colors.white,
                    child: IconButton(
                      onPressed: (){}, 
                      icon: Icon(Icons.favorite_border,color: Colors.black,
                    ),
                   ),
                  ),
               ),

               Positioned(
                top: 10,
                right: 16,
                child: CircleAvatar(
                 radius: 22,
                 backgroundColor: Colors.white,
                 child: IconButton(onPressed:(){}, 
                 icon: Icon(Icons.share_outlined,color: Colors.black,)),
                ),
                ),
                ],
              ),

              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Row(
                      children: [

                        Expanded(
                          child: Text(
                            storeName,
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),

                        //   Icons.star,
                        //   color: Colors.orange,
                        // ),const Icon(
            
                        const SizedBox(width: 4),

                        Text(
                          rating,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 12),

                    const Text(
                      "Description",
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      "Shiva Organic Market is established in the 2000,and quite popular for the range of products available over there",
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        height: 1.5,
                      ),
                    ),

                    const SizedBox(height: 12),
                    Divider(color: Colors.grey.shade300,thickness: 1,),
                    SizedBox(height: 20,),
                    buildSection(
                      context,
                      title: "Groceries",
                      products: groceryProducts,
                    ),

                    const SizedBox(height: 20),

                    buildSection(
                      context,
                      title: "Vegetables",
                      products: vegetableProducts,
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildSection(
    BuildContext context, {
    required String title,
    required List<ProductModel> products,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),

            const Text(
              "View All",
              style: TextStyle(
                fontSize: 15,
                color: Color(0xff0A6B3A),
                fontWeight: FontWeight.w600,
                decoration: TextDecoration.underline,
                decorationThickness: 2.5,
              ),
            ),
          ],
        ),

        const SizedBox(height: 1),

        SizedBox(
          height: 285,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: products.length,
            itemBuilder: (context, index) {

              final product = products[index];

              return Padding(
                padding: const EdgeInsets.only(right: 15),
                child: SizedBox(
                  width: 180,
                  child: StoreProductCard(
                      product:product,
                      onAddTap: () {
                  showCartBottomSheet(context,product);
                  },
                 ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

class StoreProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onAddTap;

  const StoreProductCard({
    super.key,
    required this.product,
    this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 180,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              height: 150,
              width: double.infinity,
                child: Center(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),
                  child: Image.asset(
                    product.image,
                    height: 150,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              product.quantity,
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 14,
              ),
            ),

            const Spacer(),

            Row(
              children: [
                Text(
                  "₹${product.price}",
                  style: const TextStyle(
                    color: Color(0xFFE46A2E),
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const Spacer(),

                InkWell(
                  onTap: onAddTap,
                  borderRadius: BorderRadius.circular(25),
                  child: Container(
                    height: 42,
                    width: 42,
                    decoration: const BoxDecoration(
                      color: Color(0xFF0A6B3A),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

