import 'package:ecomerce_app/Screens_directory/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';


import '../../provider/cart_provider.dart';
import '../../shared_preferences/shared_pref_helper.dart';
import '../navigatoion_bar_screen.dart';
import 'cart_data.dart';


class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  // double get totalPrice {
  //   double total = 0;
  //
  //   for (var item in cart) {
  //     total += item.product.price * item.quantity;
  //   }
  //
  //   return total;
  // }
  double get totalPrice {
    double total = 0;

    for (var item in context.read<CartProvider>().cart) {
      total += item.product.price * item.quantity;
    }

    return total;
  }
  @override
  Widget build(BuildContext context) {
    final cartProvider=context.watch<CartProvider>();
    return Scaffold(
      appBar: AppBar(title: Text("My Cart"), centerTitle: true),
      backgroundColor: Color(0xfff5f5f5),
      body: cartProvider.cart.isEmpty
          ? Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.green.shade50,
              child: Icon(
                Icons.shopping_cart_outlined,
                size: 60,
                color: Color(0xff289824),
              ),
            ),

            SizedBox(height: 20),

            Text(
              "Your Cart is Empty",
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),

            SizedBox(height: 10),

            Text(
              "Add items to start shopping",
              style: TextStyle(color: Colors.grey),
            ),

            SizedBox(height: 30),

            SizedBox(
              width: 180,
              height: 50,

              child: ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => NavigatoionBarScreen(),
                    ),
                  );
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xff289824),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),

                child: Text(
                  "Shop Now",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ],
        ),
      )
          : Column(
        children: [
          Expanded(
            child: ListView.builder(
      itemCount: cartProvider.cart.length,
              itemBuilder: (context, index) {
                final item = cartProvider.cart[index];

                return Card(
                  elevation: 0,
                  color: Colors.white,

                  margin: EdgeInsets.symmetric(
                    horizontal: 15,
                    vertical: 5,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(12),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 75,
                          height: 110,
                          decoration: BoxDecoration(
                            color: Color(0xffF5F5F5),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Padding(
                            padding: EdgeInsets.all(10),
                            child: Image.network(
                              item.product.image,
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),

                        SizedBox(width: 15),

                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      item.product.title,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),

                                  IconButton(
                                    onPressed: () async {
                                      // setState(() {
                                      //   cartItems.removeAt(index);
                                      // });
                                      //
                                      // if (cartItems.isEmpty) {
                                      //   await SharedPrefHelper.clearCart();
                                      // } else {
                                      //   await SharedPrefHelper.saveCart(
                                      //     cartItems,
                                      //   );
                                      // }
                                      // cartNotifier.value = getCartCount();

                                        await context.read<CartProvider>().removeCart(index);

                                    },
                                    icon: Icon(
                                      Icons.delete_outline,
                                      color: Colors.red,
                                      size: 28,
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(height: 3),

                              Text(
                                item.product.category,
                                style: TextStyle(
                                  color: Colors.grey.shade500,
                                  fontSize: 15,
                                ),
                              ),

                              SizedBox(height: 2),

                              Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    "₹ ${(item.product.price * item.quantity).toStringAsFixed(2)}",
                                    style: TextStyle(
                                      color: Color(0xff289824),
                                      fontSize: 19,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),

                                  Container(
                                    width: 100,
                                    height: 41,
                                    decoration: BoxDecoration(
                                      color: Color(0xffF5F5F5),
                                      borderRadius: BorderRadius.circular(
                                        20,
                                      ),
                                      border: Border.all(
                                        color: Colors.grey.shade300,
                                      ),
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                      MainAxisAlignment.spaceEvenly,
                                      children: [
                                        InkWell(
                                          // onTap: () async {
                                          //   if (item.quantity > 1) {
                                          //     setState(() {
                                          //       item.quantity--;
                                          //     });
                                          //     await SharedPrefHelper.saveCart(
                                          //       cartItems,
                                          //     );
                                          //   // }
                                          // },

                                        onTap: () {
                                  context.read<CartProvider>().decreaseQuantity(index);
                                  },
                                          child: Icon(Icons.remove),
                                        ),

                                        Text(
                                          item.quantity.toString(),
                                          style: TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),

                                        InkWell(
                                          // onTap: () async {
                                          //   setState(() {
                                          //     item.quantity++;
                                          //   });
                                          //   await SharedPrefHelper.saveCart(
                                          //     cartItems,
                                          //   );
                                          // },
                                          onTap: () {
                                            context.read<CartProvider>().increaseQuantity(index);
                                          },
                                          child: Icon(
                                            Icons.add,
                                            color: Color(0xff289824),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          Container(
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(30),
                topRight: Radius.circular(30),
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 52,
                  padding: EdgeInsets.symmetric(horizontal: 15),
                  decoration: BoxDecoration(
                    color: Color(0xffF5F5F5),
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: "Enter Discount Code",
                            border: InputBorder.none,
                          ),
                        ),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: Text(
                          "Apply",
                          style: TextStyle(
                            color: Color(0xff289824),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 18),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Subtotal",
                      style: TextStyle(fontSize: 17, color: Colors.grey),
                    ),
                    Text(
                      "₹ ${cartProvider.cart.first.product.price.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 10),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Total",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      "₹ ${cartProvider.totalPrice.toStringAsFixed(2)}",                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Color(0xff289824),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: Text(
                      "Checkout",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
