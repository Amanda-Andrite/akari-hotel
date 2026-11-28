
import 'package:material_ui/material_ui.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  static const Color warmBrown = Color(0xFF704936);
  static const Color mossGreen = Color(0xFF596B4D);
  static const Color beige = Color(0xFFE8DCC7);
  static const Color cream = Color(0xFFF5EFE4);

  // List of products available in the shop, each with a name, price, category, and image path
  final List<Map<String, dynamic>> products = [
    {
      'name': 'Luxury Bathrobe',
      'price': 45.00,
      'category': 'Comfort',
      'image': 'assets/images/images (3).jpg',
    },
    {
      'name': 'Soft Cotton Towels',
      'price': 25.00,
      'category': 'Essentials',
      'image': 'assets/images/towels.jpg',
    },
    {
      'name': 'Hotel Toiletry Set',
      'price': 18.00,
      'category': 'Essentials',
      'image': 'assets/images/hotel-amenities-1600x1100-1.jpg',
    },
    {
      'name': 'Scented Candle',
      'price': 15.00,
      'category': 'Gifts',
      'image': 'assets/images/assets_product-images_marks-and-spencer-uk_gbmrkspn1jnkdpj2yduco_apothecary-calm-boxed-scented-candle-gift-amber-amber_large-1343978150.jpg',
    },
  ];

  final List<Map<String, dynamic>> cart = [];

  bool isCheckingOut = false;

  // Calculates the total price of all items in the bag.
  double get totalPrice {
    double total = 0;

    for (var item in cart) {
      total += item['price'];
    }

    return total;
  }

  void addToCart(Map<String, dynamic> product) {
    setState(() {
      cart.add(product);
    });

    // Show a snackbar message when a product is added to the cart
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product['name']} added to your bag!'),
      ),
    );
  }

  // Removes an item from the shopping bag.
  void removeFromCart(int index) {
    setState(() {
      cart.removeAt(index);
    });
  }

  // Saves the completed order to Firebase.
  Future<void> checkout() async {
    if (cart.isEmpty || isCheckingOut) return;

    setState(() {
      isCheckingOut = true;
    });

    try {
      // Creates a copy of the products in the shopping bag.
      List<Map<String, dynamic>> orderItems = cart.map((item) {
        return {
          'name': item['name'],
          'price': item['price'],
          'category': item['category'],
        };
      }).toList();

      await FirebaseFirestore.instance.collection('orders').add({
        'items': orderItems,
        'total': totalPrice,
        'status': 'Paid',
        'paymentMethod': 'Mock Payment',
        'createdAt': FieldValue.serverTimestamp(),
      });

      if (!mounted) return;

      setState(() {
        cart.clear();
        isCheckingOut = false;
      });

      Navigator.pop(context);

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Your order has been placed successfully!'),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      setState(() {
        isCheckingOut = false;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Something went wrong. Please try again.'),
        ),
      );
    }
  }

  // Opens the shopping bag and checkout window.
  void openShoppingBag() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(24),
        ),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, updateBag) {
            return Padding(
              padding: EdgeInsets.only(
                left: 24,
                right: 24,
                top: 24,
                bottom: MediaQuery.of(context).viewInsets.bottom + 24,
              ),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Text(
                      'YOUR SHOPPING BAG',
                      style: TextStyle(
                        color: mossGreen,
                        fontSize: 12,
                        letterSpacing: 2,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    const Text(
                      'Review your items.',
                      style: TextStyle(
                        color: warmBrown,
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                      ),
                    ),

                    const SizedBox(height: 20),

                    if (cart.isEmpty)
                      const Padding(
                        padding: EdgeInsets.symmetric(vertical: 30),
                        child: Center(
                          child: Text(
                            'Your shopping bag is empty.',
                            style: TextStyle(color: warmBrown),
                          ),
                        ),
                      ),

                    // Displays each item in the shopping bag.
                    ...cart.asMap().entries.map((entry) {
                      int index = entry.key;
                      Map<String, dynamic> item = entry.value;

                      return Container(
                        margin: const EdgeInsets.only(bottom: 12),
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: beige,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: Row(
                          children: [
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item['name'],
                                    style: const TextStyle(
                                      color: warmBrown,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    '€${item['price'].toStringAsFixed(2)}',
                                    style: const TextStyle(
                                      color: warmBrown,
                                    ),
                                  ),
                                ],
                              ),
                            ),

                            IconButton(
                              onPressed: () {
                                removeFromCart(index);
                                updateBag(() {});
                              },
                              icon: const Icon(
                                Icons.delete_outline,
                                color: warmBrown,
                              ),
                            ),
                          ],
                        ),
                      );
                    }),

                    if (cart.isNotEmpty) ...[
                      const SizedBox(height: 12),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            'Total',
                            style: TextStyle(
                              color: warmBrown,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            '€${totalPrice.toStringAsFixed(2)}',
                            style: const TextStyle(
                              color: warmBrown,
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'MOCK PAYMENT',
                        style: TextStyle(
                          color: mossGreen,
                          fontSize: 12,
                          letterSpacing: 1.5,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'This is a demonstration checkout. No real payment will be taken.',
                        style: TextStyle(
                          color: warmBrown,
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),

                      const SizedBox(height: 20),

                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: isCheckingOut
                              ? null
                              : () {
                                  checkout();
                                },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: mossGreen,
                            foregroundColor: cream,
                            padding: const EdgeInsets.symmetric(
                              vertical: 16,
                            ),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14),
                            ),
                          ),
                          child: Text(
                            isCheckingOut
                                ? 'Processing...'
                                : 'Place Order',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'AKARI HOTEL SHOP',
                style: TextStyle(
                  color: Color(0xFF596B4D),
                  fontSize: 12,
                  letterSpacing: 3,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),

              const Text(
                'A little luxury,\nto take home.',
                style: TextStyle(
                  color: warmBrown,
                  fontSize: 30,
                  fontWeight: FontWeight.w600,
                  height: 1.2,
                ),
              ),
              const SizedBox(height: 12),

              const Text(
                'Browse a collection of products inspired by your stay.',
                style: TextStyle(
                  color: warmBrown,
                  fontSize: 14,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 24),

              // Shopping bag opens the checkout window.
              InkWell(
                onTap: openShoppingBag,
                borderRadius: BorderRadius.circular(16),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: beige,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.shopping_bag_outlined,
                        color: warmBrown,
                      ),
                      const SizedBox(width: 12),
                      const Text(
                        'Your shopping bag',
                        style: TextStyle(
                          color: warmBrown,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        '${cart.length} items',
                        style: const TextStyle(
                          color: warmBrown,
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.arrow_forward_ios,
                        size: 15,
                        color: warmBrown,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 28),
              const Text(
                'OUR PRODUCTS',
                style: TextStyle(
                  color: warmBrown,
                  fontSize: 12,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),

              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length,
                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 16,
                  childAspectRatio: 0.67,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];

                  return Container(
                    decoration: BoxDecoration(
                      color: beige,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Image.asset(
                          product['image'],
                          height: 130,
                          width: double.infinity,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              height: 130,
                              width: double.infinity,
                              color: cream,
                              child: const Center(
                                child: Icon(
                                  Icons.image,
                                  size: 35,
                                  color: warmBrown,
                                ),
                              ),
                            );
                          },
                        ),

                        Padding(
                          padding: const EdgeInsets.all(10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product['category'],
                                style: const TextStyle(
                                  color: mossGreen,
                                  fontSize: 10,
                                ),
                              ),

                              const SizedBox(height: 4),

                              Text(
                                product['name'],
                                style: const TextStyle(
                                  color: warmBrown,
                                  fontWeight: FontWeight.bold,
                                  fontSize: 13,
                                ),
                              ),
                              const SizedBox(height: 6),

                              Text(
                                '€${product['price'].toStringAsFixed(2)}',
                                style: const TextStyle(
                                  color: warmBrown,
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 8),

                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () => addToCart(product),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: mossGreen,
                                    foregroundColor: cream,
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 8,
                                    ),
                                  ),
                                  child: const Text('Add to bag'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
