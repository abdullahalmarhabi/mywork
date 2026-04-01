import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isRtl = false;

  void _toggleDirection() {
    setState(() {
      _isRtl = !_isRtl;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: _isRtl ? 'مشروع تجريبي' : 'Demo Project',
      locale: _isRtl ? const Locale('ar') : const Locale('en'),
      supportedLocales: const [Locale('ar'), Locale('en')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
      ),
      builder: (context, child) {
        return Directionality(
          textDirection: _isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: child ?? const SizedBox.shrink(),
        );
      },
      home: LoginPage(onToggleDirection: _toggleDirection),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, required this.onToggleDirection});

  final VoidCallback onToggleDirection;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _login() {
    if (_formKey.currentState!.validate()) {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(
          builder: (_) => HomePage(
            email: _emailController.text.trim(),
            onToggleDirection: widget.onToggleDirection,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Align(
                    alignment: AlignmentDirectional.centerEnd,
                    child: OutlinedButton.icon(
                      onPressed: widget.onToggleDirection,
                      icon: const Icon(Icons.swap_horiz),
                      label: Text(isArabic ? 'EN' : 'AR'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Icon(Icons.lock_outline, size: 72, color: Colors.teal),
                  const SizedBox(height: 16),
                  Text(
                    isArabic ? 'تسجيل الدخول' : 'Login',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isArabic
                        ? 'أدخل بياناتك للمتابعة'
                        : 'Enter your details to continue',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 28),
                  TextFormField(
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: isArabic ? 'البريد الإلكتروني' : 'Email',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.email_outlined),
                    ),
                    validator: (value) {
                      final email = value?.trim() ?? '';
                      if (email.isEmpty) {
                        return isArabic
                            ? 'الرجاء إدخال البريد الإلكتروني'
                            : 'Please enter your email';
                      }
                      if (!email.contains('@')) {
                        return isArabic
                            ? 'صيغة البريد الإلكتروني غير صحيحة'
                            : 'Invalid email format';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: isArabic ? 'كلمة المرور' : 'Password',
                      border: const OutlineInputBorder(),
                      prefixIcon: const Icon(Icons.lock_outline),
                    ),
                    validator: (value) {
                      final password = value ?? '';
                      if (password.isEmpty) {
                        return isArabic
                            ? 'الرجاء إدخال كلمة المرور'
                            : 'Please enter your password';
                      }
                      if (password.length < 6) {
                        return isArabic
                            ? 'كلمة المرور يجب أن تكون 6 أحرف على الأقل'
                            : 'Password must be at least 6 characters';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    height: 50,
                    child: ElevatedButton(
                      onPressed: _login,
                      child: Text(isArabic ? 'دخول' : 'Sign In'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () {
                      Navigator.of(context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => HomePage(
                            email: isArabic ? 'زائر' : 'Guest',
                            onToggleDirection: widget.onToggleDirection,
                          ),
                        ),
                      );
                    },
                    child: Text(
                      isArabic ? 'العودة إلى الرئيسية' : 'Back to Home',
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.email,
    required this.onToggleDirection,
  });

  final String email;
  final VoidCallback onToggleDirection;

  @override
  Widget build(BuildContext context) {
    final isArabic = Directionality.of(context) == TextDirection.rtl;

    return Scaffold(
      appBar: AppBar(
        title: Text(isArabic ? 'الواجهة الرئيسية' : 'Home'),
        actions: [
          IconButton(
            tooltip: isArabic ? 'تبديل الاتجاه' : 'Toggle direction',
            onPressed: onToggleDirection,
            icon: Text(
              isArabic ? 'EN' : 'AR',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          IconButton(
            tooltip: isArabic ? 'تسجيل الخروج' : 'Logout',
            onPressed: () {
              Navigator.of(context).pushReplacement(
                MaterialPageRoute(
                  builder: (_) =>
                      LoginPage(onToggleDirection: onToggleDirection),
                ),
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                isArabic ? 'مرحبًا، $email' : 'Welcome, $email',
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const SizedBox(height: 20),
            Text(
              isArabic
                  ? 'هذه هي الصفحة الرئيسية للتطبيق.'
                  : 'This is the main page of the app.',
              style: const TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 8),
            Text(
              isArabic
                  ? 'يمكنك الآن البدء بإضافة الأقسام والوظائف التي تريدها.'
                  : 'You can now start adding sections and features.',
              style: const TextStyle(color: Colors.black54),
            ),
          ],
        ),
      ),
    );
  }
}
