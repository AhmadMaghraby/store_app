import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:store_app/Model.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<String> items = [
    "assets/banners/Slider 1.png",
    "assets/banners/Slider 2.png",
    "assets/banners/Slider 3.png"
  ];

  List<CategoryModel> category = [
    CategoryModel(name: 'Fruits', image: "assets/category/Frame 402.png"),
    CategoryModel(name: 'Milk & egg', image: "assets/category/Frame 403.png"),
    CategoryModel(name: 'Beverages', image: "assets/category/Frame 406.png"),
    CategoryModel(name: 'Laundry', image: "assets/category/Frame 404.png"),
    CategoryModel(name: 'Vegetables', image: "assets/category/Frame 405.png"),
  ];

  List<ProductModel> product = [
    ProductModel(
      name: "Banana",
      image: "assets/fruits/Frame 400.png",
      price: "3.99",
      rate: "4.8",
      ratecount: "(287)",
    ),
    ProductModel(
      name: "Orange",
      image: "assets/fruits/Frame 401.png",
      price: "3.99",
      rate: "4.8",
      ratecount: "(287)",
    ),
    ProductModel(
      name: "Pepper",
      image: "assets/fruits/Frame 400 (1).png",
      price: "2.99",
      rate: "4.8",
      ratecount: "(287)",
    ),
  ];

  List<ProductModel> basketlist = [];

  bool _showContainer = false;

  void togglesellection(ProductModel product) {
    setState(() {
      if (basketlist.contains(product)) {
        basketlist.remove(product);
      } else {
        basketlist.add(product);
      }
    });
  }

  bool isselected(ProductModel product) => basketlist.contains(product);

  void removeFromBasket(ProductModel product) {
    setState(() {
      basketlist.remove(product);
    });
  }

  double calculateTotal() {
    double total = 0;
    for (var item in basketlist) {
      total += double.parse(item.price);
    }
    return total;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.motorcycle),
            SizedBox(width: 12),
            Text("61 Hopper street.."),
            SizedBox(width: 12),
            Icon(Icons.keyboard_arrow_down, size: 36),
            Spacer(),
            Icon(Icons.shopping_basket_outlined),
          ],
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      // Banner
                      CarouselSlider.builder(
                        itemCount: items.length,
                        itemBuilder: (context, index, _) =>
                            Image.asset(items[index]),
                        options: CarouselOptions(
                          height: 222,
                          viewportFraction: 0.8,
                          autoPlay: true,
                          autoPlayInterval: const Duration(seconds: 2),
                          enlargeCenterPage: true,
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Category
                      CarouselSlider.builder(
                        itemCount: category.length,
                        itemBuilder: (context, index, _) {
                          return Column(
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Image.asset(
                                  category[index].image,
                                  height: 60,
                                  width: 80,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(category[index].name),
                            ],
                          );
                        },
                        options: CarouselOptions(
                          height: 130,
                          viewportFraction: 0.3,
                          autoPlay: true,
                          autoPlayInterval: const Duration(seconds: 3),
                          enlargeCenterPage: true,
                        ),
                      ),

                      // Section title
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text("Fruits",
                                style: TextStyle(
                                    fontSize: 20, fontWeight: FontWeight.bold)),
                            Text("See All",
                                style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green)),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      // Products list
                      SizedBox(
                        height: 250,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: product.length,
                          itemBuilder: (context, index) {
                            return Card(
                              margin: const EdgeInsets.symmetric(horizontal: 8),
                              color: Colors.white,
                              child: SizedBox(
                                width: 150,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    // Product image
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Stack(
                                        children: [
                                          Container(
                                            decoration: BoxDecoration(
                                              color: Colors.grey.shade200,
                                              borderRadius:
                                              BorderRadius.circular(10),
                                            ),
                                            padding: const EdgeInsets.all(10),
                                            child: Image.asset(
                                              product[index].image,
                                              width: 150,
                                              height: 120,
                                            ),
                                          ),
                                          Positioned(
                                            bottom: 5,
                                            right: 5,
                                            child: GestureDetector(
                                              onTap: () => togglesellection(
                                                  product[index]),
                                              child: isselected(product[index])
                                                  ? const Icon(
                                                Icons.close,
                                                size: 30,
                                                color: Colors.black,
                                              )
                                                  : const Icon(
                                                Icons.add_circle,
                                                size: 30,
                                                color: Colors.black,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    // Product details
                                    Padding(
                                      padding: const EdgeInsets.only(left: 8.0),
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(product[index].name,
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.bold,
                                                  fontSize: 15)),
                                          const SizedBox(height: 5),
                                          Row(
                                            children: [
                                              Image.asset(
                                                  "assets/logo/star.png",
                                                  width: 18),
                                              const SizedBox(width: 5),
                                              Text(product[index].rate),
                                              const SizedBox(width: 5),
                                              Text(product[index].ratecount),
                                            ],
                                          ),
                                          const SizedBox(height: 5),
                                          Text("\$${product[index].price}",
                                              style: const TextStyle(
                                                  fontSize: 16,
                                                  fontWeight: FontWeight.bold,
                                                  color: Colors.green)),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),

              // Bottom button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: double.infinity,
                  height: 60,
                  decoration: BoxDecoration(
                    color: Colors.green,
                    borderRadius: BorderRadius.circular(7),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 170,
                        child: ListView.builder(
                          itemCount: basketlist.length,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                              padding: const EdgeInsets.only(left: 4.0),
                              child: Container(
                                width: 50,
                                height: 20,
                                decoration: const BoxDecoration(
                                    color: Colors.white, shape: BoxShape.circle),
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Image.asset(basketlist[index].image),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                      const Spacer(),
                      Container(
                        width: 2,
                        height: 40,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 10),

                      // View Basket
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            _showContainer = !_showContainer;
                          });
                        },
                        child: const Text(
                          "View Basket",
                          style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                      ),

                      const SizedBox(width: 20),
                      const Icon(
                        Icons.shopping_basket_outlined,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 10),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),

          // Basket container
          if (_showContainer)
            Positioned(
              bottom: 70,
              left: 16,
              right: 16,
              child: Container(
                height: 600,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.1),
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    // Header
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        border: Border(
                          bottom: BorderSide(color: Colors.grey, width: 0.5),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "Your Basket",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            "${basketlist.length} items",
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.grey,
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Basket items
                    Expanded(
                      child: basketlist.isEmpty
                          ? const Center(
                        child: Text(
                          "Your basket is empty",
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.grey,
                          ),
                        ),
                      )
                          : ListView.builder(
                        itemCount: basketlist.length,
                        itemBuilder: (context, index) {
                          final item = basketlist[index];
                          return ListTile(
                            leading: Image.asset(
                              item.image,
                              width: 50,
                              height: 50,
                            ),
                            title: Text(item.name),
                            subtitle: Text("\$${item.price}"),
                            trailing: IconButton(
                              icon: const Icon(Icons.remove_circle_outline,
                                  color: Colors.red),
                              onPressed: () => removeFromBasket(item),
                            ),
                          );
                        },
                      ),
                    ),

                    // Total and checkout
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: Colors.grey, width: 0.5),
                        ),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Total",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                "\$${calculateTotal().toStringAsFixed(2)}",
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.green,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton(
                              onPressed: () {
                                // Checkout logic here
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                padding: const EdgeInsets.symmetric(vertical: 16),
                              ),
                              child: const Text(
                                "Checkout",
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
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