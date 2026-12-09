import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'core/app_theme.dart';
import 'screens/home/home_screen.dart';

void main() {
  runApp(const BankiWalletApp());
}

class BankiWalletApp extends StatelessWidget {
  const BankiWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'محفظة بنكي - YKB',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      locale: const Locale('ar', 'YE'),
      supportedLocales: const [Locale('ar', 'YE')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      home: const MainNavigationScreen(),
    );
  }
}
```[span_3](start_span)[span_3](end_span)

### 2. `lib/core/app_theme.dart`
```dart
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppColors {
  // الهوية البصرية المستوحاة من شعار YKB (الأزرق الملكي والأبيض والرمادي الفضي)
  static const Color primaryBlue = Color(0xFF0066B2);
  static const Color darkBlue = Color(0xFF004A82);
  static const Color lightBlue = Color(0xFFEAF4FC);
  static const Color silverGrey = Color(0xFF9EA2A2);
  static const Color background = Color(0xFFF7F9FC);
  static const Color white = Color(0xFFFFFFFF);
  static const Color textDark = Color(0xFF1A202C);
  static const Color textGrey = Color(0xFF64748B);
  static const Color success = Color(0xFF10B981);
  static const Color error = Color(0xFFEF4444);
  static const Color warning = Color(0xFFF59E0B);
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: AppColors.primaryBlue,
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryBlue,
        primary: AppColors.primaryBlue,
        surface: AppColors.white,
      ),
      textTheme: GoogleFonts.ibmPlexSansArabicTextTheme(),
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.white,
        foregroundColor: AppColors.primaryBlue,
        elevation: 0,
        centerTitle: true,
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: AppColors.white,
          minimumSize: const Size(double.infinity, 52),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
          textStyle: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: AppColors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: AppColors.primaryBlue, width: 2),
        ),
      ),
    );
  }
}
```[span_4](start_span)[span_4](end_span)

### 3. `lib/models/wallet_data.dart`
```dart
class CurrencyBalance {
  final String code;
  final String name;
  final String symbol;
  double balance;

  CurrencyBalance({
    required this.code,
    required this.name,
    required this.symbol,
    required this.balance,
  });
}

class LocalNetwork {
  final String id;
  final String name;
  final String tag;

  const LocalNetwork({required this.id, required this.name, required this.tag});
}

class BankOrWallet {
  final String id;
  final String name;
  final bool isBank;

  const BankOrWallet({required this.id, required this.name, required this.isBank});
}

class TelecomPackage {
  final String id;
  final String title;
  final String details;
  final double price;

  const TelecomPackage({
    required this.id,
    required this.title,
    required this.details,
    required this.price,
  });
}

class AppData {
  static const List<LocalNetwork> localNetworks = [
    LocalNetwork(id: 'yah_money', name: 'ياه موني', tag: 'YM'),
    LocalNetwork(id: 'hazmi', name: 'حزمي تحويل', tag: 'HZ'),
    LocalNetwork(id: 'hp_fast', name: 'اتش بي فاس', tag: 'HP'),
    LocalNetwork(id: 'alimtiaz', name: 'الامتياز', tag: 'IM'),
    LocalNetwork(id: 'almumayaz', name: 'المميز اكس برس', tag: 'MM'),
    LocalNetwork(id: 'yemen_express', name: 'يمن اكس برس', tag: 'YE'),
  ];

  static const List<BankOrWallet> banks = [
    BankOrWallet(id: 'ykb', name: 'بنك اليمن والكويت', isBank: true),
    BankOrWallet(id: 'cac', name: 'بنك كاك بنك', isBank: true),
    BankOrWallet(id: 'tadhamon', name: 'بنك التضامن الإسلامي', isBank: true),
    BankOrWallet(id: 'ycb', name: 'بنك اليمني التجاري', isBank: true),
    BankOrWallet(id: 'shamil', name: 'مصرف اليمن البحرين الشامل', isBank: true),
  ];

  static const List<BankOrWallet> eWallets = [
    BankOrWallet(id: 'jaib', name: 'محفظة جيب', isBank: false),
    BankOrWallet(id: 'floosak', name: 'محفظة فلوسك', isBank: false),
    BankOrWallet(id: 'cash', name: 'محفظة كاش', isBank: false),
    BankOrWallet(id: 'onecash', name: 'محفظة ون كاش', isBank: false),
    BankOrWallet(id: 'jawali', name: 'محفظة جوالي', isBank: false),
  ];

