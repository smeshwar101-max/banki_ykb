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
