import 'package:flutter/material.dart';
import 'package:nyka/cart/Cart.dart';

class NykaaFavorite extends StatelessWidget {
  NykaaFavorite({super.key});

  // final List<Map<String, String>> items = [
  //   {
  //     "image":
  //         "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvr6eRjZoxiEw5otP1mt6R--dkt3H-f0-PuA&s",
  //     "title": "super Stay Flex powder",

  //     "subtitle": "Pro Hd Intence Matte",
  //     "offer": "34 Shades   ",
  //   },
  //   {
  //     "image":
  //         "https://www.zeromakeup.com/cdn/shop/files/LipstickSmokeyPink2.jpg?v=1758004099&width=480",
  //     "title": "Swiss Beauty HD Matte ",
  //     "subtitle": "Lipstick , High ",
  //     "offer": "30 Shades ",
  //   },
  //   {
  //     "image": "https://m.media-amazon.com/images/I/71hUeZd546L.jpg",
  //     "title": "Nykaa Matte to Last No",
  //     "subtitle": "Transfer Long Lasting ",
  //     "offer": "25 Shades",
  //   },
  //   {
  //     "image":
  //         "data:image/jpeg;base64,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",
  //     "title": "M.A.C MACximal Matte",
  //     "subtitle": "Lipstick ",
  //     "offer": "28 Shades",
  //   },
  //   {
  //     "image":
  //         "https://images-static.nykaa.com/media/catalog/product/d/0/d0f4907KAYBE00000771_1.jpg?tr=w-500",
  //     "title": "Kay Beauty Hydra ",
  //     "subtitle": "Cream Lipstick",
  //     "offer": "20 Shades",
  //   },
  //   {
  //     "image":
  //         "https://images-static.nykaa.com/media/catalog/product/a/3/a398c606902395739647-newadd_1.jpg",
  //     "title": "Maybelline New York ",
  //     "subtitle": "Color Sensational  ",
  //     "offer": "14 Shades  ",
  //   },
  //   {
  //     "image":
  //         "https://images-static.nykaa.com/media/catalog/product/c/4/c44a84b8901030776564_1.jpg?tr=cm-pad_resize,w-200,h-200",
  //     "title": "Lakme Forever Matte ",
  //     "subtitle": "Lipstick,Made With ",
  //     "offer": "45 Shades",
  //   },
  // ];
  final List<Map<String, String>> items = [
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQvr6eRjZoxiEw5otP1mt6R--dkt3H-f0-PuA&s",

      "title": "super Stay Flex powder",

      "subtitle": "Pro Hd Intence Matte",
      "offer": "34 shades ",

      " oldPrice": "₹899",
      "price": "₹719",
      "discount": "| 20% Off",
    },
    {
      "image":
          "https://www.zeromakeup.com/cdn/shop/files/LipstickSmokeyPink2.jpg?v=1758004099&width=480",
      "title": "Swiss Beauty HD Matte ",
      "subtitle": "Lipstick , High",
      "offer": "24 shades ",
      " oldPrice": "₹1300",
      "price": "₹1040",
      "discount": "20% Off",
    },
    {
      "image": "https://m.media-amazon.com/images/I/71hUeZd546L.jpg",
      "title": "Nykaa Matte to Last No",
      "subtitle": "Transfer Long Lasting",
      "offer": "10 shades ",
      " oldPrice": "₹399",
      "price": "₹367",
      "discount": "8% Off",
    },
    {
      "image":
          "data:image/jpeg;base64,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",

      "title": "M.A.C MACximal Matte",
      "subtitle": "Prep Me Up Face Primer ",
      "offer": "2 Sizes",
      " oldPrice": "₹619",
      "price": "₹402",
      "discount": "35% Off",
    },
    {
      "image":
          "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQgPHT3PvwSm3zkKFlKCEHhS2DxHBLNPC8a2hdy_gJTdBTfnx6RjJ28FvYgozu_cYii92E&usqp=CAU",
      "title": "Insight Cosmetics ",
      "subtitle": "3 In 1 Long Lasting Primer",
      "offer": "2 Sizes ",
      " oldPrice": "₹325",
      "price": "₹293",
      "discount": "10% Off",
    },
    {
      "image":
          "data:image/jpeg;base64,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",
      "title": "Kay Beauty ",
      "subtitle": " luminessence strobe cream ",
      "offer": "2 Shades   ",
      " oldPrice": "₹1199",
      "price": "₹959",
      "discount": "20% Off",
    },
    {
      "image":
          'data:image/jpeg;base64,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',
      "title": "M.A.C",
      "subtitle": "Prep+Prime Natural Radiance ",
      "offer": "2 Shades ",
      " oldPrice": "₹4300",
      "price": "₹3655",
      "discount": "15% Off",
    },
    {
      "image":
          'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRb_1cor33dcejKfgNqG5qTDyG8_hvqE15a-A&s',
      "title": "Renee Cosmetics ",
      "subtitle": "Bollywood Filter Face Primer ",
      "offer": "2 Shades ",
      " oldPrice": "₹350",
      "price": "₹315",
      "discount": "10% Off",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),

