import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:nyka/cart/Cart.dart';
import 'package:nyka/favorite.dart';

class NykaHomeScreen extends StatefulWidget {
  const NykaHomeScreen({super.key});

  @override
  State<NykaHomeScreen> createState() => _NykaHomeScreenState();
}

class _NykaHomeScreenState extends State<NykaHomeScreen> {
  final List<String> bannerImage = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVfZPPjXXCZZk9DRGjBovHQ00Bexg3-BmuoA&s',
    'https://thumbs.dreamstime.com/b/cosmetics-skin-care-product-ads-bottle-banner-ad-beauty-products-blue-leaf-background-glittering-light-effect-225009983.jpg',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSiHqtgf48rkc0zTHrKHbNwUlGeqv0rL0sNZA&s',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTp0h-l_Od0I6VHNldc2pSRzKAc11hqfd830A&s',
    'https://i0.wp.com/www.themediaant.com/blog/wp-content/uploads/2024/12/letter-g.jpg?fit=740%2C549&ssl=1',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,

        title: Row(
          children: [
            Icon(Icons.keyboard_arrow_down),
            Image.network(
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRMdqoEjZWJfZ7kFgBnGiJFtcSxUf8aYDCCYg&s',
              height: 112,
              width: 103,
            ),
          ],
        ),

