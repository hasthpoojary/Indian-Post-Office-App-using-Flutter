import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const IndiaPostApp());

// ═══════════════════ COLORS ═══════════════════
const Color kRed = Color(0xFFCC0000);
const Color kRedDark = Color(0xFF8B0000);
const Color kRedLight = Color(0xFFFFEBEB);
const Color kGold = Color(0xFFB8860B);
const Color kGoldLight = Color(0xFFFFF8E1);
const Color kBg = Color(0xFFF4F4F4);
const Color kGreen = Color(0xFF2E7D32);
const Color kBlue = Color(0xFF1565C0);

// ═══════════════════ USER MODEL ═══════════════════
class AppUser {
  String name;
  String phone;
  DateTime dob;
  String gender; // Male, Female, Other

  AppUser({required this.name, required this.phone, required this.dob, required this.gender});

  int get age {
    final now = DateTime.now();
    int a = now.year - dob.year;
    if (now.month < dob.month || (now.month == dob.month && now.day < dob.day)) a--;
    return a;
  }
}

class UserSession {
  static AppUser? current;
}

// ═══════════════════ ROOT APP ═══════════════════
class IndiaPostApp extends StatefulWidget {
  const IndiaPostApp({super.key});
  @override
  State<IndiaPostApp> createState() => _IndiaPostAppState();
}

class _IndiaPostAppState extends State<IndiaPostApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'India Post',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: kRed),
        scaffoldBackgroundColor: kBg,
        fontFamily: 'Roboto',
        appBarTheme: const AppBarTheme(
          backgroundColor: kRed,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
          titleTextStyle: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700),
          iconTheme: IconThemeData(color: Colors.white),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 2,
          shadowColor: Colors.black12,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
          enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
          focusedBorder: const OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(10)), borderSide: BorderSide(color: kRed, width: 2)),
          contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: kRed,
            foregroundColor: Colors.white,
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            textStyle: const TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            foregroundColor: kRed,
            side: const BorderSide(color: kRed, width: 1.5),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        bottomNavigationBarTheme: const BottomNavigationBarThemeData(
          selectedItemColor: kRed,
          unselectedItemColor: Colors.grey,
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.white,
        ),
      ),
      home: const SplashScreen(),
    );
  }
}

// ═══════════════════ SPLASH SCREEN ═══════════════════
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade, _scale;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200));
    _fade = CurvedAnimation(parent: _ctrl, curve: Curves.easeIn);
    _scale = Tween<double>(begin: 0.7, end: 1.0).animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _ctrl.forward();
    Future.delayed(const Duration(milliseconds: 2200), () {
      if (mounted) Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginPage()));
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [kRedDark, kRed, Color(0xFFE53935)]),
        ),
        child: SafeArea(
          child: Center(
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const PostOfficeLogo(size: 120),
                    const SizedBox(height: 28),
                    const Text('भारतीय डाक', style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700, letterSpacing: 2)),
                    const SizedBox(height: 4),
                    const Text('INDIA POST', style: TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w900, letterSpacing: 5)),
                    const SizedBox(height: 8),
                    Container(width: 60, height: 2, color: Colors.white38),
                    const SizedBox(height: 10),
                    const Text('Insurance & Savings Schemes Advisor', style: TextStyle(color: Colors.white70, fontSize: 13, letterSpacing: 1)),
                    const Text('Department of Posts, Govt. of India', style: TextStyle(color: Colors.white54, fontSize: 11)),
                    const SizedBox(height: 60),
                    const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white60, strokeWidth: 2.5)),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════ LOGO (CustomPainter, no assets needed) ═══════════════════