  static const List<TelecomPackage> telecomPackages = [
    TelecomPackage(id: 'p1', title: 'باقة مزايا الشهرية', details: '5 جيجا نت + 300 دقيقة', price: 3500),
    TelecomPackage(id: 'p2', title: 'باقة إنترنت 10 جيجا', details: 'صلاحية 30 يوم 4G', price: 5000),
    TelecomPackage(id: 'p3', title: 'باقة تواصل الأسبوعية', details: '2 جيجا + 100 دقيقة', price: 1500),
    TelecomPackage(id: 'p4', title: 'باقة سوبر نت 25 جيجا', details: 'سرعة فائقة لمدة شهر', price: 11000),
  ];
}
```[span_5](start_span)[span_5](end_span)

### 4. `lib/widgets/ykb_header_widget.dart`
```dart
import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class YkbTopHeader extends StatelessWidget {
  final String userName;
  const YkbTopHeader({super.key, required this.userName});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: const BoxDecoration(
        color: AppColors.white,
        border: Border(bottom: BorderSide(color: Color(0xFFEDF2F7))),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // شعار YKB الرسمي
              Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      'assets/images/ykb_logo.jpg',
                      height: 36,
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Text(
                    'محفظة بنكي',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('لا توجد إشعارات جديدة حالياً')),
                  );
                },
                icon: const Badge(
                  child: Icon(Icons.notifications_outlined, color: AppColors.primaryBlue),
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          // رسالة الترحيب بمالك الحساب
          Row(
            children: [
              const CircleAvatar(
                radius: 18,
                backgroundColor: AppColors.lightBlue,
                child: Icon(Icons.person, color: AppColors.primaryBlue, size: 22),
              ),
              const SizedBox(width: 10),
              Text(
                'مرحباً، $userName',
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textDark,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
```[span_6](start_span)[span_6](end_span)

### 5. `lib/widgets/balance_carousel.dart`
```dart
import 'package:flutter/material.dart';
import '../core/app_theme.dart';
import '../models/wallet_data.dart';

class BalanceCarousel extends StatefulWidget {
  final List<CurrencyBalance> balances;
  const BalanceCarousel({super.key, required this.balances});

  @override
  State<BalanceCarousel> createState() => _BalanceCarouselState();
}

class _BalanceCarouselState extends State<BalanceCarousel> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;
  bool _isBalanceVisible = false; // الرصيد مخفي افتراضياً

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 145,
          child: PageView.builder(
            controller: _pageController,
            itemCount: widget.balances.length,
            onPageChanged: (index) {
              setState(() => _currentIndex = index);
            },
            itemBuilder: (context, index) {
              final item = widget.balances[index];
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primaryBlue, AppColors.darkBlue],
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                  ),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primaryBlue.withOpacity(0.25),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.18),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            'حساب ${item.name} (${item.code})',
                            style: const TextStyle(color: Colors.white, fontSize: 13),
                          ),
                        ),
                        const Icon(Icons.swap_horiz, color: Colors.white70, size: 20),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          _isBalanceVisible
                              ? '${item.balance.toStringAsFixed(2)} ${item.symbol}'
                              : '•••••••• ${item.symbol}',
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1.1,
                          ),
                        ),
                        // أيقونة العدسة / العين لإظهار وإخفاء الرصيد
                        InkWell(
                          onTap: () {
                            setState(() {
                              _isBalanceVisible = !_isBalanceVisible;
                            });
                          },
                          borderRadius: BorderRadius.circular(30),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              _isBalanceVisible ? Icons.visibility_off : Icons.search,
                              color: Colors.white,
                              size: 22,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            widget.balances.length,
            (index) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: const EdgeInsets.symmetric(horizontal: 4),
              height: 7,
              width: _currentIndex == index ? 22 : 7,
              decoration: BoxDecoration(
                color: _currentIndex == index ? AppColors.primaryBlue : AppColors.silverGrey,
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
```[span_7](start_span)[span_7](end_span)

### 6. `lib/screens/home/home_screen.dart`
```dart
import 'package:flutter/material.dart';
import '../../core/app_theme.dart';
import '../../models/wallet_data.dart';
import '../../widgets/ykb_header_widget.dart';
import '../../widgets/balance_carousel.dart';
import '../transfers/transfers_screen.dart';
import '../recharge/recharge_screen.dart';
import '../payments/payments_screen.dart';
import '../gold_silver/gold_silver_screen.dart';
import '../loans/loans_screen.dart';
import '../banki_services/banki_services_screen.dart';
import '../entertainment/entertainment_screen.dart';
import '../operations/operations_screen.dart';
import '../sali_bot/sali_bot_screen.dart';
import '../settings/settings_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<CurrencyBalance> _balances = [
    CurrencyBalance(code: 'YER', name: 'ريال يمني', symbol: 'ر.ي', balance: 250000),
    CurrencyBalance(code: 'SAR', name: 'ريال سعودي', symbol: 'ر.س', balance: 1450),
    CurrencyBalance(code: 'USD', name: 'دولار أمريكي', symbol: '\$', balance: 520),
  ];

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeDashboardView(balances: _balances),
      const OperationsScreen(),
      const SaliBotScreen(),
      const SettingsScreen(),
    ];

    return Scaffold(
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: (idx) => setState(() => _selectedIndex = idx),
        type: BottomNavigationBarType.fixed,
        backgroundColor: AppColors.white,
        selectedItemColor: AppColors.primaryBlue,
        unselectedItemColor: AppColors.textGrey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_filled), label: 'الرئيسية'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'العمليات'),
          BottomNavigationBarItem(icon: Icon(Icons.support_agent), label: 'سالي المجيب الآلي'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'الإعدادات'),
        ],
      ),
    );
  }
}

