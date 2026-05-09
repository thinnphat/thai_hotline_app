import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubBHomeUI extends StatefulWidget {
  const SubBHomeUI({super.key});
  @override
  State<SubBHomeUI> createState() => _SubBHomeUIState();
}

class _SubBHomeUIState extends State<SubBHomeUI> {
  final List<Map<String, String>> hotlines = const [
    {'name': 'แจ้งเหตุฉุกเฉิน (ตำรวจ)', 'number': '191'},
    {'name': 'ดับเพลิงและกู้ภัย', 'number': '199'},
    {'name': 'กู้ชีพ ศูนย์นเรนทร', 'number': '1669'},
    {'name': 'โรงพยาบาลรามาธิบดี', 'number': '1554'},
    {'name': 'ตำรวจท่องเที่ยว', 'number': '1155'},
    {'name': 'สาธารณสุข', 'number': '1192'},
    {'name': 'กรมสอบสวนคดีพิเศษ (DSI)', 'number': '1202'},
    {'name': 'ศูนย์ดำรงธรรม', 'number': '1567'},
    {'name': 'ปปช.', 'number': '1205'},
    {'name': 'สายด่วนยาเสพติด', 'number': '1386'},
    {'name': 'สายด่วนเด็กและเยาวชน', 'number': '1300'},
    {'name': 'สายด่วนสุขภาพจิต', 'number': '1323'},
  ];

  Future<void> _makeCall(String number) async {
    final uri = Uri(scheme: 'tel', path: number.replaceAll(' ', ''));
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    } else {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('ไม่สามารถโทรออกได้')),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
      itemCount: hotlines.length,
      itemBuilder: (context, index) {
        final item = hotlines[index];
        final isEmergency =
            item['number'] == '191' || item['number'] == '199' || item['number'] == '1669';
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          color: isEmergency ? Colors.red.shade50 : null,
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: CircleAvatar(
              backgroundColor: isEmergency
                  ? Colors.red.withOpacity(0.15)
                  : Colors.orange.withOpacity(0.15),
              child: Icon(
                isEmergency ? Icons.emergency : Icons.local_hospital,
                color: isEmergency ? Colors.red : Colors.orange,
              ),
            ),
            title: Text(
              item['name']!,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
                color: isEmergency ? Colors.red.shade800 : null,
              ),
            ),
            subtitle: Text(
              'โทร ${item['number']}',
              style: const TextStyle(color: Colors.blue, fontSize: 13),
            ),
            trailing: ElevatedButton.icon(
              onPressed: () => _makeCall(item['number']!),
              icon: const Icon(Icons.call, size: 16),
              label: Text(item['number']!),
              style: ElevatedButton.styleFrom(
                backgroundColor: isEmergency ? Colors.red : Colors.green,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              ),
            ),
          ),
        );
      },
    );
  }
}