class PostOfficeLogo extends StatelessWidget {
  final double size;
  const PostOfficeLogo({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 20, spreadRadius: 2)],
      ),
      child: CustomPaint(painter: _LogoPainter()),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final cx = size.width / 2;
    final cy = size.height / 2;

    canvas.drawPath(
      Path()
        ..moveTo(cx - 32, cy - 14)
        ..lineTo(cx + 32, cy - 14)
        ..lineTo(cx + 32, cy + 18)
        ..lineTo(cx - 32, cy + 18)
        ..close(),
      Paint()..color = kRed..style = PaintingStyle.fill,
    );
    canvas.drawPath(
      Path()
        ..moveTo(cx - 32, cy - 14)
        ..lineTo(cx, cy + 6)
        ..lineTo(cx + 32, cy - 14)
        ..close(),
      Paint()..color = kRedDark..style = PaintingStyle.fill,
    );
    final linePaint = Paint()..color = Colors.white38..strokeWidth = 1.5..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(cx - 32, cy + 18), Offset(cx, cy + 2), linePaint);
    canvas.drawLine(Offset(cx + 32, cy + 18), Offset(cx, cy + 2), linePaint);

    final wingPaint = Paint()..color = kGold..style = PaintingStyle.fill;
    canvas.drawPath(
      Path()
        ..moveTo(cx - 32, cy)
        ..lineTo(cx - 52, cy - 18)
        ..lineTo(cx - 48, cy - 8)
        ..lineTo(cx - 60, cy - 4)
        ..lineTo(cx - 50, cy + 2)
        ..lineTo(cx - 32, cy + 8)
        ..close(),
      wingPaint,
    );
    canvas.drawPath(
      Path()
        ..moveTo(cx + 32, cy)
        ..lineTo(cx + 52, cy - 18)
        ..lineTo(cx + 48, cy - 8)
        ..lineTo(cx + 60, cy - 4)
        ..lineTo(cx + 50, cy + 2)
        ..lineTo(cx + 32, cy + 8)
        ..close(),
      wingPaint,
    );

    final starPaint = Paint()..color = kGold..style = PaintingStyle.fill;
    final star = Path();
    for (int i = 0; i < 5; i++) {
      final oa = (i * 2 * pi / 5) - pi / 2;
      final ia = oa + pi / 5;
      final o = Offset(cx + 8 * cos(oa), cy - 30 + 8 * sin(oa));
      final inn = Offset(cx + 3.2 * cos(ia), cy - 30 + 3.2 * sin(ia));
      if (i == 0) star.moveTo(o.dx, o.dy); else star.lineTo(o.dx, o.dy);
      star.lineTo(inn.dx, inn.dy);
    }
    star.close();
    canvas.drawPath(star, starPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// ═══════════════════ LOGIN PAGE (local form, no Firebase) ═══════════════════
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});
  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  DateTime? _dob;
  String _gender = 'Male';
  bool _loading = false;

  @override
  void dispose() {
    _nameCtrl.dispose();
    _phoneCtrl.dispose();
    super.dispose();
  }

  Future<void> _pickDob() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(now.year - 25, now.month, now.day),
      firstDate: DateTime(now.year - 100),
      lastDate: now,
      helpText: 'Select Date of Birth',
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(colorScheme: Theme.of(ctx).colorScheme.copyWith(primary: kRed)),
        child: child!,
      ),
    );
    if (picked != null) setState(() => _dob = picked);
  }

  void _login() {
    if (!_formKey.currentState!.validate()) return;
    if (_dob == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Please select your Date of Birth')));
      return;
    }
    setState(() => _loading = true);
    Future.delayed(const Duration(milliseconds: 700), () {
      UserSession.current = AppUser(name: _nameCtrl.text.trim(), phone: _phoneCtrl.text.trim(), dob: _dob!, gender: _gender);
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const HomeShell()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [kRedDark, kRed])),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 36),
                const PostOfficeLogo(size: 80),
                const SizedBox(height: 14),
                const Text('INDIA POST', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900, letterSpacing: 4)),
                const Text('Insurance & Schemes Advisor', style: TextStyle(color: Colors.white70, fontSize: 12)),
                const SizedBox(height: 24),
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 0),
                  padding: const EdgeInsets.fromLTRB(24, 30, 24, 36),
                  decoration: BoxDecoration(color: kBg, borderRadius: const BorderRadius.vertical(top: Radius.circular(32))),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Text('Welcome!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800, color: kRedDark)),
                        const SizedBox(height: 4),
                        const Text('Tell us about yourself for personalized recommendations', style: TextStyle(fontSize: 13, color: Colors.grey)),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _nameCtrl,
                          textCapitalization: TextCapitalization.words,
                          decoration: const InputDecoration(labelText: 'Full Name', prefixIcon: Icon(Icons.person_outline, color: kRed)),
                          validator: (v) => (v?.trim().isEmpty ?? true) ? 'Enter your name' : null,
                        ),
                        const SizedBox(height: 14),
                        TextFormField(
                          controller: _phoneCtrl,
                          keyboardType: TextInputType.phone,
                          maxLength: 10,
                          decoration: const InputDecoration(labelText: 'Mobile Number', prefixText: '+91  ', prefixIcon: Icon(Icons.phone_outlined, color: kRed), counterText: ''),
                          validator: (v) {
                            if (v == null || v.trim().length != 10) return 'Enter valid 10-digit number';
                            if (int.tryParse(v.trim()) == null) return 'Numbers only';
                            return null;
                          },
                        ),
                        const SizedBox(height: 14),
                        InkWell(
                          onTap: _pickDob,
                          borderRadius: BorderRadius.circular(10),
                          child: InputDecorator(
                            decoration: const InputDecoration(labelText: 'Date of Birth', prefixIcon: Icon(Icons.cake_outlined, color: kRed)),
                            child: Text(
                              _dob == null ? 'Tap to select' : '${_dob!.day.toString().padLeft(2, '0')}/${_dob!.month.toString().padLeft(2, '0')}/${_dob!.year}',
                              style: TextStyle(fontSize: 15, color: _dob == null ? Colors.grey.shade500 : Colors.black87),
                            ),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Text('Gender', style: TextStyle(fontSize: 12, color: Colors.grey.shade700, fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        Row(
                          children: ['Male', 'Female', 'Other'].map((g) {
                            final selected = _gender == g;
                            return Expanded(
                              child: Padding(
                                padding: const EdgeInsets.only(right: 8),
                                child: GestureDetector(
                                  onTap: () => setState(() => _gender = g),
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(vertical: 12),
                                    decoration: BoxDecoration(
                                      color: selected ? kRed : Colors.white,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(color: selected ? kRed : Colors.grey.shade300),
                                    ),
                                    child: Text(g, textAlign: TextAlign.center, style: TextStyle(color: selected ? Colors.white : Colors.black87, fontWeight: FontWeight.w600, fontSize: 13)),
                                  ),
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 26),
                        ElevatedButton(
                          onPressed: _loading ? null : _login,
                          style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 52)),
                          child: _loading
                              ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                              : const Text('CONTINUE'),
                        ),
                        const SizedBox(height: 12),
                        Text('Your details are used only to recommend suitable schemes', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: Colors.grey.shade500)),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════ SCHEME / INSURANCE MODEL ═══════════════════
class SchemeItem {
  final String name;
  final String category; // Savings, Insurance, Pension, Girl Child, Senior Citizen
  final String description;
  final String interestOrBenefit;
  final String minAge;
  final String tenure;
  final String minInvestment;
  final IconData icon;
  final Color color;
  final int minAgeVal;
  final int maxAgeVal;
  final String genderEligible; // 'All', 'Female', 'Male'

  const SchemeItem({
    required this.name,
    required this.category,
    required this.description,
    required this.interestOrBenefit,
    required this.minAge,
    required this.tenure,
    required this.minInvestment,
    required this.icon,
    required this.color,
    required this.minAgeVal,
    required this.maxAgeVal,
    required this.genderEligible,
  });

  bool isEligible(int age, String gender) {
    final ageOk = age >= minAgeVal && age <= maxAgeVal;
    final genderOk = genderEligible == 'All' || genderEligible == gender;
    return ageOk && genderOk;
  }
}

// ═══════════════════ FULL SCHEME DATABASE ═══════════════════
const List<SchemeItem> kAllSchemes = [
  SchemeItem(
    name: 'Sukanya Samriddhi Yojana (SSY)',
    category: 'Girl Child',
    description: 'Government\'s flagship scheme for the girl child. Deposits for 15 years, matures at 21 years. Highest interest among small savings. Partial withdrawal allowed after age 18 for education.',
    interestOrBenefit: '8.2% p.a. (compounded annually)',
    minAge: 'Below 10 years',
    tenure: '21 years from opening',
    minInvestment: '₹250/year, Max ₹1.5 lakh/year',
    icon: Icons.child_care,
    color: Color(0xFF00695C),
    minAgeVal: 0,
    maxAgeVal: 10,
    genderEligible: 'Female',
  ),
  SchemeItem(
    name: 'Senior Citizen Savings Scheme (SCSS)',
    category: 'Senior Citizen',
    description: 'Highest safe interest rate exclusively for senior citizens. Quarterly interest payout. 5-year term with 3-year extension option. Ideal for steady post-retirement income.',
    interestOrBenefit: '8.2% p.a. (quarterly payout)',
    minAge: '60+ years (55+ for retirees)',
    tenure: '5 years + 3 year extension',
    minInvestment: '₹1,000, Max ₹30 lakh',
    icon: Icons.elderly,
    color: Color(0xFF6A1B9A),
    minAgeVal: 55,
    maxAgeVal: 120,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'Public Provident Fund (PPF)',
    category: 'Savings',
    description: '15-year tax-free long-term investment. Extendable in blocks of 5 years. Loan facility from year 3. Completely tax-free returns (EEE status) — ideal for retirement and long-term wealth building.',
    interestOrBenefit: '7.1% p.a. (tax-free, compounded annually)',
    minAge: '18+ years (minors via guardian)',
    tenure: '15 years (extendable)',
    minInvestment: '₹500/year, Max ₹1.5 lakh/year',
    icon: Icons.savings,
    color: Color(0xFF2E7D32),
    minAgeVal: 0,
    maxAgeVal: 120,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'National Savings Certificate (NSC)',
    category: 'Savings',
    description: 'Safe 5-year tax-saving fixed deposit. Compounding interest reinvested annually qualifies for tax deduction. Can be pledged for bank loans. Great for first-time investors.',
    interestOrBenefit: '7.7% p.a. (compounded annually)',
    minAge: '18+ years',
    tenure: '5 years',
    minInvestment: '₹1,000, no maximum',
    icon: Icons.receipt_long,
    color: Color(0xFF1565C0),
    minAgeVal: 18,
    maxAgeVal: 120,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'Kisan Vikas Patra (KVP)',
    category: 'Savings',
    description: 'Doubles your investment in 115 months. Simple, transparent, transferable. No income limit. Suitable for medium-term wealth doubling goals without market risk.',
    interestOrBenefit: '7.5% p.a. (doubles in 115 months)',
    minAge: '18+ years',
    tenure: '115 months',
    minInvestment: '₹1,000, no maximum',
    icon: Icons.trending_up,
    color: Color(0xFFE65100),
    minAgeVal: 18,
    maxAgeVal: 120,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'Recurring Deposit (RD)',
    category: 'Savings',
    description: 'Build a habit of monthly saving over 5 years. Flexible deposit amount. Loan available after 1 year. Good starter scheme for young earners and students.',
    interestOrBenefit: '6.7% p.a. (quarterly compounding)',
    minAge: '10+ years',
    tenure: '5 years',
    minInvestment: '₹100/month, no maximum',
    icon: Icons.calendar_month,
    color: Color(0xFF00838F),
    minAgeVal: 10,
    maxAgeVal: 120,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'Monthly Income Scheme (MIS)',
    category: 'Senior Citizen',
    description: 'Fixed 5-year scheme with guaranteed monthly income, paid directly to your savings account. Excellent for retirees needing predictable monthly cash flow.',
    interestOrBenefit: '7.4% p.a. (monthly payout)',
    minAge: '18+ years',
    tenure: '5 years',
    minInvestment: '₹1,000, Max ₹9 lakh (single)',
    icon: Icons.account_balance_wallet,
    color: Color(0xFF4E342E),
    minAgeVal: 45,
    maxAgeVal: 120,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'PM Jeevan Jyoti Bima Yojana (PMJJBY)',
    category: 'Insurance',
    description: 'Affordable term life insurance: ₹2 lakh cover for death due to any reason. Premium auto-debited yearly from your bank/post office account. Best basic life cover for working-age adults.',
    interestOrBenefit: '₹2 lakh life cover @ ₹436/year',
    minAge: '18 - 50 years',
    tenure: 'Renewable annually',
    minInvestment: '₹436/year premium',
    icon: Icons.health_and_safety,
    color: Color(0xFFB71C1C),
    minAgeVal: 18,
    maxAgeVal: 50,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'PM Suraksha Bima Yojana (PMSBY)',
    category: 'Insurance',
    description: 'Ultra-low cost accident insurance: ₹2 lakh for accidental death/total disability, ₹1 lakh for partial disability. Just ₹20/year — the cheapest protection available for active working adults.',
    interestOrBenefit: '₹2 lakh accident cover @ ₹20/year',
    minAge: '18 - 70 years',
    tenure: 'Renewable annually',
    minInvestment: '₹20/year premium',
    icon: Icons.shield_outlined,
    color: Color(0xFFD84315),
    minAgeVal: 18,
    maxAgeVal: 70,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'PLI Suraksha (Whole Life)',
    category: 'Insurance',
    description: 'Whole-life insurance for government/PSU employees. Pays sum assured plus bonus at age 80 or earlier on death. India\'s oldest life insurer since 1884, fully government-backed.',
    interestOrBenefit: 'Bonus ₹52-76 per ₹1,000 sum assured/year',
    minAge: '19 - 55 years',
    tenure: 'Whole life',
    minInvestment: 'Min cover ₹20,000, Max ₹50 lakh',
    icon: Icons.verified_user,
    color: Color(0xFF880E4F),
    minAgeVal: 19,
    maxAgeVal: 55,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'RPLI Gram Suraksha (Rural)',
    category: 'Insurance',
    description: 'Whole life insurance designed for rural India at the lowest premiums. Pays sum assured plus bonus at age 80 or on death. Built for farmers, artisans, and rural workers.',
    interestOrBenefit: 'Bonus ₹48-60 per ₹1,000 sum assured/year',
    minAge: '19 - 45 years',
    tenure: 'Whole life',
    minInvestment: 'Min cover ₹10,000, Max ₹10 lakh',
    icon: Icons.agriculture,
    color: Color(0xFF558B2F),
    minAgeVal: 19,
    maxAgeVal: 45,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'Atal Pension Yojana (APY)',
    category: 'Pension',
    description: 'Guaranteed monthly pension of ₹1,000-₹5,000 starting at age 60. Contribution depends on your age and desired pension. Best started early for low monthly contributions.',
    interestOrBenefit: 'Guaranteed pension ₹1,000-₹5,000/month from age 60',
    minAge: '18 - 40 years',
    tenure: 'Until age 60',
    minInvestment: '₹42-₹1,454/month depending on age',
    icon: Icons.account_balance,
    color: Color(0xFF37474F),
    minAgeVal: 18,
    maxAgeVal: 40,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'Mahila Samman Savings Certificate',
    category: 'Savings',
    description: 'Special 2-year savings certificate exclusively for women and girls. One-time deposit with partial withdrawal (up to 40%) allowed after 1 year. A safe, government-backed start to financial independence.',
    interestOrBenefit: '7.5% p.a. (compounded quarterly)',
    minAge: 'Any age',
    tenure: '2 years',
    minInvestment: '₹1,000, Max ₹2 lakh',
    icon: Icons.diversity_1,
    color: Color(0xFFAD1457),
    minAgeVal: 0,
    maxAgeVal: 120,
    genderEligible: 'Female',
  ),
  SchemeItem(
    name: 'Post Office Savings Account (POSA)',
    category: 'Savings',
    description: 'Basic everyday savings account available at any post office. Free debit card and cheque book. Suitable for everyone as a foundational banking relationship with India Post.',
    interestOrBenefit: '4.0% p.a.',
    minAge: '10+ years',
    tenure: 'No fixed tenure',
    minInvestment: 'Zero balance (rural), ₹500 (urban)',
    icon: Icons.account_balance_wallet_outlined,
    color: Color(0xFF455A64),
    minAgeVal: 10,
    maxAgeVal: 120,
    genderEligible: 'All',
  ),
  SchemeItem(
    name: 'National Pension System (NPS)',
    category: 'Pension',
    description: 'Market-linked retirement savings. Withdraw 60% tax-free at retirement, use 40% for monthly annuity pension. Flexible, portable, and offers additional tax deduction beyond standard limits.',
    interestOrBenefit: 'Market-linked returns + extra ₹50,000 tax deduction',
    minAge: '18 - 70 years',
    tenure: 'Until retirement',
    minInvestment: '₹500/transaction, ₹1,000/year minimum',
    icon: Icons.show_chart,
    color: Color(0xFF0277BD),
    minAgeVal: 18,
    maxAgeVal: 70,
    genderEligible: 'All',
  ),
];

// recommendation engine
List<SchemeItem> getRecommended(int age, String gender) {
  final eligible = kAllSchemes.where((s) => s.isEligible(age, gender)).toList();
  eligible.sort((a, b) {
    // prioritize tighter age-fit and gender-specific schemes first
    final aSpecific = a.genderEligible != 'All' ? 0 : 1;
    final bSpecific = b.genderEligible != 'All' ? 0 : 1;
    if (aSpecific != bSpecific) return aSpecific - bSpecific;
    return 0;
  });
  return eligible;
}

// ═══════════════════ HOME SHELL ═══════════════════
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _idx = 0;

  @override
  Widget build(BuildContext context) {
    final pages = const [DashboardPage(), FilterPage(), CalculatorPage(), ProfilePage()];
    return Scaffold(
      body: IndexedStack(index: _idx, children: pages),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _idx,
        onTap: (i) => setState(() => _idx = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), activeIcon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.filter_alt_outlined), activeIcon: Icon(Icons.filter_alt), label: 'Explore'),
          BottomNavigationBarItem(icon: Icon(Icons.calculate_outlined), activeIcon: Icon(Icons.calculate), label: 'Calculator'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}

// ═══════════════════ DASHBOARD ═══════════════════
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserSession.current!;
    final recommended = getRecommended(user.age, user.gender);

    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('नमस्ते 🙏', style: TextStyle(fontSize: 12, color: Colors.white70)),
            Text(user.name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
          ],
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              margin: const EdgeInsets.all(14),
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: const LinearGradient(colors: [kRedDark, kRed]),
                borderRadius: BorderRadius.circular(16),
                boxShadow: [BoxShadow(color: kRed.withOpacity(0.3), blurRadius: 10, offset: const Offset(0, 4))],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 26,
                    backgroundColor: Colors.white,
                    child: Text(user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w900, color: kRed)),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Age ${user.age} • ${user.gender}', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                        const SizedBox(height: 2),
                        Text('${recommended.length} schemes matched for you', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SectionLabel(label: 'RECOMMENDED FOR YOU'),
            if (recommended.isEmpty)
              const Padding(padding: EdgeInsets.all(20), child: Text('No specific matches — explore all schemes in the Explore tab.'))
            else
              ...recommended.map((s) => Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                    child: SchemeCard(scheme: s, highlight: true),
                  )),
            const SizedBox(height: 10),
            const SectionLabel(label: 'BROWSE BY CATEGORY'),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.2,
                children: [
                  _CategoryTile('Savings', Icons.savings, kGreen, () => _goFilter(context, 'Savings')),
                  _CategoryTile('Insurance', Icons.health_and_safety, const Color(0xFFB71C1C), () => _goFilter(context, 'Insurance')),
                  _CategoryTile('Pension', Icons.account_balance, const Color(0xFF37474F), () => _goFilter(context, 'Pension')),
                  _CategoryTile('Girl Child', Icons.child_care, const Color(0xFF00695C), () => _goFilter(context, 'Girl Child')),
                  _CategoryTile('Senior Citizen', Icons.elderly, const Color(0xFF6A1B9A), () => _goFilter(context, 'Senior Citizen')),
                  _CategoryTile('All Schemes', Icons.apps, kBlue, () => _goFilter(context, 'All')),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  void _goFilter(BuildContext context, String category) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => FilterPage(initialCategory: category)));
  }
}

class _CategoryTile extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;
  const _CategoryTile(this.label, this.icon, this.color, this.onTap);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        decoration: BoxDecoration(color: color.withOpacity(0.08), borderRadius: BorderRadius.circular(12), border: Border.all(color: color.withOpacity(0.25))),
        child: Row(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(width: 10),
            Expanded(child: Text(label, style: TextStyle(color: color, fontWeight: FontWeight.w700, fontSize: 13))),
          ],
        ),
      ),
    );
  }
}

