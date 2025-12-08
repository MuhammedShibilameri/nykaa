import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:nyka/favorite.dart';
import 'package:nyka/cart/Cart.dart';

class OfferPage extends StatefulWidget {
  const OfferPage({super.key});

  @override
  State<OfferPage> createState() => _OfferpageState();
}

class _OfferpageState extends State<OfferPage> {
  final List<String> bannerImage = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTokJrxDCkwsNm2LamXqiXAr8YsecZMyh3-IQ&s',
    'https://images-static.nykaa.com/uploads/0c8cbf60-3604-4953-a21d-e1d861a21d33.jpg?tr=cm-pad_resize,w-600',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_C9yIewSO9iN_-cDPh80xW_S3X0zTmslsnQ&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRhXixRdrLQ4RoqUGLww6R6Pt1iSbo3Dh8g2A&s',
    'https://res.cloudinary.com/conferences-and-exhibitions-pvt-ltd/image/upload/v1718951029/Nykaa_reinforce.jpg',
  ];
  final List<String> bannerImages = [
    'https://images-static.nykaa.com/uploads/c705e121-ecee-4951-8e2a-96e7f1c931dc.jpg?tr=cm-pad_resize,w-600',
    'https://images-static.nykaa.com/uploads/c6e6b032-aa7b-4618-949d-123c0c1eb4b1.jpg?tr=cm-pad_resize,w-600',
    'https://images-static.nykaa.com/uploads/58ada450-a5a7-41ee-a9de-e0765c4e782c.jpg?tr=cm-pad_resize,w-600',

    'https://images-static.nykaa.com/uploads/90f42c0a-226e-44e9-b3c3-5d9445ee33f2.jpg?tr=cm-pad_resize,w-600',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Offers',
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w500,
            fontSize: 19,
          ),
        ),
        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.notifications_none_outlined),
          ),
          SizedBox(width: 12),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: IconButton(
              icon: Icon(Icons.favorite_border_outlined),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => NykaaFavorite()),
                );
              },
            ),
          ),
          SizedBox(width: 12),
          Padding(
            padding: EdgeInsets.all(8.0),
            child: IconButton(
              icon: Icon(Icons.shopping_bag_outlined),
              onPressed: () {
                Navigator.of(
                  context,
                ).push(MaterialPageRoute(builder: (context) => ShopingCart()));
              },
            ),
          ),
          SizedBox(width: 12),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(11),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  contentPadding: EdgeInsets.symmetric(horizontal: 23),
                  prefixIcon: Icon(Icons.search, color: Colors.pink),
                  labelText: 'Search',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: EdgeInsets.all(11),
              child: Text(
                "Entering Now: MVP Deals",
                style: TextStyle(
                  fontSize: 32,
                  color: Colors.pink,
                  fontWeight: FontWeight.w900,
                ),
                textAlign: TextAlign.center,
              ),
            ),

            SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.all(11),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Center(
                      child: Wrap(
                        spacing: 12,
                        children: [
                          buildTag('', "Cerave  "),
                          buildTag('', "Lereal paris  "),
                          buildTag('', "M.A.C  "),
                          buildTag('', "Lakme  "),
                          buildTag("", "Maybeline Ney York  "),
                          buildTag("", "Nykaa Cosmetics  "),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(11),
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 280,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  autoPlayInterval: Duration(seconds: 3),
                  viewportFraction: 0.9,
                ),
                items: bannerImage.map((img) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      img,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                }).toList(),
              ),
            ),

            SizedBox(height: 22),

            Text(
              "Shop By Category",
              style: TextStyle(
                fontSize: 32,
                color: Colors.pink,
                fontWeight: FontWeight.w900,
              ),
              textAlign: TextAlign.center,
            ),

            SizedBox(height: 2),

            Padding(
              padding: EdgeInsets.all(11),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Row(
                      children: [
                        _buildCategory(
                          'https://adn-static2.nykaa.com/media/wysiwyg/2019/product5.jpg?tr=w-400,pr-true',
                          'Up To 70% Off',
                          'Top Appliances',
                        ),
                        _buildCategory(
                          'https://shop.beauty-heroes.com/cdn/shop/products/the-power-hair-bundle-918963.jpg?v=1674810551&width=1600',
                          'Up To 60% Off',
                          'Hair heroes ',
                        ),
                        _buildCategory(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgw5c49Wyw6f4YvzSC3ZH-SIT1xs8xZjWzeg&s',
                          'Up To 40% Off',
                          'Everyday Scents ',
                        ),
                        _buildCategory(
                          'data:image/jpeg;base64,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',
                          'Up To 40% Off',
                          'Cleanse & Tone',
                        ),
                        _buildCategory(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvr6eRjZoxiEw5otP1mt6R--dkt3H-f0-PuA&s',
                          'Up To 50% Off',
                          'Face Makeup ',
                        ),
                        _buildCategory(
                          'https://www.zeromakeup.com/cdn/shop/files/LipstickSmokeyPink2.jpg?v=1758004099&width=480',
                          'Up To 60% Off',
                          'lipsticks',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Text(
              "Wait's Over. Shop Now.",
              style: TextStyle(
                fontSize: 32,
                color: Colors.pink,
                fontWeight: FontWeight.w900,
              ),
              textAlign: TextAlign.center,
            ),

            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_luov0kCeBCUwsKfeln3cUu-q4OK6kkUo8Q&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 60% Off'),
                      Text('10% Off on ₹699 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHzRWqGbA0uz9U5h1pTDQF84vw1BlysUYmuw&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRh2lINx8pED5dV67EPWbKXb2oTzRatquzKw&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/uploads/32725695-91b7-4e6d-89ce-c98b8c4b8f5f.jpg?tr=cm-pad_resize,w-300',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTz7QySU4y9nqS4U_P2mYsu_1Qbfez1VUwlCKyzPyZLKmZOXLpv-l_jcrtsFiM-tF0rUpM&usqp=CAU',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/media/catalog/product/8/f/8fa22b8NYKAB00001235_1.jpg',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRhXixRdrLQ4RoqUGLww6R6Pt1iSbo3Dh8g2A&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS8WcpVP3KTfDXDH_tmVBUGGuvtpJvaLr8_XO9DAvF5B4Ofk8mq29f8N5ZvsqRuCaUFqTc&usqp=CAU',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/media/catalog/product/4/5/452b231NYKAC00002297_7.jpg?tr=w-500',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/media/catalog/product/9/6/96c9f3fNYKAC00002302_1N.jpg',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/uploads/8b1f1eed-444a-467d-a6a6-d9fd57efecaa.jpeg?tr=cm-pad_resize,w-300',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAMy0tDsHCED56wHVLp4ByPik02nUP6HIb3g&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/media/catalog/product/3/3/332d176NYKAC00000165_1.jpg?tr=w-500',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/media/catalog/product/0/9/09ff34b8904245706210_1.png',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzLRrgKPnWEQNk75zgRwT8Ia4NOXoZA7jK0w&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZcbztha-8L0woRRF5Il_SYtPB8EpSD5alfQ&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(11),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Row(
                      children: [
                        _buildCategory(
                          'https://adn-static2.nykaa.com/media/wysiwyg/2019/product5.jpg?tr=w-400,pr-true',
                          'Up To 70% Off',
                          'Top Appliances',
                        ),
                        _buildCategory(
                          'https://shop.beauty-heroes.com/cdn/shop/products/the-power-hair-bundle-918963.jpg?v=1674810551&width=1600',
                          'Up To 60% Off',
                          'Hair heroes ',
                        ),
                        _buildCategory(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgw5c49Wyw6f4YvzSC3ZH-SIT1xs8xZjWzeg&s',
                          'Up To 40% Off',
                          'Everyday Scents ',
                        ),
                        _buildCategory(
                          'data:image/jpeg;base64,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',
                          'Up To 40% Off',
                          'Cleanse & Tone',
                        ),
                        _buildCategory(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvr6eRjZoxiEw5otP1mt6R--dkt3H-f0-PuA&s',
                          'Up To 50% Off',
                          'Face Makeup ',
                        ),
                        _buildCategory(
                          'https://www.zeromakeup.com/cdn/shop/files/LipstickSmokeyPink2.jpg?v=1758004099&width=480',
                          'Up To 60% Off',
                          'lipsticks',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(11),
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 100,
                  autoPlay: true,
                  enlargeCenterPage: true,
                  autoPlayInterval: const Duration(seconds: 1),
                  viewportFraction: 1,
                ),
                items: bannerImages.map((img) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(0),
                    child: Image.network(
                      img,
                      fit: BoxFit.cover,
                      width: double.infinity,
                    ),
                  );
                }).toList(),
              ),
            ),

            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS_luov0kCeBCUwsKfeln3cUu-q4OK6kkUo8Q&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 60% Off'),
                      Text('10% Off on ₹699 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTHzRWqGbA0uz9U5h1pTDQF84vw1BlysUYmuw&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTRh2lINx8pED5dV67EPWbKXb2oTzRatquzKw&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/uploads/32725695-91b7-4e6d-89ce-c98b8c4b8f5f.jpg?tr=cm-pad_resize,w-300',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/uploads/8b1f1eed-444a-467d-a6a6-d9fd57efecaa.jpeg?tr=cm-pad_resize,w-300',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSAMy0tDsHCED56wHVLp4ByPik02nUP6HIb3g&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/media/catalog/product/3/3/332d176NYKAC00000165_1.jpg?tr=w-500',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on ₹299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://images-static.nykaa.com/media/catalog/product/0/9/09ff34b8904245706210_1.png',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on ₹599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(11),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQzLRrgKPnWEQNk75zgRwT8Ia4NOXoZA7jK0w&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Up To 50% Off'),
                      Text('10% Off on *299 '),
                    ],
                  ),

                  Column(
                    children: [
                      Image.network(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZcbztha-8L0woRRF5Il_SYtPB8EpSD5alfQ&s',
                        width: 230,
                        height: 299,
                      ),
                      Text('Flat To 35% Off'),
                      Text('10% Off on *599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategory(String imageUrl, String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              imageUrl,
              width: 100,
              height: 100,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Colors.pink,
            ),
          ),
          Text(subtitle, style: TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget buildTag(String icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(1),
        border: Border.all(color: Colors.pink),
        boxShadow: [
          BoxShadow(
            color: Colors.pink,
            blurRadius: 5,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,

        children: [
          SizedBox(width: 8),

          Text(
            text,
            style: const TextStyle(
              fontSize: 16,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
