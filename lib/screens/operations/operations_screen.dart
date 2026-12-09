import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class OperationsScreen extends StatelessWidget {
  const OperationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final txs = [
      {'title': 'تحويل إلى مشترك - أحمد صالح', 'amount': '-15,000 ر.ي', 'date': 'اليوم، 04:15 م'},
      {'title': 'استلام حوالة - ياه موني', 'amount': '+120,000 ر.ي', 'date': 'أمس، 11:30 ص'},
      {'title': 'سداد باقة مزايا الشهرية', 'amount': '-3,500 ر.ي', 'date': '05 ديسمبر 2026'},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('العمليات')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: txs.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, index) {
          final tx = txs[index];
          final isPositive = tx['amount']!.startsWith('+');
          return ListTile(
            tileColor: AppColors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            leading: CircleAvatar(
              backgroundColor: AppColors.lightBlue,
              child: Icon(
                isPositive ? Icons.arrow_downward : Icons.arrow_upward,
                color: isPositive ? AppColors.success : AppColors.primaryBlue,
              ),
            ),
            title: Text(tx['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
            subtitle: Text(tx['date']!),
            trailing: Text(
              tx['amount']!,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: isPositive ? AppColors.success : AppColors.textDark,
              ),
            ),
          );
        },
      ),
    );
  }
}
