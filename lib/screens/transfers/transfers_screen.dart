import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../models/wallet_data.dart';

class TransfersScreen extends StatelessWidget {
  final List<CurrencyBalance> balances;
  const TransfersScreen({super.key, required this.balances});

  @override
  Widget build(BuildContext context) {
    final items = [
      {'title': 'تحويل إلى مشترك', 'icon': Icons.person_add_alt_1, 'page': const TransferToSubscriberPage()},
      {'title': 'إرسال حوالة عبر شبكة محلية', 'icon': Icons.send_to_mobile, 'page': const SendLocalNetworkPage()},
      {'title': 'استلام حوالة شبكات محلية', 'icon': Icons.call_received, 'page': const ReceiveLocalNetworkPage()},
      {'title': 'طلب استلام حوالة', 'icon': Icons.request_quote, 'page': const RequestRemittancePage()},
      {'title': 'بنوك ومحافظ', 'icon': Icons.account_balance, 'page': const BanksAndWalletsPage()},
      {'title': 'مصارفة العملات', 'icon': Icons.currency_exchange, 'page': CurrencyExchangePage(balances: balances)},
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('التحويلات المالية')),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 14,
          mainAxisSpacing: 14,
          childAspectRatio: 1.15,
        ),
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];
          return InkWell(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => item['page'] as Widget),
            ),
            borderRadius: BorderRadius.circular(16),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE2E8F0)),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: AppColors.lightBlue,
                    child: Icon(item['icon'] as IconData, color: AppColors.primaryBlue, size: 28),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    item['title'] as String,
                    textAlign: TextAlign.center,
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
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

// 1. تحويل إلى مشترك
class TransferToSubscriberPage extends StatefulWidget {
  const TransferToSubscriberPage({super.key});
  @override
  State<TransferToSubscriberPage> createState() => _TransferToSubscriberPageState();
}

class _TransferToSubscriberPageState extends State<TransferToSubscriberPage> {
  final _phoneCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  final _noteCtrl = TextEditingController();
  String _currency = 'YER';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('تحويل إلى مشترك')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'رقم هاتف المشترك', prefixIcon: Icon(Icons.phone)),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            value: _currency,
            decoration: const InputDecoration(labelText: 'عملة التحويل'),
            items: const [
              DropdownMenuItem(value: 'YER', child: Text('ريال يمني (YER)')),
              DropdownMenuItem(value: 'SAR', child: Text('ريال سعودي (SAR)')),
              DropdownMenuItem(value: 'USD', child: Text('دولار أمريكي (USD)')),
            ],
            onChanged: (v) => setState(() => _currency = v!),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _amountCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'المبلغ', prefixIcon: Icon(Icons.payments)),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _noteCtrl,
            decoration: const InputDecoration(labelText: 'ملاحظة (اختياري)'),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(backgroundColor: AppColors.success, content: Text('تم التحويل للمشترك بنجاح')),
              );
              Navigator.pop(context);
            },
            child: const Text('تأكيد التحويل'),
          ),
        ],
      ),
    );
  }
}

// 2. إرسال حوالة عبر شبكة محلية
class SendLocalNetworkPage extends StatefulWidget {
  const SendLocalNetworkPage({super.key});
  @override
  State<SendLocalNetworkPage> createState() => _SendLocalNetworkPageState();
}

class _SendLocalNetworkPageState extends State<SendLocalNetworkPage> {
  String _selectedNetwork = AppData.localNetworks.first.id;
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('إرسال حوالة عبر شبكة محلية')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // الحقل الأول: قائمة منسدلة للشبكات المحلية
          DropdownButtonFormField<String>(
            value: _selectedNetwork,
            decoration: const InputDecoration(labelText: 'اختر الشبكة المحلية'),
            items: AppData.localNetworks
                .map((net) => DropdownMenuItem(value: net.id, child: Text(net.name)))
                .toList(),
            onChanged: (val) => setState(() => _selectedNetwork = val!),
          ),
          const SizedBox(height: 14),
          TextField(controller: _nameCtrl, decoration: const InputDecoration(labelText: 'اسم المستلم الرباعي')),
          const SizedBox(height: 14),
          TextField(
            controller: _phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(labelText: 'رقم هاتف المستلم'),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _amountCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'المبلغ'),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(backgroundColor: AppColors.success, content: Text('تم إرسال الحوالة بنجاح')),
              );
              Navigator.pop(context);
            },
            child: const Text('إرسال الحوالة'),
          ),
        ],
      ),
    );
  }
}

// 3. استلام حوالة شبكات محلية
class ReceiveLocalNetworkPage extends StatefulWidget {
  const ReceiveLocalNetworkPage({super.key});
  @override
  State<ReceiveLocalNetworkPage> createState() => _ReceiveLocalNetworkPageState();
}

