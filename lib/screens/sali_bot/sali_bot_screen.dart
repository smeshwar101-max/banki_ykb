import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class SaliBotScreen extends StatefulWidget {
  const SaliBotScreen({super.key});
  @override
  State<SaliBotScreen> createState() => _SaliBotScreenState();
}

class _SaliBotScreenState extends State<SaliBotScreen> {
  final List<Map<String, dynamic>> _messages = [
    {'text': 'أهلاً بك محمد علي في محفظة بنكي (YKB)! أنا سالي، مساعدتك الذكية. كيف أقدر أساعدك اليوم؟', 'isBot': true},
  ];
  final _msgCtrl = TextEditingController();

  void _sendMessage(String text) {
    if (text.trim().isEmpty) return;
    setState(() {
      _messages.add({'text': text, 'isBot': false});
      _messages.add({
        'text': 'تم استلام استفسارك بخصوص "$text". يمكنك متابعة عملياتك مباشرة أو التواصل مع خدمة العملاء على الرقم المجاني 8000100.',
        'isBot': true,
      });
    });
    _msgCtrl.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('سالي - المجيب الآلي')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _messages.length,
              itemBuilder: (context, index) {
                final msg = _messages[index];
                final isBot = msg['isBot'] as bool;
                return Align(
                  alignment: isBot ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: const EdgeInsets.symmetric(vertical: 6),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: isBot ? AppColors.white : AppColors.primaryBlue,
                      borderRadius: BorderRadius.circular(16),
                      border: isBot ? Border.all(color: Colors.grey.shade300) : null,
                    ),
                    child: Text(
                      msg['text'] as String,
                      style: TextStyle(color: isBot ? AppColors.textDark : Colors.white),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _msgCtrl,
                    decoration: const InputDecoration(hintText: 'اكتب رسالتك لسالي...'),
                  ),
                ),
                const SizedBox(width: 8),
                IconButton.filled(
                  onPressed: () => _sendMessage(_msgCtrl.text),
                  icon: const Icon(Icons.send),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
