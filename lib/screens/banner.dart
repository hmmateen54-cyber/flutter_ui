import 'package:flutter/material.dart';

class Screens extends StatelessWidget {
  const Screens({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🔹 Small Carousel Above Banner
            Padding(
              padding: const EdgeInsets.only(top: 12, left: 12),
              child: SizedBox(
                height: 120, // Carousel height
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    SmallCarouselCard(
                      imageUrl:
                          'https://cdn.pixabay.com/photo/2015/03/24/18/09/childrens-shoes-687958_640.jpg',
                      title: 'Casual Shoes',
                    ),
                    SmallCarouselCard(
                      imageUrl:
                          'https://cdn.pixabay.com/photo/2019/11/26/20/02/shoes-4655403_640.jpg',
                      title: 'Formal Shoes',
                    ),
                    SmallCarouselCard(
                      imageUrl:
                          'https://cdn.pixabay.com/photo/2021/03/08/12/46/loafers-6079036_640.jpg',
                      title: 'Sneakers',
                    ),
                    SmallCarouselCard(
                      imageUrl:
                          'https://cdn.pixabay.com/photo/2014/10/27/18/34/leather-shoes-505338_640.jpg',
                      title: 'Sports Shoes',
                    ),
                    SmallCarouselCard(
                      imageUrl:
                          'https://cdn.pixabay.com/photo/2014/10/27/18/34/leather-shoes-505338_640.jpg',
                      title: 'Sports Shoes',
                    ),
                  ],
                ),
              ),
            ),

            // 🔹 Banner Section
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SizedBox(
                  height: 200,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.network(
                        'https://cdn.pixabay.com/photo/2018/07/31/11/30/shoes-3574855_640.jpg',
                        fit: BoxFit.cover,
                      ),
                      Container(
                        color: Colors.black.withOpacity(0.4),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(16.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'New Arrival',
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Explore our latest collection\nof stylish shoes just for you.',
                              style: TextStyle(
                                fontSize: 16,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: 16),
                            ElevatedButton(
                              onPressed: () {
                                print('Explore button pressed');
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pinkAccent,
                                foregroundColor: Colors.white,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: Text('Explore Now'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // 🔹 Product Cards Grid Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: GridView.count(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.7,
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                children: [
                  ProductCard(
                    imageUrl:
                        'https://cdn.pixabay.com/photo/2017/07/02/19/51/shoes-2465599_640.jpg',
                    name: 'Running Shoes',
                    price: 'Rs. 3,499',
                  ),
                  ProductCard(
                    imageUrl:
                        'https://cdn.pixabay.com/photo/2020/04/16/02/24/lebron-5048790_640.jpg',
                    name: 'Adidas Sports',
                    price: 'Rs. 4,799',
                  ),
                  ProductCard(
                    imageUrl:
                        'https://cdn.pixabay.com/photo/2017/09/20/11/47/sneakers-2768263_640.png',
                    name: 'Black Sneakers',
                    price: 'Rs. 2,999',
                  ),
                  ProductCard(
                    imageUrl:
                        'https://cdn.pixabay.com/photo/2024/04/12/11/49/ai-generated-8691762_640.png',
                    name: 'Nike Air',
                    price: 'Rs. 5,199',
                  ),
                ],
              ),
            ),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// ✅ Reusable Product Card Widget
class ProductCard extends StatelessWidget {
  final String imageUrl;
  final String name;
  final String price;

  const ProductCard({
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
          ClipRRect(
            borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            child: Image.network(
              imageUrl,
              height: 150,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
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

// ✅ Small Carousel Card Widget
class SmallCarouselCard extends StatelessWidget {
  final String imageUrl;
  final String title;

  const SmallCarouselCard({
    super.key,
    required this.imageUrl,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 100, // Small card width
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            Expanded(
              child: Image.network(
                imageUrl,
                fit: BoxFit.cover,
                width: double.infinity,
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(6.0),
              child: Text(
                title,
                style: TextStyle(fontSize: 12),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