class _ReceiveLocalNetworkPageState extends State<ReceiveLocalNetworkPage> {
  final _voucherCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('استلام حوالة شبكات محلية')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            controller: _voucherCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'أدخل رقم الحوالة المراد استلامها',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              if (_voucherCtrl.text.isEmpty) return;
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('جاري البحث عن الحوالة في الشبكات المحلية...')),
              );
            },
            child: const Text('بحث واستلام الحوالة'),
          ),
          const SizedBox(height: 28),
          const Text(
            'الشبكات المحلية المدعومة تلقائياً:',
            style: TextStyle(fontWeight: FontWeight.bold, color: AppColors.textGrey),
          ),
          const SizedBox(height: 12),
          // أيقونات غير قابلة للضغط بشعارات الشبكات المحلية
          const NonClickableNetworksGrid(),
        ],
      ),
    );
  }
}

// 4. طلب استلام حوالة (دولية / محلية مع كافة رسائل التحقق)
class RequestRemittancePage extends StatefulWidget {
  const RequestRemittancePage({super.key});
  @override
  State<RequestRemittancePage> createState() => _RequestRemittancePageState();
}

class _RequestRemittancePageState extends State<RequestRemittancePage> {
  bool _isInternational = false;
  final _searchCtrl = TextEditingController();
  String? _statusMessage;
  Color _statusColor = AppColors.primaryBlue;

