import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubAHomeUI extends StatefulWidget {
  const SubAHomeUI({super.key});
  @override
  State<SubAHomeUI> createState() => _SubAHomeUIState();
}

class _SubAHomeUIState extends State<SubAHomeUI> {
  final List<Map<String, String>> hotlines = const [
    {'name': 'กรมทางหลวง', 'number': '1146', 'icon': 'road'},
    {'name': 'ตำรวจทางหลวง', 'number': '1193', 'icon': 'police'},
    {'name': 'ทางด่วน', 'number': '1197', 'icon': 'road'},
    {'name': 'รถไฟไทย', 'number': '1690', 'icon': 'train'},
    {'name': 'บขส. (รถโดยสาร)', 'number': '1490', 'icon': 'bus'},
    {'name': 'สนามบินสุวรรณภูมิ', 'number': '1348', 'icon': 'flight'},
    {'name': 'เรือด่วนเจ้าพระยา', 'number': '1155', 'icon': 'boat'},
    {'name': 'บีทีเอส (BTS)', 'number': '1543', 'icon': 'train'},
    {'name': 'รถไฟฟ้า MRT', 'number': '1586', 'icon': 'train'},
  ];

  IconData _getIcon(String type) {
    switch (type) {
      case 'police':
        return Icons.local_police;
      case 'train':
        return Icons.train;
      case 'bus':
        return Icons.directions_bus;
      case 'flight':
        return Icons.flight;
      case 'boat':
        return Icons.directions_boat;
      default:
        return Icons.directions_car;
    }
  }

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
              backgroundColor: const Color(0xFFFFCC00).withOpacity(0.2),
              child: Icon(
                _getIcon(item['icon']!),
                color: const Color(0xFFE6A800),
              ),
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
              label: Text(item['number']!),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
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
