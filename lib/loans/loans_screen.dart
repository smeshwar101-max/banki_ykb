import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class LoansScreen extends StatelessWidget {
  const LoansScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('القروض')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _LoanActionTile(
              title: 'طلب قرض',
              subtitle: 'تقديم طلب تمويل سريع بإجراءات ميسرة',
              icon: Icons.add_card,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم فتح نموذج طلب القرض')),
                );
              },
            ),
            const SizedBox(height: 14),
            _LoanActionTile(
              title: 'سداد قرض',
              subtitle: 'استعراض الأقساط القائمة والسداد الفوري',
              icon: Icons.price_check,
              onTap: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('لا توجد أقساط متأخرة حالياً')),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class _LoanActionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _LoanActionTile({required this.title, required this.subtitle, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      onTap: onTap,
      tileColor: AppColors.white,
      contentPadding: const EdgeInsets.all(16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      leading: CircleAvatar(
        radius: 26,
        backgroundColor: AppColors.lightBlue,
        child: Icon(icon, color: AppColors.primaryBlue, size: 28),
      ),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
    );
  }
}
