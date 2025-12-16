import 'package:flutter/material.dart';
import 'package:web_tektra/models/Halaman_jasa_service.dart';
import 'package:web_tektra/Pages/sistem_scroll.dart';

/* ----------- PALET WARNA TEKTRA ----------- */
class TColor {
  static const red = Color(0xFFE53935);
  static const black = Color(0xFF1A1A1A);
  static const white = Colors.white;
  static const grey = Color(0xFFF2F2F2);
}

/* ----------- DASHBOARD PAGE ----------- */
class TektraDashboard extends StatelessWidget {
  const TektraDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColor.white,
      body: SingleChildScrollView(
        child: Column(
          children: const [
            TektraHeader(),
            SizedBox(height: 20),
            CategorySection(),
            SizedBox(height: 30),
            RandomItemsSection(),
            SizedBox(height: 50),
            TektraFooter(),
          ],
        ),
      ),
    );
  }
}

/* ---------------------------------------------
  HEADER RESPONSIVE TEKTRA
---------------------------------------------- */
class TektraHeader extends StatelessWidget {
  const TektraHeader({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    bool isMobile = width < 750;

    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: isMobile ? 15 : 40,
        vertical: isMobile ? 15 : 0,
      ),
      decoration: BoxDecoration(
        color: TColor.white,
        boxShadow: [
          BoxShadow(blurRadius: 4, color: Colors.black12, offset: Offset(0, 2)),
        ],
      ),

      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Image.asset("assets/Group_3.png", height: 45),
                    const SizedBox(width: 10),
                    Text(
                      "TEKTRA",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                        color: TColor.black,
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 15),
                Wrap(
                  alignment: WrapAlignment.start,
                  spacing: 20,
                  runSpacing: 10,
                  children: [
                    NavText("Komponen Elektronik"),
                    NavText(
                      "Jasa Service",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => JasaServicePage(),
                          ),
                        );
                      },
                    ),
                    NavText("Custom PCB"),
                    NavText("Elektronik Daur Ulang"),
                  ],
                ),

                const SizedBox(height: 10),

                SizedBox(
                  height: 38,
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: TColor.grey,
                      hintText: "Cari komponen...",
                      prefixIcon: Icon(Icons.search, size: 18),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Image.asset("assets/Group_3.png", height: 55),
                    const SizedBox(width: 15),
                    Text(
                      "TEKTRA",
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.w700,
                        color: TColor.black,
                      ),
                    ),
                  ],
                ),

                Wrap(
                  spacing: 20,
                  runSpacing: 8,
                  children: [
                    NavText("Komponen Elektronik"),
                    NavText(
                      "Jasa Service",
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => JasaServicePage(),
                          ),
                        );
                      },
                    ),
                    NavText("Custom PCB"),
                    NavText("Elektronik Daur Ulang"),
                  ],
                ),

                SizedBox(
                  width: 280,
                  height: 40,
                  child: TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: TColor.grey,
                      hintText: "Cari komponen...",
                      prefixIcon: Icon(Icons.search, size: 20),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(10)),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

/* NAV TEXT */
class NavText extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;

  const NavText(this.text, {this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Text(
          text,
          style: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
            color: TColor.black,
          ),
        ),
      ),
    );
  }
}

/* ---------------------------------------------
  2) KATEGORI — responsif
---------------------------------------------- */
class CategorySection extends StatelessWidget {
  const CategorySection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: LayoutBuilder(
        builder: (context, c) {
          double w = c.maxWidth;
          int count = w < 600
              ? 1
              : w < 900
              ? 2
              : 4;

          return Wrap(
            alignment: WrapAlignment.spaceBetween,
            spacing: 20,
            runSpacing: 20,
            children: const [
              CategoryCard("Komponen Elektronik", Icons.electrical_services),
              CategoryCard("Jasa Service", Icons.build),
              CategoryCard("Custom PCB", Icons.memory),
              CategoryCard("Elektronik Daur Ulang", Icons.recycling),
            ],
          );
        },
      ),
    );
  }
}


class CategoryCard extends StatelessWidget {
  final String title;
  final IconData icon;

  const CategoryCard(this.title, this.icon, {super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 260,
      height: 120,
      decoration: BoxDecoration(
        color: TColor.grey,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 3, offset: Offset(0, 2)),
        ],
      ),
      child: InkWell(
        onTap: () {},
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 40, color: TColor.red),
            const SizedBox(height: 10),
            Text(
              title,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: TColor.black,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/* ---------------------------------------------
  3) BARANG ACAK — grid responsif
---------------------------------------------- */

class RandomItemsSection extends StatelessWidget {
  const RandomItemsSection({super.key});

  final List<Map<String, String>> items = const [
    {
      "name": "Hot Air Gun 858D",
      "price": "Rp180.000",
      "image": "assets/image_1.png",
    },
    {"name": "Flux Paste", "price": "Rp15.000", "image": "assets/image_2.png"},
    {"name": "IC NE555", "price": "Rp3.000", "image": "assets/image_3.png"},
    {
      "name": "ESP32 DevKit",
      "price": "Rp60.000",
      "image": "assets/image_4.png",
    },
    {
      "name": "Motor DC Mini",
      "price": "Rp10.000",
      "image": "assets/image_5.png",
    },
    {
      "name": "Solder Tip 900M",
      "price": "Rp7.000",
      "image": "assets/image_6.png",
    },
    {
      "name": "Mini Vise Clamp",
      "price": "Rp40.000",
      "image": "assets/image_7.png",
    },
    {"name": "Kabel Jumper", "price": "Rp6.000", "image": "assets/image_8.png"},
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Barang Acak",
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w700,
              color: TColor.black,
            ),
          ),

          Container(
            child: Column(
              children: const [
                SizedBox(
                  height: 550,
                  width: double.infinity,
                  child: BannerSlider(),
                ),
                SizedBox(height: 50),
              ],
            ),
          ),

          const SizedBox(height: 20),

          LayoutBuilder(
            builder: (context, c) {
              double w = c.maxWidth;
              int col = w < 600
                  ? 2
                  : w < 1000
                  ? 3
                  : 4;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: items.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: col,
                  crossAxisSpacing: 20,
                  mainAxisSpacing: 20,
                  childAspectRatio: 1,
                ),
                itemBuilder: (context, i) {
                  final item = items[i];

                  return Container(
                    decoration: BoxDecoration(
                      color: TColor.white,
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 30,
                          offset: Offset(0, 1),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(15),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Image.asset(
                            item["image"]!,
                            width: 55,
                            height: 55,
                            fit: BoxFit.contain,
                          ),
                          Text(item["image"]!),
                          const SizedBox(height: 15),
                          Text(
                            item["name"]!,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            item["price"]!,
                            style: const TextStyle(
                              fontSize: 14,
                              color: TColor.red,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

/* ---------------------------------------------
  4) FOOTER
---------------------------------------------- */
class TektraFooter extends StatelessWidget {
  const TektraFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(30),
      width: double.infinity,
      color: TColor.black,
      child: const Text(
        "© 2025 Tektra — Service • Components • CNC",
        textAlign: TextAlign.center,
        style: TextStyle(color: TColor.white, fontSize: 14),
      ),
    );
  }
}
