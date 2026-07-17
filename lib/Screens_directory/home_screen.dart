import 'package:carousel_slider/carousel_slider.dart';
import 'package:ecomerce_app/Screens_directory/product_details_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../model/product_model.dart';
import '../provider/category_provider.dart';
import '../provider/product_provider.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  TextEditingController searchController = TextEditingController();

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<CategoryProvider>().loadCategories();
      context.read<ProductProvider>().loadProducts();
    });
  }

  final List<String> banners = [
    "assets/images/banner4.png",
    "assets/images/banner5.png",
    "assets/images/banner6.png",
    "assets/images/banner7.png",
    "assets/images/banner1.png",
    "assets/images/banner2.png",
    "assets/images/banner3.png",
    "assets/images/banner.png",
  ];

  @override
  Widget build(BuildContext context) {
    final categoryProvider = context.read<CategoryProvider>();
    final productProvider = context.read<ProductProvider>();
    return Scaffold(
      appBar: AppBar(
        title: RichText(
          text: TextSpan(
            children: [
              TextSpan(
                text: "Shop",
                style: TextStyle(
                  color: Color(0xff050b0b),
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              TextSpan(
                text: "Easy",
                style: TextStyle(
                  color: Color(0xff0B6E4F),
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),

        backgroundColor: Color(0xfffbfcf8),

        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.notifications_outlined),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.shopping_cart_outlined),
          ),
        ],
      ),
      backgroundColor: Color(0xfffefefe),

      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.only(left: 10, right: 10),
          child: Column(
            children: [
              Container(
                height: 51,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 1),
                    ),
                  ],
                ),
                child: TextField(
                  controller: searchController,
                  onChanged: productProvider.searchProduct,
                  decoration: InputDecoration(
                    hintText: "Search products...",
                    hintStyle: TextStyle(color: Colors.grey),
                    prefixIcon: Icon(Icons.search, color: Color(0xff0B6E4F)),
                    suffixIcon: IconButton(
                      onPressed: () {},
                      icon: Icon(Icons.tune, color: Color(0xff0B6E4F)),
                    ),
                    border: InputBorder.none,
                    contentPadding: EdgeInsets.symmetric(vertical: 15),
                  ),
                ),
              ),
              SizedBox(height: 10),
              //==================================================================================================
              CarouselSlider(
                items: banners.map((image) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(
                      image,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  );
                }).toList(),
                options: CarouselOptions(
                  height: 155,
                  autoPlay: true,
                  autoPlayInterval: Duration(seconds: 3),
                  autoPlayAnimationDuration: Duration(milliseconds: 800),
                  enlargeCenterPage: true,
                  viewportFraction: 0.95,
                ),
              ),

              //==================================================================================================
              SizedBox(height: 23),
              SizedBox(
                height: 120,
                child: Consumer<CategoryProvider>(
                  builder: (context, provider, child) {
                    if (provider.isLoading) {
                      return const Center(child: CircularProgressIndicator());
                    }

                    return ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: provider.categories.length + 1,
                      itemBuilder: (context, index) {
                        String title = index == 0
                            ? "All"
                            : provider.categories[index - 1].categoryName;

                        IconData icon;

                        switch (title) {
                          case "electronics":
                            icon = Icons.headphones;
                            break;
                          case "jewelery":
                            icon = Icons.watch;
                            break;
                          case "men's clothing":
                            icon = Icons.man;
                            break;
                          case "women's clothing":
                            icon = Icons.woman;
                            break;
                          default:
                            icon = Icons.grid_view;
                        }

                        bool isSelected = provider.selectedIndex == index;

                        return GestureDetector(
                          onTap: () async {
                            // Category select
                            provider.changeCategory(index);

                            // Product load
                            final productProvider = context
                                .read<ProductProvider>();

                            if (index == 0) {
                              await productProvider.loadProducts();
                            } else {
                              await productProvider.loadProductsByCategory(
                                provider.categories[index - 1].categoryName,
                              );
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.only(right: 18),
                            child: Column(
                              children: [
                                Container(
                                  width: 65,
                                  height: 65,
                                  decoration: BoxDecoration(
                                    color: const Color(0xffedf2ef),
                                    shape: BoxShape.circle,
                                    border: Border.all(
                                      color: isSelected
                                          ? const Color(0xff1d951d)
                                          : Colors.transparent,
                                      width: 2,
                                    ),
                                  ),
                                  child: Icon(
                                    icon,
                                    size: 28,
                                    color: const Color(0xff248516),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                SizedBox(
                                  width: 75,
                                  child: Text(
                                    title,
                                    textAlign: TextAlign.center,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      color: isSelected
                                          ? const Color(0xff1d951d)
                                          : Colors.black,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),

              //==================================================================================================
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    " Special For You",
                    style: TextStyle(
                      color: Color(0xff050b0b),
                      fontWeight: FontWeight.w500,
                      fontSize: 20,
                    ),
                  ),

                  TextButton(
                    onPressed: () {},
                    child: Text(
                      "View All",
                      style: TextStyle(color: Color(0xff248516), fontSize: 16),
                    ),
                  ),
                ],
              ),

              //=================================================================================================================
              SizedBox(height: 15),
              Consumer<ProductProvider>(
                builder: (context, provider, child) {
                  if (provider.isLoading) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (provider.products.isEmpty) {
                    return Column(
                      children: const [
                        SizedBox(height: 40),
                        Icon(
                          Icons.search_off_rounded,
                          size: 80,
                          color: Colors.grey,
                        ),
                        SizedBox(height: 10),
                        Text(
                          "No Product Found",
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    );
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: provider.products.length,
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 8,
                          mainAxisSpacing: 8,
                          childAspectRatio: 0.67,
                        ),
                    itemBuilder: (context, index) {
                      ProductModel product = provider.products[index];

                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) =>
                                  ProductDetailsScreen(product: product),
                            ),
                          );
                        },
                        child: Card(
                          elevation: 3,
                          color: const Color(0xfff4f4f4),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Align(
                                alignment: Alignment.topRight,
                                child: Container(
                                  height: 30,
                                  width: 30,
                                  decoration: const BoxDecoration(
                                    color: Color(0xff248516),
                                    borderRadius: BorderRadius.only(
                                      topRight: Radius.circular(13),
                                      bottomLeft: Radius.circular(12),
                                    ),
                                  ),
                                  child: const Icon(
                                    Icons.favorite_border,
                                    color: Colors.white,
                                    size: 18,
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    10,
                                    0,
                                    10,
                                    10,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Center(
                                          child: Image.network(
                                            product.image,
                                            height: 110,
                                            fit: BoxFit.contain,
                                          ),
                                        ),
                                      ),
                                      const SizedBox(height: 10),
                                      Text(
                                        product.title,
                                        maxLines: 1,
                                        overflow: TextOverflow.ellipsis,
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 15,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Text(
                                        "\$${product.price}",
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              const Icon(
                                                Icons.star,
                                                color: Colors.amber,
                                                size: 18,
                                              ),
                                              const SizedBox(width: 4),
                                              Text(
                                                product.rating.toString(),
                                                style: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              buildDot(Colors.blue),
                                              buildDot(Colors.grey),
                                              buildDot(Colors.orange),
                                              buildDot(Colors.green),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

Widget buildDot(Color color) {
  return Container(
    margin: EdgeInsets.only(left: 4),
    height: 10,
    width: 10,
    decoration: BoxDecoration(color: color, shape: BoxShape.circle),
  );
}