class SectionLabel extends StatelessWidget {
  final String label;
  const SectionLabel({super.key, required this.label});
  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
        child: Row(children: [
          Container(width: 3, height: 16, color: kRed, margin: const EdgeInsets.only(right: 8)),
          Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w800, color: Colors.grey.shade700, letterSpacing: 0.8)),
        ]),
      );
}

// ═══════════════════ SCHEME CARD ═══════════════════
class SchemeCard extends StatefulWidget {
  final SchemeItem scheme;
  final bool highlight;
  const SchemeCard({super.key, required this.scheme, this.highlight = false});

  @override
  State<SchemeCard> createState() => _SchemeCardState();
}

class _SchemeCardState extends State<SchemeCard> {
  bool _open = false;

  @override
  Widget build(BuildContext context) {
    final s = widget.scheme;
    return Card(
      elevation: widget.highlight ? 3 : 1,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: widget.highlight ? BorderSide(color: s.color.withOpacity(0.4), width: 1.4) : BorderSide.none,
      ),
      child: Column(
        children: [
          InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => setState(() => _open = !_open),
            child: Padding(
              padding: const EdgeInsets.all(14),
              child: Row(
                children: [
                  CircleAvatar(backgroundColor: s.color.withOpacity(0.12), radius: 22, child: Icon(s.icon, color: s.color, size: 22)),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(s.name, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
                        const SizedBox(height: 2),
                        Text(s.category, style: TextStyle(fontSize: 11, color: s.color, fontWeight: FontWeight.w700)),
                      ],
                    ),
                  ),
                  Icon(_open ? Icons.expand_less : Icons.expand_more, color: Colors.grey),
                ],
              ),
            ),
          ),
          if (_open)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 0, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(height: 1),
                  const SizedBox(height: 10),
                  Text(s.description, style: const TextStyle(fontSize: 13, height: 1.5)),
                  const SizedBox(height: 12),
                  _InfoRow(Icons.percent, 'Interest / Benefit', s.interestOrBenefit, kGold),
                  const SizedBox(height: 8),
                  _InfoRow(Icons.person_outline, 'Eligible Age', s.minAge, kBlue),
                  const SizedBox(height: 8),
                  _InfoRow(Icons.schedule, 'Tenure', s.tenure, kGreen),
                  const SizedBox(height: 8),
                  _InfoRow(Icons.currency_rupee, 'Investment', s.minInvestment, Colors.deepOrange),
                  const SizedBox(height: 14),
                  ElevatedButton.icon(
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => ApplyPage(s))),
                    icon: const Icon(Icons.send, size: 16),
                    label: const Text('Apply Now'),
                    style: ElevatedButton.styleFrom(backgroundColor: s.color, minimumSize: const Size(double.infinity, 44)),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}

