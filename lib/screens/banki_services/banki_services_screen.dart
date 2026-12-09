import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class BankiServicesScreen extends StatelessWidget {
  const BankiServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final services = [
      {'title': 'بنكي العائلة', 'icon': Icons.family_restroom, 'page': const BankiFamilyPage()},
      {'title': 'هدية', 'icon': Icons.card_giftcard, 'page': const GiftPage()},
      {'title': 'فرقي', 'icon': Icons.swap_calls, 'page': const FarqiPage()},
      {'title': 'الحصالة', 'icon': Icons.savings, 'page': const HassalaPage()},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('خدمات بنكي')),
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
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => srv['page'] as Widget)),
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
                    child: Icon(srv['icon'] as IconData, color: AppColors.primaryBlue, size: 30),
                  ),
                  const SizedBox(height: 12),
                  Text(srv['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class BankiFamilyPage extends StatefulWidget {
  const BankiFamilyPage({super.key});
  @override
  State<BankiFamilyPage> createState() => _BankiFamilyPageState();
}

class _BankiFamilyPageState extends State<BankiFamilyPage> {
  bool _allowTransfers = true;
  bool _allowRecharge = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('بنكي العائلة')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(decoration: InputDecoration(labelText: 'رقم هاتف فرد العائلة')),
          const SizedBox(height: 14),
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'سقف العمليات اليومي (ريال يمني)'),
          ),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('صلاحية التحويلات المالية'),
            value: _allowTransfers,
            onChanged: (v) => setState(() => _allowTransfers = v),
          ),
          SwitchListTile(
            title: const Text('صلاحية الشحن والسداد'),
            value: _allowRecharge,
            onChanged: (v) => setState(() => _allowRecharge = v),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(backgroundColor: AppColors.success, content: Text('تمت إضافة حساب العائلة وحفظ الصلاحيات')),
              );
            },
            child: const Text('إضافة وحفظ الصلاحيات'),
          ),
        ],
      ),
    );
  }
}

class GiftPage extends StatelessWidget {
  const GiftPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إرسال هدية')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: 'رقم حساب المستلم')),
          const SizedBox(height: 14),
          const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'مبلغ الهدية')),
          const SizedBox(height: 14),
          const TextField(decoration: InputDecoration(labelText: 'رسالة تهنئة مرفقة')),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(backgroundColor: AppColors.success, content: Text('تم إرسال الهدية بنجاح')),
              );
            },
            child: const Text('إرسال الهدية'),
          ),
        ],
      ),
    );
  }
}

class FarqiPage extends StatefulWidget {
  const FarqiPage({super.key});
  @override
  State<FarqiPage> createState() => _FarqiPageState();
}

class _FarqiPageState extends State<FarqiPage> {
  bool _isRequest = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('خدمة فرقي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SegmentedButton<bool>(
            segments: const [
              ButtonSegment(value: true, label: Text('طلب مبلغ من حساب')),
              ButtonSegment(value: false, label: Text('تحويل لصاحب حساب')),
            ],
            selected: {_isRequest},
            onSelectionChanged: (s) => setState(() => _isRequest = s.first),
          ),
          const SizedBox(height: 16),
          const TextField(keyboardType: TextInputType.phone, decoration: InputDecoration(labelText: 'رقم الحساب / الهاتف')),
          const SizedBox(height: 14),
          const TextField(keyboardType: TextInputType.number, decoration: InputDecoration(labelText: 'المبلغ')),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  backgroundColor: AppColors.success,
                  content: Text(_isRequest ? 'تم إرسال طلب المبلغ بنجاح' : 'تم تحويل المبلغ بنجاح'),
                ),
              );
            },
            child: Text(_isRequest ? 'إرسال الطلب' : 'تحويل الآن'),
          ),
        ],
      ),
    );
  }
}

class HassalaPage extends StatefulWidget {
  const HassalaPage({super.key});
  @override
  State<HassalaPage> createState() => _HassalaPageState();
}

class _HassalaPageState extends State<HassalaPage> {
  String _period = 'شهري';
  DateTime _openDate = DateTime.now().add(const Duration(days: 90));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الحصالة')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'المبلغ المراد خصمه للحصالة'),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            value: _period,
            decoration: const InputDecoration(labelText: 'مدة الاستقطاع التلقائي'),
            items: const [
              DropdownMenuItem(value: 'يومي', child: Text('يومي')),
              DropdownMenuItem(value: 'أسبوعي', child: Text('أسبوعي')),
              DropdownMenuItem(value: 'شهري', child: Text('شهري')),
            ],
            onChanged: (v) => setState(() => _period = v!),
          ),
          const SizedBox(height: 14),
          ListTile(
            tileColor: AppColors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            title: const Text('متى يتم فتح الحصالة؟'),
            subtitle: Text('${_openDate.year}-${_openDate.month}-${_openDate.day}'),
            trailing: const Icon(Icons.calendar_today, color: AppColors.primaryBlue),
            onTap: () async {
              final picked = await showDatePicker(
                context: context,
                initialDate: _openDate,
                firstDate: DateTime.now(),
                lastDate: DateTime.now().add(const Duration(days: 1825)),
              );
              if (picked != null) setState(() => _openDate = picked);
            },
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(backgroundColor: AppColors.success, content: Text('تم تفعيل خطة الادخار في الحصالة')),
              );
            },
            child: const Text('تفعيل الحصالة'),
          ),
        ],
      ),
    );
  }
}
