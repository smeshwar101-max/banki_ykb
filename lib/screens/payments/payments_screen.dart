import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class PaymentsScreen extends StatelessWidget {
  const PaymentsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final billers = [
      {'title': 'تحصيل الكهرباء الحكومية', 'icon': Icons.bolt},
      {'title': 'تحصيل الكهرباء الخاصة', 'icon': Icons.electrical_services},
      {'title': 'تحصيل المياه الحكومية', 'icon': Icons.water_drop},
      {'title': 'التحصيلات المرورية', 'icon': Icons.directions_car},
      {'title': 'تسديد الضرائب', 'icon': Icons.receipt_long},
      {'title': 'تسديد الجمارك', 'icon': Icons.local_shipping},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('المدفوعات')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: billers.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 1.15,
        ),
        itemBuilder: (context, index) {
          final bill = billers[index];
          return InkWell(
            onTap: () {
              showDialog(
                context: context,
                builder: (_) => AlertDialog(
                  title: Text(bill['title'] as String),
                  content: const TextField(
                    keyboardType: TextInputType.number,
                    decoration: InputDecoration(labelText: 'رقم الاشتراك / اللوحة / البيان'),
                  ),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(backgroundColor: AppColors.success, content: Text('تم السداد بنجاح')),
                        );
                      },
                      child: const Text('استعلام وسداد'),
                    ),
                  ],
                ),
              );
            },
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.lightBlue,
                    child: Icon(bill['icon'] as IconData, color: AppColors.primaryBlue, size: 28),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    bill['title'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
