
import 'package:provider/provider.dart';

import '../model/cart_model.dart';
import 'package:flutter/material.dart';
import '../model/product_model.dart';

import '../provider/cart_provider.dart';
import '../provider/wishlist_provider.dart';


class ProductDetailsScreen extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsScreen({super.key, required this.product});

  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  int quantity = 1;
  int selectedTab = 0;

  // bool isFavorite = false;

  //
  // @override
  // void initState() {
  //   super.initState();
  //   if (cartItems.isEmpty) {
  //     cartItems.addAll(SharedPrefHelper.getCart());
  //   }
  // }

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = context.watch<WishlistProvider>();
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 290,
                decoration: BoxDecoration(color: Color(0xfff8f8f8)),
                child: Stack(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.network(
                          widget.product.image,
                          height: 190,
                          fit: BoxFit.contain,
                        ),
                        SizedBox(height: 30),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            CircleAvatar(
                              radius: 5,
                              backgroundColor: Color(0xff1d951d),
                            ),
                            SizedBox(width: 4),
                            CircleAvatar(radius: 4),
                            SizedBox(width: 4),
                            CircleAvatar(radius: 4),
                            SizedBox(width: 4),
                            CircleAvatar(radius: 4),
                            SizedBox(width: 4),
                            CircleAvatar(radius: 4),
                          ],
                        ),
                      ],
                    ),

                    Positioned(
                      top: 15,
                      left: 15,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(
                            Icons.arrow_back_ios_new,
                            color: Colors.black,
                            size: 20,
                          ),
                        ),
                      ),
                    ),

                    Positioned(
                      top: 15,
                      right: 15,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(
                          onPressed: () {},
                          icon: Icon(
                            Icons.share,
                            color: Colors.black,
                            size: 22,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      top: 15,
                      right: 65,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(
                          // onPressed: () async {
                          //   setState(() {
                          //     isFavorite = !isFavorite;
                          //   });
                          //   int index = wishlistItems.indexWhere(
                          //     (item) => item.product.id == widget.product.id,
                          //   );
                          //
                          //   if (index == -1) {
                          //     wishlistItems.add(
                          //       WishlistModel(product: widget.product),
                          //     );
                          //
                          //     await SharedPrefHelper.saveWishlist(
                          //       wishlistItems,
                          //     );
                          //     wishlistNotifier.value = getWishlistCount();
                          //     updateWishlistCount();
                          //
                          //     ScaffoldMessenger.of(context).showSnackBar(
                          //       SnackBar(content: Text("Added to Wishlist")),
                          //     );
                          //   } else {
                          //     wishlistItems.removeWhere(
                          //       (item) => item.product.id == widget.product.id,
                          //     );
                          //     wishlistNotifier.value = getWishlistCount();
                          //
                          //     ScaffoldMessenger.of(context).showSnackBar(
                          //       SnackBar(
                          //         content: Text("Removed from Wishlist"),
                          //       ),
                          //     );
                          //   }
                          //   await SharedPrefHelper.saveWishlist(wishlistItems);
                          //   updateWishlistCount();
                          // },
                          // // icon: Icon(
                          // //   isFavorite ? Icons.favorite : Icons.favorite_border,
                          // //   color: isFavorite ? Colors.red : Colors.black,
                          // // ),
                          onPressed: () async {
                            final wishlistProvider = context
                                .read<WishlistProvider>();

                            bool alreadyAdded = wishlistProvider.isFavorite(
                              widget.product.id,
                            );

                            await wishlistProvider.toggleWishlist(
                              widget.product,
                            );

                            if (!context.mounted) return;

                            ScaffoldMessenger.of(context).hideCurrentSnackBar();

                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  alreadyAdded
                                      ? "Removed from Wishlist"
                                      : "Added to Wishlist",
                                ),
                                duration: const Duration(seconds: 2),
                                backgroundColor: alreadyAdded
                                    ? Colors.red
                                    : Colors.green,
                                behavior: SnackBarBehavior.floating,
                              ),
                            );
                          },

                          icon: Icon(
                            wishlistProvider.isFavorite(widget.product.id)
                                ? Icons.favorite
                                : Icons.favorite_border,
                            color:
                                wishlistProvider.isFavorite(widget.product.id)
                                ? Colors.red
                                : Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              Padding(
                padding: EdgeInsets.only(left: 15, right: 15),
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      widget.product.title,
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                      ),
                    ),

                    SizedBox(height: 15),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "₹ ${widget.product.price}",
                          style: TextStyle(
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                            color: Colors.black,
                          ),
                        ),

                        Text(
                          "Seller : Syed Noman",
                          style: TextStyle(
                            fontSize: 19,
                            fontWeight: FontWeight.w600,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 12),

                    Row(
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 5,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xff4fa432),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.star, color: Colors.amber, size: 18),
                              SizedBox(width: 5),
                              Text(
                                "${widget.product.rating}",
                                style: TextStyle(
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          "  (${widget.product.ratingCount} Reviews)",
                          style: TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),
                    Text(
                      "Color",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 9),
                    Row(
                      children: [
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: Color(0xff4ca02b),
                        ),
                        SizedBox(width: 8),
                        CircleAvatar(
                          radius: 15,
                          backgroundColor: Color(0xff3b6d98),
                        ),
                        SizedBox(width: 8),
                        CircleAvatar(radius: 15, backgroundColor: Colors.red),
                        SizedBox(width: 8),
                        CircleAvatar(radius: 15, backgroundColor: Colors.amber),
                        SizedBox(width: 8),
                        CircleAvatar(radius: 15, backgroundColor: Colors.grey),
                      ],
                    ),
                    SizedBox(height: 13),
                    Divider(color: Color(0xff38911f), thickness: 0),

                    SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedTab = 0;
                              });
                            },
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: selectedTab == 0
                                    ? Color(0xff289824)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Center(
                                child: Text(
                                  "Description",
                                  style: TextStyle(
                                    color: selectedTab == 0
                                        ? Colors.white
                                        : Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedTab = 1;
                              });
                            },
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: selectedTab == 1
                                    ? Color(0xff289824)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Center(
                                child: Text(
                                  "Reviews",
                                  style: TextStyle(
                                    color: selectedTab == 1
                                        ? Colors.white
                                        : Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 10),

                        Expanded(
                          child: GestureDetector(
                            onTap: () {
                              setState(() {
                                selectedTab = 2;
                              });
                            },
                            child: Container(
                              height: 40,
                              decoration: BoxDecoration(
                                color: selectedTab == 2
                                    ? Color(0xff289824)
                                    : Colors.transparent,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Center(
                                child: Text(
                                  "Specification",
                                  style: TextStyle(
                                    color: selectedTab == 2
                                        ? Colors.white
                                        : Colors.black,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: 20),

                    if (selectedTab == 0)
                      Text(
                        widget.product.description,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w400,
                        ),
                      ),

                    if (selectedTab == 1)
                      Container(
                        height: 80,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  SizedBox(width: 5),
                                  Text(
                                    "4.5 / 5  ",
                                    style: TextStyle(
                                      fontSize: 26,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Icon(Icons.star, color: Colors.amber),
                                  Icon(Icons.star, color: Colors.amber),
                                  Icon(Icons.star, color: Colors.amber),
                                  Icon(Icons.star, color: Colors.amber),
                                  Icon(Icons.star_half, color: Colors.amber),
                                ],
                              ),

                              Text(
                                "Reviews 120 ",
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                    if (selectedTab == 2)
                      Container(
                        height: 212,
                        width: double.infinity,
                        decoration: BoxDecoration(
                          color: Colors.grey.shade300,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(10.0),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.scatter_plot,
                                    color: Color(0xff289824),
                                  ),
                                  SizedBox(width: 17),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Category",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 19,
                                        ),
                                      ),
                                      Text(
                                        widget.product.category,
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              Padding(
                                padding: EdgeInsets.all(2.0),
                                child: Divider(),
                              ),

                              Row(
                                children: [
                                  Icon(
                                    Icons.currency_rupee,
                                    color: Color(0xff289824),
                                  ),
                                  SizedBox(width: 17),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Price",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 19,
                                        ),
                                      ),
                                      Text(
                                        "\$ ${widget.product.price}",
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),

                              Padding(
                                padding: EdgeInsets.all(2.0),
                                child: Divider(),
                              ),

                              Row(
                                children: [
                                  Icon(Icons.badge, color: Color(0xff289824)),
                                  SizedBox(width: 17),
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      Text(
                                        "Product ID",
                                        style: TextStyle(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w700,
                                          fontSize: 19,
                                        ),
                                      ),
                                      Text(
                                        " ${widget.product.id}",
                                        style: TextStyle(
                                          color: Colors.black87,
                                          fontSize: 15,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              SizedBox(height: 8),
                            ],
                          ),
                        ),
                      ),

                    SizedBox(height: 25),

                    Text(
                      "Quantity",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 10),

                    Container(
                      height: 45,
                      width: 110,
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          IconButton(
                            onPressed: () {
                              if (quantity > 1) {
                                setState(() {
                                  quantity--;
                                });
                              }
                            },
                            icon: Icon(Icons.remove),
                          ),
                          Text(
                            quantity.toString(),
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 18,
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              setState(() {
                                quantity++;
                              });
                            },
                            icon: Icon(Icons.add, color: Color(0xff0B6E4F)),
                          ),
                        ],
                      ),
                    ),

                    SizedBox(height: 20),

                    SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: OutlinedButton(
                              onPressed: () async {
                                bool added = await context
                                    .read<CartProvider>()
                                    .addToCart(
                                      CartModel(
                                        product: widget.product,
                                        quantity: quantity,
                                      ),
                                    );

                                if (!context.mounted) return;

                                if (added) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      backgroundColor: Colors.green,
                                      content: Text("Product added to cart"),
                                    ),
                                  );
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                        "Product is already added to cart",
                                      ),
                                    ),
                                  );
                                }
                              },
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: Color(0xff289824),
                                  width: 2,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Text(
                                "Add to Cart",
                                style: TextStyle(
                                  color: Color(0xff0B6E4F),
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),

                        SizedBox(width: 13),

                        Expanded(
                          child: SizedBox(
                            height: 50,
                            child: ElevatedButton(
                              onPressed: () {},
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.transparent,
                                shadowColor: Colors.transparent,
                                elevation: 0,
                                padding: EdgeInsets.zero,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Ink(
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Color(0xff289824),
                                      Color(0xff119016),
                                    ],
                                  ),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Center(
                                  child: Text(
                                    "Buy Now",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 16,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 20),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
