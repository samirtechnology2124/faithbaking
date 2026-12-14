import 'dart:async';

// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import 'data/business_config.dart';
import 'data/catalog.dart';
import 'core/theme/brand.dart';
import 'screens/cart/cart_page.dart';
import 'screens/categories/categories_page.dart';
import 'screens/contact/contact_page.dart';
import 'screens/home/home_page.dart';
import 'widgets/asset_icon.dart';

class FaithBakeryApp extends StatelessWidget {
  const FaithBakeryApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: BusinessConfig.name,
    debugShowCheckedModeBanner: false,
    theme: ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: cream,
      colorScheme: ColorScheme.fromSeed(
        seedColor: blush,
        primary: blush,
        secondary: gold,
        surface: cream,
        onSurface: cocoa,
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: cream,
        foregroundColor: cocoa,
        centerTitle: false,
      ),
      textTheme: const TextTheme(
        headlineSmall: TextStyle(color: cocoa, fontWeight: FontWeight.w800),
        titleLarge: TextStyle(color: cocoa, fontWeight: FontWeight.w700),
        bodyMedium: TextStyle(color: cocoa, height: 1.45),
      ),
      cardTheme: CardThemeData(
        color: Colors.white,
        elevation: 1,
        shadowColor: cocoa.withValues(alpha: .08),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: blush.withValues(alpha: .13),
        labelTextStyle: WidgetStateProperty.all(
          const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
        ),
      ),
    ),
    home: const SplashScreen(),
  );
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..forward();
  @override
  void initState() {
    super.initState();
    Timer(const Duration(milliseconds: 1500), () {
      if (mounted) {
        Navigator.of(context).pushReplacement(
          PageRouteBuilder(
            pageBuilder: (_, _, _) => const ShopShell(),
            transitionsBuilder: (_, a, _, child) =>
                FadeTransition(opacity: a, child: child),
            transitionDuration: const Duration(milliseconds: 450),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    body: DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [cream, Color(0xFFFCE2EB)],
        ),
      ),
      child: Center(
        child: FadeTransition(
          opacity: controller,
          child: ScaleTransition(
            scale: Tween(begin: .9, end: 1.0).animate(
              CurvedAnimation(parent: controller, curve: Curves.easeOutBack),
            ),
            child: SizedBox.expand(
              child: Image.asset(
                'assets/banners/splash_screen_concept.png',
                fit: BoxFit.contain,
                semanticLabel:
                    '${BusinessConfig.name}, ${BusinessConfig.slogan}',
                errorBuilder: (_, _, _) => Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const BrandMark(size: 180),
                    const SizedBox(height: 20),
                    Text(
                      BusinessConfig.name,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const Text(BusinessConfig.slogan),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class ShopShell extends StatefulWidget {
  const ShopShell({super.key});
  @override
  State<ShopShell> createState() => ShopShellState();
}

class ShopShellState extends State<ShopShell> {
  int tab = 0;
  final Map<String, int> cart = {};
  String category = 'All';
  int get count => cart.values.fold(0, (a, b) => a + b);
  void add(Product p, {ProductOption? option, int quantity = 1}) {
    final selected = option ?? p.options.first;
    final key = cartLineKey(p, selected);
    setState(() {
      cart.update(key, (v) => v + quantity, ifAbsent: () => quantity);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${p.name} added to your basket'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  void change(Product p, ProductOption option, int d) {
    setState(() {
      final key = cartLineKey(p, option);
      final n = (cart[key] ?? 0) + d;
      if (n <= 0) {
        cart.remove(key);
      } else {
        cart[key] = n;
      }
    });
  }

  void openProduct(Product p) => Navigator.push(
    context,
    MaterialPageRoute(
      builder: (_) => ProductDetails(
        product: p,
        onAdd: (option, quantity) => add(p, option: option, quantity: quantity),
      ),
    ),
  );
  void go(int index) => setState(() => tab = index);
  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(
        onShop: () => go(1),
        onCategory: (value) => setState(() {
          category = value;
          tab = 1;
        }),
        onProduct: openProduct,
        onContact: () => go(3),
        onAdd: add,
      ),
      CategoriesPage(
        selected: category,
        onSelect: (v) {
          setState(() => category = v);
        },
        onProduct: openProduct,
        onAdd: add,
      ),
      CartPage(
        cart: cart,
        onChange: change,
        onShop: () => go(1),
        onCheckout: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => CheckoutPage(cart: cart)),
        ),
      ),
      ContactPage(),
    ];
    return Scaffold(
      body: IndexedStack(index: tab, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: tab,
        onDestinationSelected: go,
        destinations: [
          const NavigationDestination(
            icon: AssetIcon('home', size: 26),
            selectedIcon: AssetIcon('home', size: 26),
            label: 'Home',
          ),
          const NavigationDestination(
            icon: AssetIcon('categories', size: 26),
            selectedIcon: AssetIcon('categories', size: 26),
            label: 'Categories',
          ),
          NavigationDestination(
            icon: Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: const AssetIcon('cart', size: 26),
            ),
            selectedIcon: Badge(
              isLabelVisible: count > 0,
              label: Text('$count'),
              child: const AssetIcon('cart', size: 26),
            ),
            label: 'Cart',
          ),
          const NavigationDestination(
            icon: AssetIcon('contact', size: 26),
            selectedIcon: AssetIcon('contact', size: 26),
            label: 'Contact',
          ),
        ],
      ),
    );
  }
}
