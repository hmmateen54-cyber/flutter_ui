import 'package:flutter/material.dart';

// ✅ Reusable Product Card Widget
class productPage extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String price;

  const productPage({
    super.key,
    required this.imageUrl,
    required this.name,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 🔹 Product Image
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          // 🔹 Product Info
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  name,
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  price,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey[700],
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

// ✅ Product Page with Filter & Sort Buttons
class ProductPage extends StatelessWidget {
  const ProductPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(60),
        child: AppBar(
          backgroundColor: Colors.pinkAccent,
          flexibleSpace: SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // 🔹 Filter Button
                  ElevatedButton(
                    onPressed: () {
                      print('Filter clicked');
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.pinkAccent,
                      elevation: 0,
                    ),
                    child: Text('Filter'),
                  ),

                  Text(
                    'All Products',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  // 🔹 Sort Button
                  ElevatedButton.icon(
                    onPressed: () {
                      print('Sort clicked');
                    },
                    icon: Icon(Icons.sort, size: 18),
                    label: Text('Sort'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.pinkAccent,
                      elevation: 0,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.7,
          children: const [
            productPage(
              imageUrl:
                  'https://cdn.pixabay.com/photo/2017/07/02/19/51/shoes-2465599_640.jpg',
              name: 'Running Shoes',
              price: 'Rs. 3,499',
            ),
            productPage(
              imageUrl:
                  'https://cdn.pixabay.com/photo/2020/04/16/02/24/lebron-5048790_640.jpg',
              name: 'Adidas Sports',
              price: 'Rs. 4,799',
            ),
            productPage(
              imageUrl:
                  'https://cdn.pixabay.com/photo/2024/04/12/11/49/ai-generated-8691762_640.png',
              name: 'Black Sneakers',
              price: 'Rs. 2,999',
            ),
            productPage(
              imageUrl:
                  'https://cdn.pixabay.com/photo/2017/09/20/11/47/sneakers-2768263_640.png',
              name: 'Nike Air',
              price: 'Rs. 5,199',
            ),
          ],
        ),
      ),
    );
  }
}