  void _checkRemittanceStatus() {
    final code = _searchCtrl.text.trim();
    setState(() {
      if (code == '111') {
        _statusMessage = 'تم صرف الحوالة مسبقاً';
        _statusColor = AppColors.error;
      } else if (code == '222') {
        _statusMessage = 'بيانات الحوالة غير مطابقة لاسم مالك الحساب';
        _statusColor = AppColors.warning;
      } else if (code == '333') {
        _statusMessage = 'الحوالة مصروفة من قبل وكيل آخر';
        _statusColor = AppColors.error;
      } else if (code == '999' || code.isEmpty) {
        _statusMessage = 'لا يوجد رقم حوالة بهذا الرقم';
        _statusColor = AppColors.error;
      } else {
        _statusMessage = 'الحوالة جاهزة للإيداع في حسابك - المبلغ: 50,000 ريال يمني';
        _statusColor = AppColors.success;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('طلب استلام حوالة')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(
            children: [
              Expanded(
                child: _TypeCard(
                  title: 'شبكات دولية',
                  icon: Icons.public,
                  selected: _isInternational,
                  onTap: () => setState(() {
                    _isInternational = true;
                    _statusMessage = null;
                  }),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _TypeCard(
                  title: 'شبكات محلية',
                  icon: Icons.location_city,
                  selected: !_isInternational,
                  onTap: () => setState(() {
                    _isInternational = false;
                    _statusMessage = null;
                  }),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (_isInternational) ...[
            const Text('اختر الشبكة الدولية:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: ['ويسترن يونيون', 'موني جرام', 'شيفت']
                  .map((name) => Chip(
                        avatar: const Icon(Icons.language, color: AppColors.primaryBlue, size: 18),
                        label: Text(name),
                        backgroundColor: AppColors.lightBlue,
                      ))
                  .toList(),
            ),
            const SizedBox(height: 16),
          ],
          TextField(
            controller: _searchCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'رقم الحوالة (جرّب: 111، 222، 333، 999، أو أي رقم)',
              prefixIcon: Icon(Icons.confirmation_number),
            ),
          ),
          const SizedBox(height: 14),
          ElevatedButton.icon(
            onPressed: _checkRemittanceStatus,
            icon: const Icon(Icons.search),
            label: const Text('بحث'),
          ),
          if (_statusMessage != null) ...[
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _statusColor.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: _statusColor),
              ),
              child: Text(
                _statusMessage!,
                style: TextStyle(color: _statusColor, fontWeight: FontWeight.bold),
              ),
            ),
          ],
          if (!_isInternational) ...[
            const SizedBox(height: 24),
            const Text('الشبكات المحلية:', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const NonClickableNetworksGrid(),
          ],
        ],
      ),
    );
  }
}

class _TypeCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool selected;
  final VoidCallback onTap;

  const _TypeCard({required this.title, required this.icon, required this.selected, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 18),
        decoration: BoxDecoration(
          color: selected ? AppColors.primaryBlue : AppColors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppColors.primaryBlue),
        ),
        child: Column(
          children: [
            Icon(icon, color: selected ? Colors.white : AppColors.primaryBlue, size: 30),
            const SizedBox(height: 8),
            Text(
              title,
              style: TextStyle(
                color: selected ? Colors.white : AppColors.primaryBlue,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class NonClickableNetworksGrid extends StatelessWidget {
  const NonClickableNetworksGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: AppData.localNetworks.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
          childAspectRatio: 1.4,
        ),
        itemBuilder: (context, index) {
          final net = AppData.localNetworks[index];
          return Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade300),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  net.tag,
                  style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.primaryBlue),
                ),
                const SizedBox(height: 4),
                Text(
                  net.name,
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 11, color: AppColors.textDark),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// 5. بنوك ومحافظ
class BanksAndWalletsPage extends StatefulWidget {
  const BanksAndWalletsPage({super.key});
  @override
  State<BanksAndWalletsPage> createState() => _BanksAndWalletsPageState();
}

class _BanksAndWalletsPageState extends State<BanksAndWalletsPage> {
  bool _showBanks = true;

  @override
  Widget build(BuildContext context) {
    final list = _showBanks ? AppData.banks : AppData.eWallets;
    return Scaffold(
      appBar: AppBar(title: const Text('بنوك ومحافظ')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: _TypeCard(
                    title: 'البنوك',
                    icon: Icons.account_balance,
                    selected: _showBanks,
                    onTap: () => setState(() => _showBanks = true),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _TypeCard(
                    title: 'المحافظ الإلكترونية',
                    icon: Icons.account_balance_wallet,
                    selected: !_showBanks,
                    onTap: () => setState(() => _showBanks = false),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.separated(
                itemCount: list.length,
                separatorBuilder: (_, __) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final entity = list[index];
                  return ListTile(
                    tileColor: AppColors.white,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    leading: CircleAvatar(
                      backgroundColor: AppColors.lightBlue,
                      child: Icon(
                        entity.isBank ? Icons.account_balance : Icons.wallet,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    title: Text(entity.name, style: const TextStyle(fontWeight: FontWeight.bold)),
                    trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => DepositEntityScreen(entityName: entity.name)),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class DepositEntityScreen extends StatelessWidget {
  final String entityName;
  const DepositEntityScreen({super.key, required this.entityName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('إيداع إلى $entityName')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'رقم الحساب / رقم الهاتف'),
          ),
          const SizedBox(height: 14),
          const TextField(
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'المبلغ'),
          ),
          const SizedBox(height: 14),
          const TextField(
            decoration: InputDecoration(labelText: 'الملاحظة'),
          ),
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(backgroundColor: AppColors.success, content: Text('تم الإيداع إلى $entityName بنجاح')),
              );
              Navigator.pop(context);
            },
            child: const Text('تأكيد الإيداع'),
          ),
        ],
      ),
    );
  }
}

// 6. مصارفة العملات
class CurrencyExchangePage extends StatefulWidget {
  final List<CurrencyBalance> balances;
  const CurrencyExchangePage({super.key, required this.balances});

  @override
  State<CurrencyExchangePage> createState() => _CurrencyExchangePageState();
}

class _CurrencyExchangePageState extends State<CurrencyExchangePage> {
  String _fromCurrency = 'YER';
  String _toCurrency = 'SAR';
  final _amountCtrl = TextEditingController();
  String? _errorMsg;

  void _validateAndExchange() {
    final amount = double.tryParse(_amountCtrl.text) ?? 0;
    final currentBalance = widget.balances.firstWhere((b) => b.code == _fromCurrency).balance;

    if (amount <= 0) {
      setState(() => _errorMsg = 'يرجى إدخال مبلغ صحيح');
      return;
    }
    if (amount > currentBalance) {
      setState(() => _errorMsg = 'مبلغ المصارفة أكبر من رصيدك الفعلي');
      return;
    }
    setState(() => _errorMsg = null);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(backgroundColor: AppColors.success, content: Text('تمت عملية مصارفة العملة بنجاح')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('مصارفة العملات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            value: _fromCurrency,
            decoration: const InputDecoration(labelText: 'من عملة'),
            items: const [
              DropdownMenuItem(value: 'YER', child: Text('ريال يمني')),
              DropdownMenuItem(value: 'SAR', child: Text('ريال سعودي')),
              DropdownMenuItem(value: 'USD', child: Text('دولار')),
            ],
            onChanged: (v) => setState(() => _fromCurrency = v!),
          ),
          const SizedBox(height: 14),
          DropdownButtonFormField<String>(
            value: _toCurrency,
            decoration: const InputDecoration(labelText: 'إلى عملة'),
            items: const [
              DropdownMenuItem(value: 'YER', child: Text('ريال يمني')),
              DropdownMenuItem(value: 'SAR', child: Text('ريال سعودي')),
              DropdownMenuItem(value: 'USD', child: Text('دولار')),
            ],
            onChanged: (v) => setState(() => _toCurrency = v!),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: _amountCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'أدخل المبلغ المراد مصارفته'),
          ),
          if (_errorMsg != null) ...[
            const SizedBox(height: 10),
            Text(_errorMsg!, style: const TextStyle(color: AppColors.error, fontWeight: FontWeight.bold)),
          ],
          const SizedBox(height: 24),
          ElevatedButton(
            onPressed: _validateAndExchange,
            child: const Text('تنفيذ المصارفة'),
          ),
        ],
      ),
    );
  }
}
