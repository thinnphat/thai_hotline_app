import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubCHomeUI extends StatefulWidget {
  const SubCHomeUI({super.key});
  @override
  State<SubCHomeUI> createState() => _SubCHomeUIState();
}

class _SubCHomeUIState extends State<SubCHomeUI> {
  final List<Map<String, String>> hotlines = const [
    {'name': 'ธนาคารกรุงเทพ (BBL)', 'number': '1333'},
    {'name': 'ธนาคารกสิกรไทย (KBANK)', 'number': '02 888 8888'},
    {'name': 'ธนาคารไทยพาณิชย์ (SCB)', 'number': '02 777 7777'},
    {'name': 'ธนาคารกรุงไทย (KTB)', 'number': '02 111 1111'},
    {'name': 'ธนาคารกรุงศรี (BAY)', 'number': '1572'},
    {'name': 'ธนาคาร UOB', 'number': '02 285 1555'},
    {'name': 'ธนาคาร TMBThanachart', 'number': '1428'},
    {'name': 'ธนาคาร CIMB Thai', 'number': '02 626 7777'},
    {'name': 'ธนาคาร LH Bank', 'number': '1327'},
    {'name': 'ธนาคาร Citibank', 'number': '1588'},
    {'name': 'ธนาคาร KIATNAKIN', 'number': '02 165 5555'},
    {'name': 'ธนาคาร KKP', 'number': '02 165 5555'},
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
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: CircleAvatar(
              backgroundColor: Colors.indigo.withOpacity(0.12),
              child: const Icon(Icons.account_balance, color: Colors.indigo),
            ),
            title: Text(
              item['name']!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
            ),
            subtitle: Text(
              'โทร ${item['number']}',
              style: const TextStyle(color: Colors.blue, fontSize: 13),
            ),
            trailing: ElevatedButton.icon(
              onPressed: () => _makeCall(item['number']!),
              icon: const Icon(Icons.call, size: 16),
              label: Text(item['number']!.length > 6 ? 'โทร' : item['number']!),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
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
