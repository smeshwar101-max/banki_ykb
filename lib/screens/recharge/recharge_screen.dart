import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../models/wallet_data.dart';

class RechargeScreen extends StatelessWidget {
  const RechargeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {'title': 'سداد الهاتف المحمول', 'icon': Icons.smartphone},
      {'title': 'سداد الهاتف الثابت والإنترنت', 'icon': Icons.router},
      {'title': 'شحن نت 4G', 'icon': Icons.cell_tower},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('الشحن والسداد')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: services.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
        ),
        itemBuilder: (context, index) {
          final srv = services[index];
          return InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => TelecomPaymentForm(serviceTitle: srv['title'] as String),
              ),
            ),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: AppColors.lightBlue,
                    child: Icon(srv['icon'] as IconData, color: AppColors.primaryBlue, size: 30),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    srv['title'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold),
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

class TelecomPaymentForm extends StatefulWidget {
  final String serviceTitle;
  const TelecomPaymentForm({super.key, required this.serviceTitle});

  @override
  State<TelecomPaymentForm> createState() => _TelecomPaymentFormState();
}

class _TelecomPaymentFormState extends State<TelecomPaymentForm> {
  bool _isPackage = false;
  final _phoneCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  TelecomPackage? _selectedPackage;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.serviceTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'رقم الهاتف / الاشتراك'),
          ),
          const SizedBox(height: 16),
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: false, label: Text('رصيد أساسي')),
              ButtonSegment(value: true, label: Text('باقة')),
            ],
            selected: {_isPackage},
            onSelectionChanged: (set) {
              setState(() {
                _isPackage = set.first;
                if (!_isPackage) {
                  _selectedPackage = null;
                  _amountCtrl.clear();
                }
              });
            },
          ),
          const SizedBox(height: 16),
          if (_isPackage) ...[
            const Text('اختر الباقة:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            ...AppData.telecomPackages.map((pkg) => Card(
                  color: _selectedPackage?.id == pkg.id ? AppColors.lightBlue : AppColors.white,
                  child: ListTile(
                    title: Text(pkg.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    subtitle: Text(pkg.details),
                    trailing: Text('${pkg.price.toInt()} ر.ي',
                        style: const TextStyle(color: AppColors.primaryBlue, fontWeight: FontWeight.bold)),
                    onTap: () {
                      setState(() {
                        _selectedPackage = pkg;
                        // تعبئة خانة المبلغ تلقائياً بحسب الباقة
                        _amountCtrl.text = pkg.price.toStringAsFixed(0);
                      });
                    },
                  ),
                )),
            const SizedBox(height: 14),
          ],
          TextField(
            controller: _amountCtrl,
            readOnly: _isPackage,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(
              labelText: _isPackage ? 'المبلغ (محدد تلقائياً حسب الباقة)' : 'أدخل المبلغ',
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(backgroundColor: AppColors.success, content: Text('تمت عملية السداد بنجاح')),
              );
              Navigator.pop(context);
            },
            child: const Text('سداد الآن'),
          ),
        ],
      ),
    );
  }
}
