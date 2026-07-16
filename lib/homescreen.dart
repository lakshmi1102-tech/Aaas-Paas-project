import 'package:flutter/material.dart';
import 'package:my_projext/accountscreen.dart';
import 'package:my_projext/cartbottomsheet.dart';
import 'package:my_projext/storedetailsscreen.dart';
import 'package:my_projext/models/product_model.dart';
import 'package:my_projext/productdetailsscreen.dart';


class Homescreen extends StatefulWidget {
  const Homescreen({super.key});

  @override
  State<Homescreen> createState() => _HomescreenState();
}

class _HomescreenState extends State<Homescreen> {
  int selectedIndex = 0;
  String selectedCategory = "Groceries";

  void showCartBottomSheet(ProductModel product) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) => CartBottomSheetScreen(
        product: product,
      ),
    );
  }
  
  final List<ProductModel> allProducts = [
  ProductModel(
    id: "1",
    name: "Amul Taaza Milk",
    image: "assets/images/milk.jpg",
    category: "Groceries",
    quantity: "1 Ltr",
    price: 120,
      description: "Fresh Amul Taaza Milk. Rich in calcium and protein.",
  ),

  ProductModel(
    id: "2",
    name: "Eggs",
    image: "assets/images/eggs.jpg",
    category: "Groceries",
    quantity: "8 pcs",
    price: 80,
    description: "Farm fresh eggs.",
  ),

  ProductModel(
    id: "3",
    name: "Rice",
    image: "assets/images/grains.jpg",
    category: "grains",
    quantity: "5 kg",
    price: 350,
    description: "rghcvgbhj"
  ),

  ProductModel(
    id: "4",
    name: "Curd",
    image: "assets/images/dairy.jpg",
    category: "Dairy",
    quantity: "500 g",
    price: 45,
    description: "vbnm"
  ),

  ProductModel(
    id: "5",
    name: "Tomato",
    image: "assets/images/tomato.png",
    category: "Vegetables",
    quantity: "1 kg",
    price: 40,
    description: "ghj",
  ),

  ProductModel(
    id: "6",
    name: "Onion",
    image: "assets/images/onion.png",
    category: "Vegetables",
    quantity: "1 kg",
    price: 35,
    description: "fghj"
  ),
 ];
  
   final List<Map<String, String>> stores = [
    {
      "image": "assets/images/store.jpg",
      "name": "Shiva Organic Store",
      "rating": "4.5",
    },
    {
      "image": "assets/images/store2.jpg",
      "name": "Pallavi Vegetables Store",
      "rating": "4.7",
    },
  ];


  @override
  Widget build(BuildContext context) {
    final filteredProducts = allProducts
        .where((item) => item.category == selectedCategory)
        .toList();

    return Scaffold(
      backgroundColor: Colors.white,

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        selectedItemColor: const Color(0xFF0A6B3A),
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        onTap: (value) {
          setState(() {
            selectedIndex = value;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: "Search",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_bag_outlined),
            label: "Orders",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Account",
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children:[
       Row(
         mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
                  Row(
                  children: [
                    Icon(Icons.location_on_outlined,size: 30,),
                    SizedBox(width: 5),
                    Text(
                      "Home",
                      style: TextStyle(
                      fontSize: 22,
                     fontWeight: FontWeight.bold,
                       ),
                     ),
                    Icon(Icons.keyboard_arrow_down),
                   ],
                  ),
                  Text(
                 "Viveknagar, Jillelaguda",
                style: TextStyle(color: Colors.grey),
               ),
             ],
            ),

         GestureDetector(
          onTap: () {
            Navigator.push(context, MaterialPageRoute(builder:(context)=>Accountscreen()));
          },
           child: const Icon(Icons.person,
           size: 30,
           
           ),
         ),
        
      ],
     ),

     const SizedBox(height: 20),

// SEARCH BAR

    Container(
      height: 55,
      decoration: BoxDecoration(
      color: Colors.grey.shade100,
      borderRadius: BorderRadius.circular(15),
      border: Border.all(color: Colors.grey.shade300),
     ),
     child: Row(
       children: [
        SizedBox(width: 15,),
        Icon(Icons.search,size: 40,),

        SizedBox(width: 10,),

        Expanded(
          child: TextField(
          decoration: InputDecoration(
          border: InputBorder.none,
          hintText: "Search",
          ),
          ),
         ),
        SizedBox(
          height: 30,
          child: VerticalDivider(
            color: Colors.grey,
            thickness: 1,
            width: 8,
          ),
        ),
        SizedBox(width: 10,),
        Icon(Icons.mic,
        size: 30,
        color:Color(0XFF154212),
        )
       ],
     ),
),

const SizedBox(height: 20),

// BANNER 

ClipRRect(
  borderRadius: BorderRadius.circular(25),
  child: Image.asset(
    "assets/images/banner.jpg",
    width: double.infinity,
    height: 190,
    fit: BoxFit.cover,
  ),
),

const SizedBox(height: 25),

//SHOP BY CATEGORY

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const [
    Text(
      "Shop By Category",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    Text(
      "View All",
      style: TextStyle(
        color: Color(0xff0A6B3A),
        decoration: TextDecoration.underline,
        fontWeight: FontWeight.bold,
      ),
    ),
  ],
),

const SizedBox(height: 15),

SizedBox(
  height: 120,
  child: ListView(
    scrollDirection: Axis.horizontal,
    children: [

      CategoryItem(
        "assets/images/groceries.jpg",
        "Groceries",
        isSelected: selectedCategory == "Groceries",
        onTap: () {
          setState(() {
            selectedCategory = "Groceries";
          });
        },
      ),

      CategoryItem(
        "assets/images/grains.jpg",
        "Grains",
        isSelected: selectedCategory == "Grains",
        onTap: () {
          setState(() {
            selectedCategory = "Grains";
          });
        },
      ),

      CategoryItem(
        "assets/images/dairy.jpg",
        "Dairy",
        isSelected: selectedCategory == "Dairy",
        onTap: () {
          setState(() {
            selectedCategory = "Dairy";
          });
        },
      ),

      CategoryItem(
        "assets/images/vegetables.jpg",
        "Vegetables",
        isSelected: selectedCategory == "Vegetables",
        onTap: () {
          setState(() {
            selectedCategory = "Vegetables";
          });
        },
      ),
    ],
  ),
),

const SizedBox(height: 25),
// GROCERIES

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const [
    Text(
      "Groceries Near You",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    Text(
      "View All",
       style: TextStyle(
        decoration: TextDecoration.underline,
        color: Color(0xFF0A6B3A),
        fontWeight: FontWeight.bold,
        
      ),
    ),
  ],
),

const SizedBox(height: 15),

SizedBox(
  height: 290,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: filteredProducts.length,
    itemBuilder: (context, index) {
      final product = filteredProducts[index];

      return ProductCard(
        imagePath: product.image,
        name: product.name,
        qty: product.quantity,
        price:"₹${product.price}" ,

        onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ProductDetailsScreen(
                  product: product,
                ),
              ),
            ); 
        },
        onAddTap: () {
          showCartBottomSheet(product);
        },
      );
    },
  ),
),

