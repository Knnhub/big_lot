
import 'package:flutter/material.dart';

class ShowTripPage extends StatefulWidget {
  const ShowTripPage({super.key});

  @override
  State<ShowTripPage> createState() => _ShowTripPageState();
}


class _ShowTripPageState extends State<ShowTripPage> {
  @override  
  final List<String> tripDestinations = [
    'ทริปภูเก็ต',
    'ทริปเชียงใหม่',
    'ทริปญี่ปุ่น',
    'ทริปเกาหลี',
    'ทริปยุโรปตะวันออก',
    'ทริปนิวซีแลนด์',
    'ทริปเขาใหญ่',
    'ทริปพัทยา',
    'ทริปสิงคโปร์',
  ];
  
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('รายการทริป'),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('ปลายทาง'),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                FilledButton(onPressed: () {}, child: Text('ทั้งหมด')),
                FilledButton(onPressed: () {}, child: Text('เอเชีย')),
                FilledButton(onPressed: () {}, child: Text('ยุโรป')),
                FilledButton(onPressed: () {}, child: Text('อเมริกา')),
                FilledButton(onPressed: () {}, child: Text('แอฟริกา')),
                FilledButton(onPressed: () {}, child: Text('อาเซียน')),
              ],
            ),
          ),


           const SizedBox(height: 16), // ช่องว่างระหว่างปุ่มกับรายการการ์ด

          // --- ส่วนของการ์ด ---
          Expanded( // Expanded จะทำให้ ListView.builder ใช้พื้นที่ที่เหลือทั้งหมดใน Column
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0), // Padding รอบรายการการ์ด
              itemCount: tripDestinations.length, // จำนวนการ์ดที่จะสร้าง
              itemBuilder: (context, index) {
                // สร้าง Card สำหรับแต่ละรายการใน tripDestinations
                return Card(
                  margin: const EdgeInsets.only(bottom: 12.0), // ช่องว่างด้านล่างของการ์ดแต่ละใบ
                  elevation: 4, // เพิ่มเงาให้การ์ด
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tripDestinations[index], // แสดงชื่อปลายทางของการ์ด
                          style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text('รายละเอียดทริปสั้นๆ สำหรับ ${tripDestinations[index]}...'),
                        // คุณสามารถเพิ่มรูปภาพ, ราคา, ปุ่ม หรือข้อมูลอื่นๆ ได้ที่นี่
                        // ตัวอย่าง: Image.network('https://via.placeholder.com/150'),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        //   children: [
                        //     Text('ราคา: XXXX บาท'),
                        //     ElevatedButton(onPressed: () {}, child: Text('ดูรายละเอียด')),
                        //   ],
                        // )
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        

        ],
      ),
    );
  }
}