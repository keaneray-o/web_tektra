import 'package:flutter/material.dart';

/* ---------- PALET WARNA TEKTRA ---------- */
class TColor {
  static const red = Color(0xFFE53935);
  static const black = Color(0xFF1A1A1A);
  static const white = Colors.white;
  static const grey = Color(0xFFF2F2F2);
}

/* -------------------------------------------
  PAGE: JASA SERVICE TEKTRA
-------------------------------------------- */
class JasaServicePage extends StatefulWidget {
  const JasaServicePage({super.key});

  @override
  State<JasaServicePage> createState() => _JasaServicePageState();
}

class _JasaServicePageState extends State<JasaServicePage> {
  bool tombolMerah = true; // toggle merah <-> putih

  // Dummy list data (maksimal 5)
  final List<Map<String, String>> pesanan = [
    {
      "nama": "Ardi Pratama",
      "barang": "TV LED 32 inch",
      "harga": "Rp150.000",
      "estimasi": "2-4 hari"
    },
    {
      "nama": "Siska Rahma",
      "barang": "Speaker Aktif",
      "harga": "Rp80.000",
      "estimasi": "1-2 hari"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: TColor.white,
      appBar: AppBar(
        backgroundColor: TColor.white,
        elevation: 1,
        centerTitle: true,
        title: Text(
          "Layanan Jasa Service",
          style: TextStyle(
            color: TColor.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      /* ---------------------- BODY ---------------------- */
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 25),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            /* ---------- TOMBOL INTERAKTIF ---------- */
            GestureDetector(
              onTap: () {
                setState(() {
                  tombolMerah = !tombolMerah;
                });
              },
              child: AnimatedContainer(
                duration: Duration(milliseconds: 200),
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 40),
                decoration: BoxDecoration(
                  color: tombolMerah ? TColor.red : TColor.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: TColor.red, width: 2),
                ),
                child: Text(
                  "Memesan Jasa",
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.w700,
                    color: tombolMerah ? TColor.white : TColor.red,
                  ),
                ),
              ),
            ),

            SizedBox(height: 35),

            /* ---------- TEXT JUDUL LIST ---------- */
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Daftar Pemesanan (maks. 5):",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: TColor.black,
                ),
              ),
            ),
            SizedBox(height: 15),

            /* ---------- TABEL LIST PESANAN ---------- */
            Expanded(
              child: Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: TColor.grey,
                  borderRadius: BorderRadius.circular(10),
                ),
                child: SingleChildScrollView(
                  child: Table(
                    border: TableBorder.all(color: Colors.black26),
                    columnWidths: const {
                      0: FlexColumnWidth(2),
                      1: FlexColumnWidth(2),
                      2: FlexColumnWidth(2),
                      3: FlexColumnWidth(1.5),
                    },
                    children: [
                      /* HEADER */
                      TableRow(
                        decoration: BoxDecoration(color: Colors.black12),
                        children: [
                          _headerCell("Nama Pelanggan"),
                          _headerCell("Nama Barang"),
                          _headerCell("Estimasi Harga"),
                          _headerCell("Estimasi"),
                        ],
                      ),

                      /* ISI */
                      for (var p in pesanan)
                        TableRow(
                          decoration: BoxDecoration(color: TColor.white),
                          children: [
                            _dataCell(p["nama"]!),
                            _dataCell(p["barang"]!),
                            _dataCell(p["harga"]!),
                            _dataCell(p["estimasi"]!),
                          ],
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /* ------------ CELL STYLING ------------ */

  Widget _headerCell(String t) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Text(
        t,
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: TColor.black,
          fontSize: 14,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _dataCell(String t) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Text(
        t,
        style: TextStyle(
          color: TColor.black,
          fontSize: 14,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }
}