const SizedBox(height: 25),

// STORES

Row(
  mainAxisAlignment: MainAxisAlignment.spaceBetween,
  children: const [
    Text(
      "Stores Near You",
      style: TextStyle(
        fontSize: 20,
        fontWeight: FontWeight.bold,
      ),
    ),
    Text(
      "View All",
      style: TextStyle(
        decoration: TextDecoration.underline,
        color: Color(0xFF0A6B3A),
        fontWeight: FontWeight.bold,
      ),
    ),
  ],
),

const SizedBox(height: 15),

SizedBox(
  height: 230,
  child: ListView.builder(
    scrollDirection: Axis.horizontal,
    itemCount: stores.length,
    itemBuilder: (context, index) {
      final store = stores[index];

      return Padding(
        padding: const EdgeInsets.only(right: 15),
        child: StoreCard(
          imagePath: store["image"]!,
          storeName: store["name"]!,
          rating: store["rating"]!,

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => StoreDetailsScreen(
                  imagePath: store["image"]!,
                  storeName: store["name"]!,
                  rating: store["rating"]!,
                ),
              ),
            );
          },
        ),
      );
    },
  ),
),

// const SizedBox(height: 20),
],
 ),
 ),
),
);

}
}



// CATEGORY ITEM 

Widget CategoryItem(
  String imagePath,
  String name, {
  required bool isSelected,
  VoidCallback? onTap,
}) {
  return GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(right: 12),
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: isSelected ? Colors.grey.shade400 : Colors.transparent,
          width: 2,
        ),
      ),
      child: Column(
        children: [
          CircleAvatar(
            radius: 35,
            backgroundImage: AssetImage(imagePath),
          ),
          const SizedBox(height: 5),
          Text(
            name,
            style: const TextStyle(fontWeight: FontWeight.w500,fontSize: 14),
          ),
        ],
      ),
    ),
  );
}

// PRODUCT CARD 

class ProductCard extends StatelessWidget {
  final String imagePath;
  final String name;
  final String qty;
  final String price;
  final VoidCallback? onTap;
  final VoidCallback? onAddTap;

  const ProductCard({
    super.key,
    required this.imagePath,
    required this.name,
    required this.qty,
    required this.price,
    this.onTap,
    this.onAddTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 170,
        margin: const EdgeInsets.only(right: 15),
        padding: EdgeInsets.all(0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Container(
                height: 160,
                child: Center(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      imagePath,
                      width: 150,
                      height: 150,
                      fit: BoxFit.cover , 
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 3),

              Text(
                qty,
                style: const TextStyle(
                  color: Colors.grey,
                ),
              ),

              const Spacer(),

              Row(
                children: [
                  Text(
                    price,
                    style: const TextStyle(
                      color: Color(0xffE46A2E),
                      fontWeight: FontWeight.bold,
                      fontSize: 18,
                    ),
                  ),

                  const Spacer(),

                  GestureDetector(
                    onTap: onAddTap,
                    child: Container(
                      height: 42,
                      width: 42,
                      decoration: const BoxDecoration(
                        color: Color(0xff0A6B3A),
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
      ),
    );
  }
}

// STORE CARD 

class StoreCard extends StatelessWidget {
  final String imagePath;
  final String storeName;
  final String rating;
  final VoidCallback? onTap;

  const StoreCard({
    super.key,
    required this.imagePath,
    required this.storeName,
    required this.rating,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 220,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: Colors.grey.shade300),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.asset(
                imagePath,
                height: 140,
                width: double.infinity,
                fit: BoxFit.cover,
              ),
            ),

            const SizedBox(height: 10),

            Text(
              storeName,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),

            // const Spacer(),
            SizedBox(height: 5,),

            Row(
              children: [
                const Text(
                  "Visit Store",
                  style: TextStyle(
                    decoration: TextDecoration.underline,
                    color: Color(0xff0A6B3A),
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Icon(
                  Icons.arrow_forward,
                  color: Color(0xff0A6B3A),
                  size: 18,
                ),

                const Spacer(),

                // const Icon(
                //   Icons.star,
                //   color: Colors.orange,
                //   size: 18,
                // ),

                // const SizedBox(width: 3),

                Text(
                  rating,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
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