        actions: [
          Padding(
            padding: EdgeInsets.all(8.0),
            child: Icon(Icons.notifications_none_outlined),
          ),

          Padding(
            padding: EdgeInsets.all(8.0),
            child: IconButton(
              icon: Icon(Icons.favorite_border_outlined),
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => NykaaFavorite()),
                );
              },
            ),
          ),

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
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(11),
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'search',
                  contentPadding: EdgeInsets.symmetric(horizontal: 23),
                  prefixIcon: Icon(Icons.search, color: Colors.pink),

                  labelText: 'search',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(999),
                  ),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(11),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRf6SHmKogHFA_47SHP8_s3wJXqbloW5_dWHg&s',

                          width: 44,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('Skincare', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTVfZPPjXXCZZk9DRGjBovHQ00Bexg3-BmuoA&s',
                          width: 44,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('Haircare', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://c8.alamy.com/comp/2MGKPCC/makeup-beauty-and-brush-on-face-of-a-woman-in-studio-for-powder-cosmetic-product-aesthetic-model-person-with-professional-hands-for-facial-skincare-2MGKPCC.jpg',
                          width: 44,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('makeup', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://media.istockphoto.com/id/147643871/photo/girl-taking-a-shower.jpg?s=612x612&w=0&k=20&c=99naGgn30o_U6q5w0EUq_LjaojHeZdi2oCSwEp551uU=',
                          width: 63,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('bath&body ', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://www.shutterstock.com/image-photo/perfume-bottle-woman-spray-aroma-260nw-1989736265.jpg',
                          width: 44,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('fragrance', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSZr1l72zlyFZKCJ2rfw0n0pbveKnfwwoFMow&s',
                          width: 44,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text(' luxe ', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS9_G7HzvMuzT3CQDp9DdD0wiXsTlQ8eB2wd4LjCA-shIRs17pZopHCNPPPMwdnZUCtDoE&usqp=CAU',
                          width: 64,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('Appliances', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://media.istockphoto.com/id/882495390/photo/happiness.jpg?s=612x612&w=0&k=20&c=SVUBI4k1eTLtc8rUcO4iWAgOo7SUcUdT8qOE7p3G9F8=',
                          width: 54,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('wellness', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSvdtXu6Vx-XNUm18MhX6G_7OgPqljmzCN769q40urzGmJVkop5Zu2N4Lu87q2cs9pqDtU&usqp=CAU',
                          width: 54,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('everyday', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSHYNI2gTgRXyrPZJhVqHXdOJw2kiSj7tWR8w&s',
                          width: 44,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('gifting', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTYJr0hbn6p9DoxrHQg6sy9uSVlBlH4qIImYBy-3xDdw5Zrtm2oMJgCjMlMW482kKwlaJs&usqp=CAU',
                          width: 54,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('collection ', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://media.istockphoto.com/id/1845490220/photo/mother-and-baby-share-a-moment-of-love.jpg?s=612x612&w=0&k=20&c=jgY4h3XXdm4KtwSdR9xvU_ACPJpsEtzZ3fgpYPrSVpI=',
                          width: 54,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('mom&baby ', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://www.shutterstock.com/image-photo/cropped-young-muscular-man-trimming-600nw-2431414719.jpg',
                          width: 54,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('men', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://m.media-amazon.com/images/I/61M4UjU63CL._AC_UF350,350_QL80_.jpg',
                          width: 54,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('retail', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                    SizedBox(width: 10),
                    Column(
                      children: [
                        Image.network(
                          'https://m.media-amazon.com/images/I/61dHAP-P+hL._AC_UY1100_.jpg',
                          width: 54,
                          height: 30,
                          fit: BoxFit.cover,
                        ),
                        Text('Lingerie', style: TextStyle(fontSize: 12)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(11),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    Column(
                      children: [
                        Image.network(
                          'https://thumbs.dreamstime.com/b/cosmetics-skin-care-product-ads-bottle-banner-ad-beauty-products-blue-leaf-background-glittering-light-effect-225009983.jpg',
                          width: 299,
                          height: 299,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSiHqtgf48rkc0zTHrKHbNwUlGeqv0rL0sNZA&s',
                          width: 299,
                          height: 299,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTp0h-l_Od0I6VHNldc2pSRzKAc11hqfd830A&s',
                          width: 299,
                          height: 299,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Image.network(
                          'https://m.media-amazon.com/images/S/aplus-media-library-service-media/a3d44d07-fded-4ac9-958e-649451d3303b.__CR0,0,970,600_PT0_SX970_V1___.jpg',
                          width: 299,
                          height: 299,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Image.network(
                          'https://i0.wp.com/www.themediaant.com/blog/wp-content/uploads/2024/12/letter-g.jpg?fit=740%2C549&ssl=1',
                          width: 299,
                          height: 299,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTuEEGmmq--_OQ3C6fhPXB2KywTIRvReCjXYA&s',
                          width: 299,
                          height: 299,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Image.network(
                          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSiHqtgf48rkc0zTHrKHbNwUlGeqv0rL0sNZA&s',
                          width: 299,
                          height: 299,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    SizedBox(width: 8),
                    Column(
                      children: [
                        Image.network(
                          'https://images-static.naikaa.com/beauty-blog/wp-content/uploads/2025/10/needly-banner.jpg',
                          width: 299,
                          height: 299,
                          fit: BoxFit.cover,
                        ),
                      ],
                    ),
                    SizedBox(width: 8),
                  ],
                ),
              ),
            ),
            SizedBox(height: 15),
            Padding(
              padding: const EdgeInsets.all(11),
              child: Align(
                alignment: Alignment.centerLeft,
              
                child: Text(
                  " In The Spotlight",
              
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
            ),

            Padding(
              padding: EdgeInsets.all(11),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.network(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRL0EHN8xsYh5h3dHc6VVQ99-SS6QATpSFrQg&s',
                      width: 5226,
                      height: 308,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 9),
            Padding(
              padding: EdgeInsets.all(11),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.network(
                      'https://mir-s3-cdn-cf.behance.net/projects/404/8e2729209817549.Y3JvcCw5MjAsNzIwLDc5LDA.png',
                      width: 5226,
                      height: 308,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 9),

            Padding(
              padding: EdgeInsets.all(11),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.network(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ3ddrMXK40AOeO_Z0o4edGJ0Txf-xGpdLVlg&s',
                      width: 5226,
                      height: 308,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 9),
            Padding(
              padding: EdgeInsets.all(11),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.network(
                      'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSXmD7KWRGx7uLAXQBsaS69A5PVqDShj5YhW5nl1wXgEJfJpvWVbMwJ-27o6U1iJ2n09Cg&usqp=CAU',
                      width: 5226,
                      height: 308,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 9),
            Padding(
              padding: const EdgeInsets.all(11),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Image.network(
                      'https://m.media-amazon.com/images/S/aplus-media-library-service-media/a3d44d07-fded-4ac9-958e-649451d3303b.__CR0,0,970,600_PT0_SX970_V1___.jpg',

                      width: 5226,
                      height: 308,
                      fit: BoxFit.cover,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 9),

            Padding(
              padding: EdgeInsets.all(11),
              child: CarouselSlider(
                options: CarouselOptions(
                  height: 180,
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
                      fit: BoxFit.cover, // cleaner than BoxFit.fill
                      width: double.infinity,
                    ),
                  );
                }).toList(),
              ),
            ),

            Container(
              padding: EdgeInsets.all(16),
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
                      Text('10% Off on *699 '),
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
                      Text('10% Off on *599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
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
                      Text('10% Off on *299 '),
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
                      Text('10% Off on *599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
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
                      Text('10% Off on *299 '),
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
                      Text('10% Off on *599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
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
                      Text('10% Off on *299 '),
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
                      Text('10% Off on *599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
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
                      Text('10% Off on *299 '),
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
                      Text('10% Off on *599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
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
                      Text('10% Off on *299 '),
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
                      Text('10% Off on *599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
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
                      Text('10% Off on *299 '),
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
                      Text('10% Off on *599'),
                    ],
                  ),
                  SizedBox(width: 2),
                ],
              ),
            ),
            Container(
              padding: EdgeInsets.all(16),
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
}
