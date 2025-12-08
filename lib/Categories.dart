import 'package:flutter/material.dart';
import 'package:nyka/NykaaShop.dart';
import 'package:nyka/favorite.dart';
import 'package:nyka/cart/Cart.dart';

class Categories extends StatefulWidget {
  const Categories({super.key});

  @override
  State<Categories> createState() => _CategoriesState();
}

class _CategoriesState extends State<Categories> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          "Shop Nykaa",
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.black,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.notifications_none_rounded),
          ),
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
          Padding(
            padding: const EdgeInsets.all(8.0),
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

      body: ListView(
        padding: const EdgeInsets.all(11),

        children: [
          InkWell(
            onTap: () {
              Navigator.of(
                context,
              ).push(MaterialPageRoute(builder: (context) => Nykaashop()));
            },
            child: buildNykaaTile(
              title: "Categories",
              images: [
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSdMUKkywpoApbayR9PEDzZTzl3O3A-sYcUfg&s",
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQyJbSihc8dGgpTShl15rehF5WuidxWt4CYGA&s",
                "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNv2QsOzWGKg83eje3yAp_yfAMYa5sYl4CDQ&s",
              ],
            ),
          ),

          buildNykaaTile(
            title: "Brands",
            images: [
              'data:image/png;base64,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',
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTbzTvqh4yi3BF1Na4KPNu3fSKtbQASMV8K2g&s',
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS38Z-3PorLSaQ70UYmwsuXHnZczkChsv5Lm7gx724SNtQwrw8ChASYAXaHwsO9FMshujE&usqp=CAU',
            ],
          ),
          buildNykaaTile(
            title: "Luxe",
            images: [
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQ71u5_EtVb5AuX4F71UOmRPqtkFN3YLDNwUQ&s',
              'https://www.shutterstock.com/image-vector/mac-letter-original-monogram-logo-260nw-1872548611.jpg',
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRmWGVZn6omMPvNqwrsxm9uEAkrpJD96P3zBg&s',
            ],
          ),
          buildNykaaTile(
            title: "Bestsellers",
            images: [
              'https://images-static.nykaa.com/media/catalog/product/0/2/02caeb3NYKAB00000073_13.jpg?tr=w-500',
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSkvbfSTmP8oOZIBGgWpmdDODL2Vv7guwyDHw&s',
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS3ef41L3seRaiqKPv8qsSKnrSzcWRucg36LA&s',
            ],
          ),
          buildNykaaTile(
            title: "New Launches",
            images: [
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcR_yKagb_mlA64durZ-DyrirfeMCxnGwiO30g&s',
              'https://images.financialexpressdigital.com/2021/08/NykaaTwitter.jpg?quality=100&w=440',
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQbfSzZYtVo0zHJkdkNJL9w_-F1VcShKwrtZw&s',
            ],
          ),
          buildNykaaTile(
            title: "The Gift Store",
            images: [
              'https://images-static.nykaa.com/media/catalog/product/b/d/bd2658e8904245706517_1.jpg',
              'https://adn-static2.nykaa.com/media/wysiwyg/2019/gsmp3m.jpg?tr=w-400,pr-true',
              'https://images-static.nykaa.com/media/catalog/product/0/2/02caeb3NYKAB00000073_13.jpg?tr=w-500',
            ],
          ),
          buildNykaaTile(
            title: "Collection ",

            images: [
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRzM3Z6KiautJU4UvsZMlXshI4zY8yt6imnNg&s',
              'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcStBEEVxhNcbg_jUORgEDVj01DByoyp_GmjEw&s',
              'https://mir-s3-cdn-cf.behance.net/projects/404/9661ec224068373.Y3JvcCwxOTk5LDE1NjQsMCwyMTc.png',
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(11),
            child: Text(
              'Need Help in Buying?',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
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
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQVs9AYpAg8rUHWComksCgt0qkrDKyHgpc26Ma3_O0M5KZpMupvD41X1zmz1zAqwYwsEvs&usqp=CAU',
                        'BEAUTY PORTFOLIO',
                        'Personalise your',
                        'Experiance',
                      ),
                      _buildCategory(
                        'https://static.vecteezy.com/system/resources/thumbnails/067/519/246/small/portrait-of-happy-black-lady-holding-lipstick-tubes-over-pink-studio-background-charming-african-american-woman-choosing-makeup-applying-cosmetic-product-beauty-and-visage-concept-photo.jpg',
                        'STREAM',
                        'Watch,Learn,Shop',
                        ' ',
                      ),
                      _buildCategory(
                        'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRJ7BjlboQjo7VuhQvUqqkH5ku6WJ3gdfiMNUaJkaajRYDCCrasQdBre4J5Y79fm82hD34&usqp=CAU',
                        'INSIDE BUZZ',
                        'Get the beauty ',
                        'Lowdown',
                      ),
                      _buildCategory(
                        'https://www.shutterstock.com/image-photo/beauty-industry-injections-woman-natural-260nw-2605289557.jpg',
                        'BEAUTY BOOK',
                        'Discover Trends,',
                        'Tricks,&Tips',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(11),
            child: Text(
              'More from Nykaa',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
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
                      buildname(
                        'assets/nykaa image round.jpg',

                        'GIFT CARDS',
                        'For Every Occassion',
                      ),
                      buildname(
                        'assets/nykaa image round.jpg',
                        'GIFT CARDS',
                        'For Every Occassion',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildNykaaTile({required String title, required List<String> images}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.pink.shade100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600),
          ),

          Row(
            children: images.map((url) {
              return Padding(
                padding: const EdgeInsets.only(left: 4),
                child: ClipOval(
                  child: Image.network(
                    url,
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildCategory(
    String imageUrl,
    String title,
    String subtitle,
    String extraText,
  ) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(99),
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
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: Color.fromARGB(255, 14, 13, 13),
            ),
          ),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: Color.fromARGB(255, 50, 50, 50),
            ),
          ),
          Text(
            extraText,
            style: const TextStyle(fontSize: 12, color: Colors.blueGrey),
          ),
        ],
      ),
    );
  }
}

Widget buildTag({required String title, required List<String> images}) {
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
          title,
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

Widget buildname(String imageUrl, String title, String subtitle) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 8),
    child: Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(99),
          child: Image.asset(
            imageUrl,
            width: 100,
            height: 100,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 6),
        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 14, 13, 13),
          ),
        ),
        Text(
          subtitle,
          style: const TextStyle(
            fontSize: 13,
            color: Color.fromARGB(255, 50, 50, 50),
          ),
        ),
      ],
    ),
  );
}
