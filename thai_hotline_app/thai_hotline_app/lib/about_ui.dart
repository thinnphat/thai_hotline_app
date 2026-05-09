import 'package:flutter/material.dart';

class AboutUI extends StatefulWidget {
  const AboutUI({super.key});
  @override
  State<AboutUI> createState() => _AboutUIState();
}

class _AboutUIState extends State<AboutUI> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFFFCC00),
        title: const Text(
          'สายด่วน THAILAND',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // ส่วนหัว
            Container(
              width: double.infinity,
              color: const Color(0xFFFFCC00).withOpacity(0.15),
              padding: const EdgeInsets.symmetric(vertical: 32),
              child: Column(
                children: [
                  // รูปโปรไฟล์
                  Container(
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFFFCC00), width: 3),
                    ),
                    child: const CircleAvatar(
                      radius: 60,
                      backgroundColor: Color(0xFFFFEE88),
                      child: Icon(Icons.person, size: 64, color: Color(0xFFE6A800)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'ผู้จัดทำ',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            // ข้อมูลนักศึกษา — แก้ชื่อ/รหัส/สาขา
            const SizedBox(height: 24),
            _infoRow(Icons.badge, 'ชื่อ-นามสกุล', 'นาย ทินภัทร นวลจันทร์'),
            _infoRow(Icons.numbers, 'รหัสนักศึกษา', '6552C10036'),
            _infoRow(Icons.school, 'สาขาวิชา', 'เทคโนโลยีดิจิทัลและนวัตกรรม'),
            _infoRow(Icons.business, 'มหาวิทยาลัย', 'เอเชียอาคเนย์'),
            

            const SizedBox(height: 32),
            const Divider(),
            const SizedBox(height: 16),

            // ข้อมูลแอป
            const Text(
              'เกี่ยวกับแอปพลิเคชัน',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                'Thai Hotline App รวบรวมหมายเลขโทรศัพท์สายด่วนที่สำคัญของประเทศไทย '
                'ทั้งด้านการเดินทาง เหตุฉุกเฉิน ธนาคาร และสาธารณูปโภค '
                'เพื่อให้ประชาชนสามารถเข้าถึงได้สะดวกและรวดเร็ว',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 14, color: Colors.black54, height: 1.6),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'เวอร์ชัน 1.0.0',
              style: TextStyle(color: Colors.grey, fontSize: 13),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 6),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFE6A800), size: 22),
          const SizedBox(width: 12),
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 15),
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}
