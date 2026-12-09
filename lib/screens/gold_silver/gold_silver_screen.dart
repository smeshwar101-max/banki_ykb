import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class GoldSilverScreen extends StatefulWidget {
  const GoldSilverScreen({super.key});
  @override
  State<GoldSilverScreen> createState() => _GoldSilverScreenState();
}

class _GoldSilverScreenState extends State<GoldSilverScreen> {
  bool _isGold = true;
  final double _goldGramPrice = 45000;
  final double _silverGramPrice = 650;
  final _gramsCtrl = TextEditingController();
  double _totalCost = 0;

  void _calculateTotal(String val) {
    final grams = double.tryParse(val) ?? 0;
    setState(() {
      _totalCost = grams * (_isGold ? _goldGramPrice : _silverGramPrice);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('منصة الذهب والفضة')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // بطاقة قابلة للتقليب بين سعر جرام الذهب وسعر جرام الفضة
          GestureDetector(
            onTap: () {
              setState(() {
                _isGold = !_isGold;
                _calculateTotal(_gramsCtrl.text);
              });
            },
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: _isGold
                      ? [const Color(0xFFD97706), const Color(0xFFB45309)]
                      : [const Color(0xFF64748B), const Color(0xFF334155)],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        _isGold ? 'سعر جرام الذهب (عيار 21)' : 'سعر جرام الفضة النقية',
                        style: const TextStyle(color: Colors.white, fontSize: 16),
                      ),
                      const Icon(Icons.flip_camera_android, color: Colors.white),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${(_isGold ? _goldGramPrice : _silverGramPrice).toStringAsFixed(0)} ريال يمني',
                    style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text('اضغط على البطاقة للتبديل بين الذهب والفضة', style: TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 24),
          TextField(
            controller: _gramsCtrl,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            onChanged: _calculateTotal,
            decoration: const InputDecoration(
              labelText: 'عدد الجرامات المطلوب شراؤها',
              suffixText: 'جرام',
            ),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.lightBlue,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('التكلفة الإجمالية:', style: TextStyle(fontWeight: FontWeight.bold)),
                Text(
                  '${_totalCost.toStringAsFixed(0)} ر.ي',
                  style: const TextStyle(color: AppColors.primaryBlue, fontSize: 18, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(backgroundColor: AppColors.success, content: Text('تم شراء المعدن وإضافته لمحفظتك بنجاح')),
              );
            },
            child: const Text('تأكيد الشراء'),
          ),
        ],
      ),
    );
  }
}
