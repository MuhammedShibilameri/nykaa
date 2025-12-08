import 'package:flutter/material.dart';
import 'package:nyka/favorite.dart';
import 'package:nyka/cart/Cart.dart';

class Account extends StatefulWidget {
  const Account({super.key});

  @override
  State<Account> createState() => _AccountState();
}

class _AccountState extends State<Account> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 250, 250, 250),
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.notifications_outlined, weight: 22),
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
      body: Padding(
        padding: const EdgeInsets.all(11),
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Column(
            children: [
              Row(
                children: [
                  SizedBox(height: 20),
        
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Hey",
        
                        style: TextStyle(
                          fontSize: 28,
                          color: Color.fromARGB(255, 122, 121, 121),
                        ),
                      ),
                      Text(
                        "Nykaa User",
        
                        style: TextStyle(
                          fontSize: 28,
                          color: Color.fromARGB(255, 122, 121, 121),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 10),
        
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(11),
                          child: CircleAvatar(
                            backgroundColor: const Color.fromARGB(
                              255,
                              130,
                              129,
                              129,
                            ),
                            radius: 40,
                            child: Text(
                              'N',
                              style: TextStyle(
                                fontSize: 35,
                                fontWeight: FontWeight.bold,
                                color: const Color.fromARGB(255, 63, 62, 62),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              Column(
                children: [
                  Padding(
                    padding: const EdgeInsets.all(11),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white,
                      ),
                      child: Column(
                        children: [
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 20,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border(
                                bottom: BorderSide(color: Colors.grey.shade300),
                              ),
                            ),
                            child: Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        SizedBox(width: 12),
                                        Text(
                                          "Become a prive Member",
                                          style: TextStyle(
                                            fontSize: 16,
                                            fontWeight: FontWeight.w300,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      "    before 04-12-2026 to unlock",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w300,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 15,
                              vertical: 15,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border(
                                bottom: BorderSide(color: Colors.grey.shade300),
                              ),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
        
                              children: [
                                Row(
                                  children: [
                                    SizedBox(width: 12),
        
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Row(
                                          children: [
                                            Text(
                                              "Shop for 2000",
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.green,
                                              ),
                                            ),
                                            SizedBox(width: 3),
                                            Text(
                                              "before 04-12-2026 to unlock",
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w300,
                                              ),
                                            ),
                                          ],
                                        ),
        
                                        SizedBox(height: 3),
        
                                        Row(
                                          children: [
                                            Text(
                                              "exclusive Prive benefits",
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w300,
                                              ),
                                            ),
                                            SizedBox(width: 3),
                                            Text(
                                              "Learn More!",
                                              style: TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w600,
                                                color: Colors.pinkAccent,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
        
                                Row(
                                  children: [
                                    Icon(
                                      Icons.arrow_forward_ios_rounded,
                                      size: 17,
                                      color: Colors.pinkAccent,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
        
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'orders',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: IconButton(
                              icon: Icon(Icons.shopping_bag_outlined),
                              onPressed: () {
                                Navigator.of(context).push(
                                  MaterialPageRoute(
                                    builder: (context) => ShopingCart(),
                                  ),
                                );
                              },
                            ),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Coupons ',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Icon(Icons.card_giftcard),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Wallet',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Icon(Icons.wallet),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Nykaa Prive ',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Icon(Icons.folder_special),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Beauty Portfolio',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Icon(Icons.book_outlined),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Join Nykaa Affiliate Program ',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Icon(Icons.image_search_rounded),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Wishlist ',
        
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(1),
                              child: IconButton(
                                icon: Icon(Icons.favorite_border_outlined),
                                onPressed: () {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => NykaaFavorite(),
                                    ),
                                  );
                                },
                              ),
                            ),
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Help center',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Icon(Icons.emergency),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Addresses',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Icon(Icons.import_contacts),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Payment method',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Icon(Icons.payment),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(9),
                        child: TextField(
                          decoration: InputDecoration(
                            hintText: 'Profile Settings',
                            contentPadding: EdgeInsets.symmetric(vertical: 15),
        
                            suffixIcon: Icon(Icons.person_outline),
        
                            border: UnderlineInputBorder(
                              borderRadius: BorderRadius.circular(2),
                            ),
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          Align(
                            alignment: Alignment.centerLeft,
        
                            child: Text(
                              " EXPLORE OTHER NYKAA APPS ",
        
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
        
                          Padding(
                            padding: const EdgeInsets.all(9),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Nykaa Fashion ',
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 15,
                                ),
        
                                suffixIcon: Image.network(
                                  'data:image/jpeg;base64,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',
                                  width: 32,
                                  height: 32,
                                ),
        
                                border: UnderlineInputBorder(
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(9),
                            child: TextField(
                              decoration: InputDecoration(
                                hintText: 'Nykaa Fashion ',
                                contentPadding: EdgeInsets.symmetric(
                                  vertical: 15,
                                ),
        
                                suffixIcon: Image.network(
                                  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQIWJet0qEf25m3_0fK5IZnykpBbCM7uclPWA&s',
                                  width: 32,
                                  height: 32,
                                ),
        
                                border: UnderlineInputBorder(
                                  borderRadius: BorderRadius.circular(2),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
