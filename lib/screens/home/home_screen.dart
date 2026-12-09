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