class _InfoRow extends StatelessWidget {
  final IconData icon;
  final String label, value;
  final Color color;
  const _InfoRow(this.icon, this.label, this.value, this.color);

  @override
  Widget build(BuildContext context) {
    return Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(icon, size: 15, color: color),
      const SizedBox(width: 8),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: TextStyle(fontSize: 10, color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
            Text(value, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, height: 1.4)),
          ],
        ),
      ),
    ]);
  }
}

// ═══════════════════ FILTER / EXPLORE PAGE ═══════════════════
class FilterPage extends StatefulWidget {
  final String? initialCategory;
  const FilterPage({super.key, this.initialCategory});

  @override
  State<FilterPage> createState() => _FilterPageState();
}

class _FilterPageState extends State<FilterPage> {
  String _category = 'All';
  String _genderFilter = 'All';
  RangeValues _ageRange = const RangeValues(0, 100);
  String _search = '';
  bool _useMyProfile = false;

  static const _categories = ['All', 'Savings', 'Insurance', 'Pension', 'Girl Child', 'Senior Citizen'];

  @override
  void initState() {
    super.initState();
    if (widget.initialCategory != null) _category = widget.initialCategory!;
  }

  List<SchemeItem> get _filtered {
    return kAllSchemes.where((s) {
      if (_category != 'All' && s.category != _category) return false;
      if (_search.isNotEmpty && !s.name.toLowerCase().contains(_search.toLowerCase())) return false;
      if (_useMyProfile) {
        final user = UserSession.current!;
        return s.isEligible(user.age, user.gender);
      }
      if (_genderFilter != 'All' && s.genderEligible != 'All' && s.genderEligible != _genderFilter) return false;
      // age range overlap check
      if (s.maxAgeVal < _ageRange.start || s.minAgeVal > _ageRange.end) return false;
      return true;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final results = _filtered;
    return Scaffold(
      appBar: AppBar(title: const Text('Explore Schemes')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (v) => setState(() => _search = v),
              decoration: InputDecoration(
                hintText: 'Search schemes...',
                prefixIcon: const Icon(Icons.search, color: kRed),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: const BorderSide(color: Color(0xFFE0E0E0))),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: SizedBox(
              height: 36,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: _categories.map((c) {
                  final selected = _category == c;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(c, style: TextStyle(fontSize: 12, color: selected ? Colors.white : Colors.black87)),
                      selected: selected,
                      selectedColor: kRed,
                      backgroundColor: Colors.white,
                      onSelected: (_) => setState(() => _category = c),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Card(
            margin: const EdgeInsets.symmetric(horizontal: 12),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(child: Text('Match my profile (Age ${UserSession.current!.age}, ${UserSession.current!.gender})', style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600))),
                      Switch(value: _useMyProfile, activeColor: kRed, onChanged: (v) => setState(() => _useMyProfile = v)),
                    ],
                  ),
                  if (!_useMyProfile) ...[
                    const SizedBox(height: 6),
                    Text('Gender', style: TextStyle(fontSize: 11, color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
                    Wrap(
                      spacing: 8,
                      children: ['All', 'Male', 'Female'].map((g) {
                        final selected = _genderFilter == g;
                        return ChoiceChip(
                          label: Text(g, style: TextStyle(fontSize: 12, color: selected ? Colors.white : Colors.black87)),
                          selected: selected,
                          selectedColor: kBlue,
                          onSelected: (_) => setState(() => _genderFilter = g),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 6),
                    Text('Age range: ${_ageRange.start.round()} - ${_ageRange.end.round()}', style: TextStyle(fontSize: 11, color: Colors.grey.shade600, fontWeight: FontWeight.w600)),
                    RangeSlider(
                      values: _ageRange,
                      min: 0,
                      max: 100,
                      divisions: 20,
                      activeColor: kRed,
                      labels: RangeLabels('${_ageRange.start.round()}', '${_ageRange.end.round()}'),
                      onChanged: (v) => setState(() => _ageRange = v),
                    ),
                  ],
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(alignment: Alignment.centerLeft, child: Text('${results.length} schemes found', style: TextStyle(fontSize: 12, color: Colors.grey.shade600, fontWeight: FontWeight.w600))),
          ),
          Expanded(
            child: results.isEmpty
                ? Center(child: Text('No schemes match these filters', style: TextStyle(color: Colors.grey.shade500)))
                : ListView.builder(
                    padding: const EdgeInsets.all(12),
                    itemCount: results.length,
                    itemBuilder: (_, i) => Padding(padding: const EdgeInsets.only(bottom: 10), child: SchemeCard(scheme: results[i])),
                  ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════ APPLY PAGE ═══════════════════
class ApplyPage extends StatefulWidget {
  final SchemeItem scheme;
  const ApplyPage(this.scheme, {super.key});

  @override
  State<ApplyPage> createState() => _ApplyPageState();
}

class _ApplyPageState extends State<ApplyPage> {
  final _formKey = GlobalKey<FormState>();
  final _addrCtrl = TextEditingController();
  final _aadCtrl = TextEditingController();
  final _amtCtrl = TextEditingController();
  bool _loading = false;
  bool _submitted = false;
  String _refNo = '';

  @override
  void dispose() {
    _addrCtrl.dispose();
    _aadCtrl.dispose();
    _amtCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);
    await Future.delayed(const Duration(milliseconds: 900));
    _refNo = 'APP${DateTime.now().millisecondsSinceEpoch % 9999999}';
    setState(() {
      _loading = false;
      _submitted = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final user = UserSession.current!;
    return Scaffold(
      appBar: AppBar(title: Text(widget.scheme.name, overflow: TextOverflow.ellipsis)),
      body: _submitted ? _success() : _form(user),
    );
  }

  Widget _form(AppUser user) => Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text('Application Form', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            Text(widget.scheme.name, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
            const SizedBox(height: 20),
            Card(
              color: kRedLight,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Applicant: ${user.name}', style: const TextStyle(fontWeight: FontWeight.w700)),
                    Text('Phone: +91 ${user.phone}', style: const TextStyle(fontSize: 13)),
                    Text('Age: ${user.age} • Gender: ${user.gender}', style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 18),
            TextFormField(
              controller: _addrCtrl,
              maxLines: 3,
              decoration: const InputDecoration(labelText: 'Full Address with PIN Code *', prefixIcon: Icon(Icons.home), alignLabelWithHint: true),
              validator: (v) => (v?.trim().isEmpty ?? true) ? 'Required' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _aadCtrl,
              keyboardType: TextInputType.number,
              maxLength: 12,
              decoration: const InputDecoration(labelText: 'Aadhaar Number (12 digits) *', prefixIcon: Icon(Icons.fingerprint), counterText: ''),
              validator: (v) => (v?.trim().length ?? 0) != 12 ? 'Enter valid 12-digit Aadhaar' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _amtCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Investment / Premium Amount (₹) *', prefixIcon: Icon(Icons.currency_rupee)),
              validator: (v) => (v?.trim().isEmpty ?? true) ? 'Required' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _loading ? null : _submit,
              style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 52), backgroundColor: widget.scheme.color),
              child: _loading
                  ? const SizedBox(width: 22, height: 22, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2.5))
                  : const Text('SUBMIT APPLICATION'),
            ),
          ],
        ),
      );

  Widget _success() => Center(
        child: Padding(
          padding: const EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.check_circle, color: Colors.green, size: 90),
              const SizedBox(height: 20),
              const Text('Application Submitted!', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              const SizedBox(height: 10),
              const Text('Reference Number:'),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(color: kRedLight, borderRadius: BorderRadius.circular(12), border: Border.all(color: kRed.withOpacity(0.3))),
                child: Text(_refNo, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 20, color: kRed)),
              ),
              const SizedBox(height: 10),
              Text('Scheme: ${widget.scheme.name}', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey.shade600, fontSize: 13)),
              const SizedBox(height: 24),
              ElevatedButton(onPressed: () => Navigator.popUntil(context, (r) => r.isFirst), child: const Text('Back to Home')),
            ],
          ),
        ),
      );
}

// ═══════════════════ CALCULATOR PAGE ═══════════════════
class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});
  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _scheme = 'PPF';
  final _amtCtrl = TextEditingController();
  String _result = '';
  bool _show = false;

  final _schemes = const {
    'PPF': {'rate': 7.1, 'tenure': 15, 'desc': 'Public Provident Fund'},
    'NSC': {'rate': 7.7, 'tenure': 5, 'desc': 'National Savings Certificate'},
    'KVP': {'rate': 7.5, 'tenure': -1, 'desc': 'Kisan Vikas Patra (doubles)'},
    'SCSS': {'rate': 8.2, 'tenure': 5, 'desc': 'Senior Citizen Savings Scheme'},
    'SSY': {'rate': 8.2, 'tenure': 21, 'desc': 'Sukanya Samriddhi Yojana'},
    'NSC5': {'rate': 7.5, 'tenure': 5, 'desc': 'Mahila Samman (quarterly)'},
  };

  String _fmt(double v) {
    if (v >= 10000000) return '${(v / 10000000).toStringAsFixed(2)} Cr';
    if (v >= 100000) return '${(v / 100000).toStringAsFixed(2)} Lakh';
    if (v >= 1000) return '${(v / 1000).toStringAsFixed(2)} K';
    return v.toStringAsFixed(0);
  }

  void _calc() {
    final amt = double.tryParse(_amtCtrl.text.replaceAll(',', ''));
    if (amt == null || amt <= 0) {
      setState(() {
        _result = 'Enter a valid amount';
        _show = false;
      });
      return;
    }
    final s = _schemes[_scheme]!;
    final rate = (s['rate'] as num).toDouble();
    final tenure = s['tenure'] as int;
    final desc = s['desc'] as String;
    double maturity, interest;

    if (_scheme == 'KVP') {
      maturity = amt * 2;
      interest = maturity - amt;
    } else {
      maturity = amt * pow(1 + rate / 100, tenure);
      interest = maturity - amt;
    }

    setState(() {
      _result = '$desc\n\n'
          'Investment:       ₹${_fmt(amt)}\n'
          'Interest Earned: ₹${_fmt(interest)}\n'
          '─────────────────────────\n'
          'Maturity Value:  ₹${_fmt(maturity)}\n\n'
          'Rate: $rate% p.a.';
      _show = true;
    });
  }

  @override
  void dispose() {
    _amtCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Savings Calculator')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Icon(Icons.calculate, size: 56, color: kGold),
            const Text('Maturity Calculator', textAlign: TextAlign.center, style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800)),
            const Text('Estimate your scheme returns', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 20),
            DropdownButtonFormField<String>(
              value: _scheme,
              decoration: const InputDecoration(labelText: 'Select Scheme', prefixIcon: Icon(Icons.account_balance)),
              items: _schemes.entries.map((e) => DropdownMenuItem(value: e.key, child: Text('${e.key} - ${e.value['desc']}', overflow: TextOverflow.ellipsis))).toList(),
              onChanged: (v) => setState(() => _scheme = v!),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: _amtCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Investment Amount (₹)', prefixIcon: Icon(Icons.currency_rupee)),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(onPressed: _calc, icon: const Icon(Icons.calculate), label: const Text('CALCULATE MATURITY'), style: ElevatedButton.styleFrom(minimumSize: const Size(double.infinity, 52))),
            const SizedBox(height: 16),
            if (_show)
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: kGoldLight, borderRadius: BorderRadius.circular(12), border: Border.all(color: kGold.withOpacity(0.4))),
                child: Text(_result, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, height: 1.8, fontFamily: 'monospace')),
              ),
          ],
        ),
      ),
    );
  }
}