class HomeDashboardView extends StatelessWidget {
  final List<CurrencyBalance> balances;
  const HomeDashboardView({super.key, required this.balances});

  @override
  Widget build(BuildContext context) {
    final services = [
      {'title': 'التحويلات المالية', 'icon': Icons.swap_horiz, 'screen': TransfersScreen(balances: balances)},
      {'title': 'الشحن والسداد', 'icon': Icons.phone_android, 'screen': const RechargeScreen()},
      {'title': 'المدفوعات', 'icon': Icons.receipt, 'screen': const PaymentsScreen()},
      {'title': 'منصة الذهب والفضة', 'icon': Icons.diamond_outlined, 'screen': const GoldSilverScreen()},
      {'title': 'القروض', 'icon': Icons.account_balance_wallet_outlined, 'screen': const LoansScreen()},
      {'title': 'بنكي', 'icon': Icons.stars_rounded, 'screen': const BankiServicesScreen()},
      {'title': 'الترفيه', 'icon': Icons.sports_esports_outlined, 'screen': const EntertainmentScreen()},
    ];

    return SafeArea(
      child: Column(
        children: [
          const YkbTopHeader(userName: 'محمد علي'),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.only(top: 10, bottom: 20),
              children: [
                BalanceCarousel(balances: balances),
                const Padding(
                  padding: EdgeInsets.fromLTRB(16, 18, 16, 10),
                  child: Text(
                    'الخدمات المالية',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.bold, color: AppColors.textDark),
                  ),
                ),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: services.length,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                    childAspectRatio: 0.95,
                  ),
                  itemBuilder: (context, index) {
                    final item = services[index];
                    return InkWell(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(builder: (_) => item['screen'] as Widget),
                      ),
                      borderRadius: BorderRadius.circular(16),
                      child: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(12),
                              decoration: const BoxDecoration(
                                color: AppColors.lightBlue,
                                shape: BoxShape.circle,
                              ),
                              child: Icon(item['icon'] as IconData, color: AppColors.primaryBlue, size: 26),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              item['title'] as String,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
```[span_8](start_span)[span_8](end_span)

### 7. `lib/screens/transfers/transfers_screen.dart`
```dart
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
```[span_9](start_span)[span_9](end_span)

### 8. `lib/screens/recharge/recharge_screen.dart`
```dart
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
```[span_10](start_span)[span_10](end_span)

### 9. `lib/screens/payments/payments_screen.dart`
```dart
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
```[span_11](start_span)[span_11](end_span)

### 10. `lib/screens/gold_silver/gold_silver_screen.dart`
```dart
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
```[span_12](start_span)[span_12](end_span)

### 11. `lib/screens/loans/loans_screen.dart`
```dart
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
```[span_13](start_span)[span_13](end_span)

### 12. `lib/screens/banki_services/banki_services_screen.dart`
```dart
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
```[span_14](start_span)[span_14](end_span)

### 13. `lib/screens/entertainment/entertainment_screen.dart`
```dart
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
```[span_15](start_span)[span_15](end_span)

### 14. `lib/screens/sali_bot/sali_bot_screen.dart`
```dart
import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class SaliBotScreen extends StatefulWidget {
  const SaliBotScreen({super.key});
  @override
  State<SaliBotScreen> createState() => _SaliBotScreenState();
}

class _SaliBotScreenState extends State<SaliBotScreen> {
  final List> _messages = [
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
```[span_16](start_span)[span_16](end_span)

### 15. `lib/screens/operations/operations_screen.dart`
```dart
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
```[span_17](start_span)[span_17](end_span)

### 16. `lib/screens/settings/settings_screen.dart`
```dart
import 'package:flutter/material.dart';
import '../../core/app_theme.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الإعدادات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Center(
            child: Image.asset('assets/images/ykb_logo.jpg', height: 60),
          ),
          const SizedBox(height: 20),
          ListTile(
            tileColor: AppColors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            leading: const Icon(Icons.lock_outline, color: AppColors.primaryBlue),
            title: const Text('تغيير الرقم السري'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
          ),
          const SizedBox(height: 10),
          ListTile(
            tileColor: AppColors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            leading: const Icon(Icons.fingerprint, color: AppColors.primaryBlue),
            title: const Text('الدخول بالبصمة'),
            trailing: Switch(value: true, onChanged: (_) {}),
          ),
        ],
      ),
    );
  }
}
```[span_18](start_span)[span_18](end_span)

* **طريقة الإنشاء السريعة في GitHub:** افتح المستودع `banki_ykb` ثم اختر **Add file** ثم **Create new file**، واكتب اسم المسار الكامل (مثل `lib/main.dart`) في حقل الاسم، ثم الصق الكود واضغط **Commit changes**[span_19](start_span)[span_19](end_span)[span_20](start_span)[span_20](end_span).
