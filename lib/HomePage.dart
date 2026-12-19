import 'package:flutter/material.dart';
import 'package:praktikum5/detailPage.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  String formatRupiah(int harga) {
    return 'Rp ${harga.toString().replaceAllMapped(RegExp(r'\B(?=(\d{3})+(?!\d))'), (match) => '.')}';
  }

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> foods = [
      {
        'nama': 'Nasi Goreng Spesial',
        'harga': 25000,
        'kategori': 'Makanan Utama',
        'deskripsi': 'Nasi goreng spesial dengan bumbu pilihan, telur, ayam suwir, sosis, dan sayuran segar. Disajikan hangat dengan kerupuk.',
        'gambar': 'https://images.unsplash.com/photo-1603133872878-684f208fb84b?w=800',
      },
      {
        'nama': 'Chicken Steak',
        'harga': 35000,
        'kategori': 'Western Food',
        'deskripsi': 'Daging ayam panggang yang lembut dengan saus spesial, kentang goreng, dan sayuran segar.',
        'gambar':
            'https://images.unsplash.com/photo-1544025162-d76694265947?w=800',
      },
      {
        'nama': 'Beef Burger',
        'harga': 30000,
        'kategori': 'Fast Food',
        'deskripsi': 'Burger dengan patty daging sapi juicy, keju, selada, tomat, dan saus spesial dalam roti lembut.',
        'gambar': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?w=800',
      },
      {
        'nama': 'Pizza Pepperoni',
        'harga': 55000,
        'kategori': 'Italian Food',
        'deskripsi': 'Pizza dengan topping pepperoni, keju mozzarella melimpah, saus tomat, dan adonan yang dipanggang sempurna.',
        'gambar': 'https://images.unsplash.com/photo-1628840042765-356cda07504e?w=800',
      },
      {
        'nama': 'Mie Ayam Bakso',
        'harga': 20000,
        'kategori': 'Makanan Utama',
        'deskripsi': 'Mie kenyal dengan potongan ayam berbumbu, bakso sapi, sawi, dan kuah kaldu gurih.',
        'gambar': 'https://images.unsplash.com/photo-1569718212165-3a8278d5f624?w=800',
      },
      {
        'nama': 'Pancake Strawberry',
        'harga': 28000,
        'kategori': 'Dessert',
        'deskripsi': 'Pancake lembut dengan topping strawberry segar, whipped cream, dan sirup manis.',
        'gambar': 'https://images.unsplash.com/photo-1528207776546-365bb710ee93?w=800',
      },
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F8F8),

      appBar: AppBar(
        backgroundColor: const Color(0xFF7B341E),
        foregroundColor: Colors.white,
        elevation: 0,
        title: const Text(
          'Foodie Menu',
          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
        ),
        leading: const Icon(Icons.restaurant_menu),
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16),
            child: Icon(Icons.fastfood),
          ),
        ],
      ),

      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            // HEADER
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFF7B341E), Color(0xFFC05621)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Selamat Datang!',
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Temukan Makanan Favoritmu 🍔',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Pilihan makanan lezat untuk menemani harimu.',
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // JUDUL MENU
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Menu Pilihan',
                  style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3E2723),
                  ),
                ),
                Text(
                  '${foods.length} Menu',
                  style: const TextStyle(
                    color: Color(0xFFC05621),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            // LIST MAKANAN
            ...foods.map((food) {
              return Card(
                margin: const EdgeInsets.only(bottom: 16),
                color: Colors.white,
                elevation: 3,
                shadowColor: Colors.black12,
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),

                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => DetailPage(
                          nama: food['nama'],
                          harga: food['harga'],
                          deskripsi: food['deskripsi'],
                          gambar: food['gambar'],
                          kategori: food['kategori'],
                        ),
                      ),
                    );
                  },

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // GAMBAR
                      Stack(
                        children: [
                          Image.network(
                            food['gambar'],
                            height: 190,
                            width: double.infinity,
                            fit: BoxFit.cover,
                            errorBuilder: (context, error, stackTrace) {
                              return Container(
                                height: 190,
                                width: double.infinity,
                                color: Colors.brown.shade50,
                                child: const Icon(
                                  Icons.broken_image,
                                  size: 50,
                                  color: Colors.brown,
                                ),
                              );
                            },
                          ),

                          Positioned(
                            top: 12,
                            left: 12,
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 7,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF7B341E),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                food['kategori'],
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 11,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      // INFORMASI MAKANAN
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              food['nama'],
                              style: const TextStyle(
                                fontSize: 19,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF3E2723),
                              ),
                            ),

                            const SizedBox(height: 7),

                            Text(
                              food['deskripsi'],
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.black54,
                                height: 1.5,
                              ),
                            ),

                            const SizedBox(height: 15),

                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  formatRupiah(food['harga']),
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFC05621),
                                  ),
                                ),

                                Container(
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF7B341E),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: const Icon(
                                    Icons.arrow_forward,
                                    color: Colors.white,
                                    size: 18,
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
            }),
          ],
        ),
      ),
    );
  }
}
