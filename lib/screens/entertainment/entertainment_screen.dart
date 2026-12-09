import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class EntertainmentScreen extends StatelessWidget {
  const EntertainmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'title': 'الألعاب',
        'icon': Icons.sports_esports,
        'items': ['ببجي موبايل (PUBG)', 'فري فاير (Free Fire)', 'كول أوف ديوتي', 'فيفا موبايل'],
      },
      {
        'title': 'التطبيقات',
        'icon': Icons.apps,
        'items': ['بطاقات جوجل بلاي', 'بطاقات آيتونز', 'شاهد VIP', 'تيك توك'],
      },
      {
        'title': 'بطائق النت',
        'icon': Icons.wifi,
        'items': ['كرت نت 500 ريال', 'كرت نت 1000 ريال', 'كرت نت 2000 ريال', 'كرت نت مفتوح أسبوعي'],
      },
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('الترفيه')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
        ),
        itemBuilder: (context, index) {
          final cat = categories[index];
          return InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => EntertainmentItemsPage(
                    title: cat['title'] as String,
                    items: cat['items'] as List<String>,
                  ),
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(16)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.lightBlue,
                    child: Icon(cat['icon'] as IconData, color: AppColors.primaryBlue, size: 30),
                  ),
                  const SizedBox(height: 12),
                  Text(cat['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class EntertainmentItemsPage extends StatelessWidget {
  final String title;
  final List<String> items;
  const EntertainmentItemsPage({super.key, required this.title, required this.items});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) => ListTile(
          tileColor: AppColors.white,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          title: Text(items[index], style: const TextStyle(fontWeight: FontWeight.bold)),
          trailing: ElevatedButton(
            style: ElevatedButton.styleFrom(minimumSize: const Size(80, 38)),
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(backgroundColor: AppColors.success, content: Text('تم شراء ${items[index]} بنجاح')),
              );
            },
            child: const Text('شراء'),
          ),
        ),
      ),
    );
  }
}