        title: Text(
          'Wishlist',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Icon(Icons.search),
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

      // body: Padding(
      //   padding: const EdgeInsets.all(12.0),
      //   child: GridView.builder(
      //     itemCount: items.length,
      //     gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
      //       crossAxisCount: 2,
      //       crossAxisSpacing: 12,
      //       mainAxisSpacing: 12,
      //       childAspectRatio: 0.7,
      //     ),
      //     itemBuilder: (context, index) {
      //       return Container(
      //         decoration: BoxDecoration(
      //           color: const Color.fromARGB(255, 239, 237, 240),
      //           borderRadius: BorderRadius.circular(16),
      //         ),
      //         child: Column(
      //           children: [

      //             ClipRRect(
      //               borderRadius: const BorderRadius.vertical(
      //                 top: Radius.circular(16),
      //               ),
      //               child: Image.network(
      //                 items[index]["image"]!,
      //                 height: 195,
      //                 width: double.infinity,
      //                 fit: BoxFit.cover,
      //               ),
      //             ),

      //             const SizedBox(height: 10),

      //             Text(
      //               items[index]["title"]!,
      //               style: const TextStyle(
      //                 fontSize: 16,
      //                 fontWeight: FontWeight.w500,
      //                 color: Colors.black,
      //               ),
      //             ),

      //             const SizedBox(height: 0),

      //             Text(
      //               items[index]["subtitle"]!,
      //               style: const TextStyle(
      //                 fontSize: 16,
      //                 color: Colors.black,
      //                 fontWeight: FontWeight.w500,
      //               ),
      //             ),
      //             SizedBox(height: 10),

      //             Text(
      //               items[index]["offer"]!,
      //               style: const TextStyle(fontSize: 14, color: Colors.black),
      //             ),
      //           ],
      //         ),
      //       );
      //     },
      //   ),
      // ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(12.0),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12,
                  mainAxisSpacing: 12,
                  childAspectRatio: 0.7,
                ),
                itemBuilder: (context, index) {
                  return Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: const BorderRadius.vertical(
                            top: Radius.circular(16),
                          ),
                          child: Image.network(
                            items[index]["image"]!,
                            height: 172,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          items[index]["title"]!,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: Colors.black,
                          ),
                        ),

                        const SizedBox(height: 0),

                        Text(
                          items[index]["subtitle"]!,
                          style: const TextStyle(
                            fontSize: 13,
                            color: Colors.black,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        SizedBox(height: 1),

                        Text(
                          items[index]["offer"]!,
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.black,
                          ),
                        ),
                        SizedBox(height: 1),
                        Row(
                          children: [
                            Text(
                              items[index][" oldPrice"]!,
                              style: TextStyle(
                                fontSize: 10,
                                fontWeight: FontWeight.w100,
                                decoration: (TextDecoration.lineThrough),
                              ),
                            ),
                            SizedBox(width: 4),
                            Text(
                              items[index]["price"]!,
                              style: TextStyle(fontWeight: FontWeight.w500),
                            ),
                            SizedBox(width: 5),
                            Text(
                              items[index]["discount"]!,
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(Icons.star, size: 12),
                            Icon(Icons.star, size: 12),
                            Icon(Icons.star, size: 12),
                            Icon(Icons.star, size: 12),
                            Icon(Icons.star_half, size: 12),
                          ],
                        ),
                        SizedBox(height: 8, width: 14),
                        Padding(
                          padding: const EdgeInsets.all(3),
                          child: Row(
                            children: [
                              Container(
                                padding: EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                    color: const Color.fromARGB(
                                      255,
                                      232,
                                      232,
                                      232,
                                    ),
                                    width: 2,
                                  ),
                                ),
                                child: Icon(
                                  Icons.favorite_border,
                                  color: Colors.pink,
                                  size: 12,
                                ),
                              ),
                              SizedBox(width: 9),
                              Row(
                                children: [
                                  Container(
                                    padding: EdgeInsets.all(4),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(13),

                                      color: Colors.pink,
                                    ),

                                    height: 30,
                                    width: 106,
                                    child: Center(
                                      child: Row(
                                        children: [
                                          Text(
                                            '     Add to Bag',
                                            style: TextStyle(
                                              fontSize: 11,
                                              color: Colors.white,
                                            ),
                                          ),
                                          SizedBox(width: 1),
                                          Icon(
                                            Icons.shopping_bag_outlined,
                                            color: Colors.white,
                                            size: 15,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