// ═══════════════════ PROFILE PAGE ═══════════════════
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    final user = UserSession.current!;
    return Scaffold(
      appBar: AppBar(title: const Text('My Profile')),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 30),
              decoration: const BoxDecoration(gradient: LinearGradient(colors: [kRedDark, kRed])),
              child: Column(
                children: [
                  CircleAvatar(radius: 42, backgroundColor: Colors.white, child: Text(user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.w900, color: kRed))),
                  const SizedBox(height: 12),
                  Text(user.name, style: const TextStyle(color: Colors.white, fontSize: 17, fontWeight: FontWeight.w700)),
                  Text('+91 ${user.phone}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                children: [
                  Card(
                    child: Column(
                      children: [
                        ListTile(leading: const Icon(Icons.cake_outlined, color: kRed), title: const Text('Date of Birth'), trailing: Text('${user.dob.day.toString().padLeft(2, '0')}/${user.dob.month.toString().padLeft(2, '0')}/${user.dob.year}')),
                        const Divider(height: 1, indent: 56),
                        ListTile(leading: const Icon(Icons.cake, color: kRed), title: const Text('Age'), trailing: Text('${user.age} years')),
                        const Divider(height: 1, indent: 56),
                        ListTile(leading: const Icon(Icons.wc, color: kRed), title: const Text('Gender'), trailing: Text(user.gender)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    child: Column(children: [
                      ListTile(leading: const Icon(Icons.phone_outlined, color: kRed), title: const Text('Helpline: 1800-266-6868')),
                      const Divider(height: 1, indent: 56),
                      ListTile(leading: const Icon(Icons.language_outlined, color: kRed), title: const Text('indiapost.gov.in')),
                    ]),
                  ),
                  const SizedBox(height: 20),
                  OutlinedButton.icon(
                    onPressed: () {
                      UserSession.current = null;
                      Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (_) => const LoginPage()), (r) => false);
                    },
                    icon: const Icon(Icons.logout),
                    label: const Text('LOGOUT'),
                    style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 50)),
                  ),
                  const SizedBox(height: 10),
                  Text('India Post — Dept. of Posts, Govt. of India\nEstablished: 1 October 1854', style: TextStyle(fontSize: 11, color: Colors.grey.shade500), textAlign: TextAlign.center),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
