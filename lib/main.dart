import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ขั้นที่ 1: สร้างแอปด้วย MaterialApp + Scaffold และกำหนด AppBar
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          title: const Text('ร้านค้าออนไลน์'),
          backgroundColor: const Color.fromARGB(255, 218, 142, 253),
          foregroundColor: const Color.fromARGB(255, 12, 1, 27),
        ),
        body: const ProductCardScreen(),
      ),
    );
  }
}

class ProductCardScreen extends StatelessWidget {
  const ProductCardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      // ใช้ Padding ครอบเพื่อให้เกิดการจัดวางที่เหมาะสม
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // ขั้นที่ 2: สร้าง Container กว้างเต็มจอ มี margin, padding, มุมโค้ง และเงา
          Container(
            width: double.infinity, // กว้างเต็มจอ
            padding: const EdgeInsets.all(16.0), // padding 16
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.0), // มุมโค้ง 16
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1), // เงาเบาๆ
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            // ขั้นที่ 4: จัดวางองค์ประกอบทั้งหมดด้วย Column และ Row
            child: Column(
              children: [
                // ขั้นที่ 3: รูปสินค้า (ใช้ Icon ขนาด 80 แทน)
                const Icon(Icons.shopping_bag, size: 80, color: Colors.blue),
                const SizedBox(height: 12), // เว้นระยะด้วย SizedBox
                // ขั้นที่ 3: ชื่อสินค้า "หูฟังไร้สาย" ตัวหนาขนาด 20
                const Text(
                  'หูฟังไร้สาย',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),

                // ขั้นที่ 3: ราคา "฿1,290" สีเขียว
                const Text(
                  '฿1,290',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.green,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 12),

                // ขั้นที่ 3: แถวดาวรีวิว 5 ดวงด้วย Icon(Icons.star)
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    5,
                    (index) => const Icon(Icons.star, color: Colors.amber),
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
