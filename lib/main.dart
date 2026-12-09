import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const BankiWalletApp());
}

class BankiWalletApp extends StatelessWidget {
  const BankiWalletApp({super.key});

  @override
  Widget build(BuildContext context) {
    final baseTheme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: const Color(0xFF0066B2),
        brightness: Brightness.light,
      ),
    );

    return MaterialApp(
      title: 'محفظة بنكي (YKB)',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [
        Locale('ar'),
        Locale('en'),
      ],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: baseTheme.copyWith(
        textTheme: GoogleFonts.cairoTextTheme(baseTheme.textTheme),
      ),
      home: const BankiHomeScreen(),
    );
  }
}

class BankiHomeScreen extends StatefulWidget {
  const BankiHomeScreen({super.key});

  @override
  State<BankiHomeScreen> createState() => _BankiHomeScreenState();
}

class _BankiHomeScreenState extends State<BankiHomeScreen> {
  bool _hideBalance = false;
  final List<Map<String, dynamic>> _messages = [];

  String _formatAmount(double amount) {
    final formatter = NumberFormat('#,##0.00', 'en_US');
    return '${formatter.format(amount)} ر.ي';
  }

  @override
  Widget build(BuildContext context) {
    const double balance = 125000.00;

    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(
                  'assets/images/ykb_logo.jpg',
                  width: 36,
                  height: 36,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return const Icon(Icons.account_balance_wallet);
                  },
                ),
              ),
              const SizedBox(width: 10),
              const Text('محفظة بنكي (YKB)'),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  _hideBalance = !_hideBalance;
                });
              },
              icon: Icon(
                _hideBalance ? Icons.visibility : Icons.visibility_off,
              ),
              tooltip: 'إخفاء أو إظهار الرصيد',
            ),
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'الرصيد المتاح',
                        style: TextStyle(fontSize: 15),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _hideBalance ? '••••••••' : _formatAmount(balance),
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'الإشعارات غير المقروءة: ${_messages.length}',
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
