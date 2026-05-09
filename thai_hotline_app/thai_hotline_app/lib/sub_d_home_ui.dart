import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SubDHomeUI extends StatefulWidget {
  const SubDHomeUI({super.key});
  @override
  State<SubDHomeUI> createState() => _SubDHomeUIState();
}

class _SubDHomeUIState extends State<SubDHomeUI> {
  final List<Map<String, String>> hotlines = const [
    {'name': 'AIS', 'number': '1175', 'cat': 'mobile'},
    {'name': 'DTAC', 'number': '1678', 'cat': 'mobile'},
    {'name': 'True Move H', 'number': '1242', 'cat': 'mobile'},
    {'name': 'TOT', 'number': '1100', 'cat': 'mobile'},
    {'name': 'ไฟฟ้านครหลวง (MEA)', 'number': '1130', 'cat': 'electric'},
    {'name': 'ไฟฟ้าส่วนภูมิภาค (PEA)', 'number': '1129', 'cat': 'electric'},
    {'name': 'ไฟฟ้าฝ่ายผลิต (EGAT)', 'number': '1416', 'cat': 'electric'},
    {'name': 'ประปานครหลวง (MWA)', 'number': '1125', 'cat': 'water'},
    {'name': 'ประปาส่วนภูมิภาค (PWA)', 'number': '1662', 'cat': 'water'},
  ];

  IconData _getIcon(String cat) {
    switch (cat) {
      case 'mobile':
        return Icons.phone_android;
      case 'electric':
        return Icons.electric_bolt;
      case 'water':
        return Icons.water_drop;
      default:
        return Icons.phone;
    }
  }

  Color _getColor(String cat) {
    switch (cat) {
      case 'mobile':
        return Colors.teal;
      case 'electric':
        return Colors.amber.shade700;
      case 'water':
        return Colors.blue;
      default:
        return Colors.grey;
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
        final color = _getColor(item['cat']!);
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 5),
          elevation: 2,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            leading: CircleAvatar(
              backgroundColor: color.withOpacity(0.15),
              child: Icon(_getIcon(item['cat']!), color: color),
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
                backgroundColor: color,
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
