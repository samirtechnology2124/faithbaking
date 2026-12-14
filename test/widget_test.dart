import 'package:faith_jj_baking_shop/core/utilities/currency.dart';
import 'package:faith_jj_baking_shop/data/business_config.dart';
import 'package:faith_jj_baking_shop/data/catalog.dart';
import 'package:faith_jj_baking_shop/main.dart';
import 'package:faith_jj_baking_shop/services/native_handoff.dart';
import 'package:flutter/services.dart';
// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  final cupcake = products.firstWhere(
    (product) => product.id == 'pink-cupcake',
  );
  final firstCupcakeOption = cupcake.options.first;

  testWidgets('splash renders bakery branding before opening home', (
    tester,
  ) async {
    await tester.pumpWidget(const FaithBakeryApp());
    expect(find.byType(SplashScreen), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) =>
            widget is Image &&
            widget.image is AssetImage &&
            (widget.image as AssetImage).assetName ==
                'assets/banners/splash_screen_concept.png' &&
            widget.semanticLabel ==
                '${BusinessConfig.name}, ${BusinessConfig.slogan}',
      ),
      findsOneWidget,
    );
    await tester.pump(const Duration(seconds: 2));
    await tester.pumpAndSettle();
    expect(find.text('Explore categories'), findsOneWidget);
    expect(
      find.textContaining('Suggested prices are not business-confirmed'),
      findsOneWidget,
    );
  });

  test('catalogue has all requested categories and proposed prices', () {
    expect(categories, hasLength(10));
    expect(products, hasLength(12));
    expect(
      products.map((product) => product.category).toSet(),
      containsAll(categories),
    );
    expect(products.first.options.map((option) => option.priceNgn), [
      15000,
      25000,
    ]);
    expect(
      products
          .firstWhere((product) => product.id == 'wedding-cake')
          .options
          .first
          .priceNgn,
      85000,
    );
    expect(
      products
          .firstWhere((product) => product.id == 'special-cake')
          .options
          .first
          .priceNgn,
      30000,
    );
    expect(
      products
          .firstWhere((product) => product.id == 'custom-cake')
          .options
          .first
          .isQuoteOnly,
      isTrue,
    );
    expect(
      products
          .firstWhere((product) => product.id == 'cookies')
          .options
          .first
          .isQuoteOnly,
      isTrue,
    );
  });

  test('currency formatter groups NGN thousands', () {
    expect(formatNaira(1000), '\u20a61,000');
    expect(formatNaira(15000), '\u20a615,000');
    expect(formatNaira(85000), '\u20a685,000');
  });

  test(
    'cart subtotal uses central option prices and quote items remain open',
    () {
      expect(calculateSubtotal({}), 0);
      final twoCupcakes = {cartLineKey(cupcake, firstCupcakeOption): 2};
      expect(calculateSubtotal(twoCupcakes), 2000);
      final quoteItem = products.firstWhere(
        (product) => product.id == 'cookies',
      );
      expect(
        calculateSubtotal({cartLineKey(quoteItem, quoteItem.options.first): 1}),
        isNull,
      );
    },
  );

  test(
    'order message lists variant, quantity, proposed price and subtotal',
    () {
      final message = orderMessage({
        cartLineKey(cupcake, firstCupcakeOption): 2,
      }, 'Please confirm availability.');
      expect(message, contains(BusinessConfig.name));
      expect(message, contains('Cupcake - Each x 2'));
      expect(message, contains('\u20a61,000'));
      expect(message, contains('\u20a62,000'));
      expect(message, contains('Please confirm availability.'));
      expect(message, contains('not business-confirmed'));

      final customCake = products.firstWhere(
        (product) => product.id == 'custom-cake',
      );
      final quotation = orderMessage({
        cartLineKey(customCake, customCake.options.first): 1,
      }, '');
      expect(quotation, contains('Contact for quotation'));
      expect(quotation, contains('Subtotal: To be confirmed'));
    },
  );

  test('verified business configuration is consistent', () {
    expect(BusinessConfig.name, 'FAITH JJ BAKING SHOP');
    expect(BusinessConfig.slogan, 'Sweetness in Every Bite');
    expect(
      BusinessConfig.address,
      '411, Upper Sakponba Road, Benin City, Edo State, Nigeria.',
    );
    expect(BusinessConfig.phone, '+2347017546994');
    expect(BusinessConfig.whatsappNumber, '2347017546994');
    expect(BusinessConfig.whatsappUrl, 'https://wa.me/2347017546994');
  });

  testWidgets('categories open detail and add selected quantity to cart', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ShopShell()));
    await tester.tap(find.text('Categories').last);
    await tester.pumpAndSettle();
    final birthdayCake = find.text('Simple Birthday Cake').first;
    await tester.ensureVisible(birthdayCake);
    await tester.pumpAndSettle();
    await tester.tap(birthdayCake);
    await tester.pumpAndSettle();
    expect(find.text('Product details'), findsOneWidget);
    await tester.drag(find.byType(ListView).last, const Offset(0, -700));
    await tester.pumpAndSettle();
    expect(find.text('Add to basket'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add_circle_outline));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.text('Add to basket'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cart').last);
    await tester.pumpAndSettle();
    expect(find.text('2'), findsNWidgets(2));
    expect(find.text('6-inch simple cake'), findsOneWidget);
  });

  testWidgets('home category tiles open the matching filtered menu', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ShopShell()));
    await tester.drag(
      find.byType(CustomScrollView).first,
      const Offset(0, -600),
    );
    await tester.pumpAndSettle();
    final birthdayCategory = find.text('Birthday Cakes').first;
    await tester.ensureVisible(birthdayCategory);
    await tester.tap(birthdayCategory);
    await tester.pumpAndSettle();
    expect(find.text('Our Menu'), findsOneWidget);
    expect(find.text('Simple Birthday Cake'), findsOneWidget);
    expect(find.text('Wedding Cake'), findsNothing);
  });

  testWidgets('empty cart has a browse action', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: ShopShell()));
    await tester.tap(find.text('Cart').last);
    await tester.pumpAndSettle();
    expect(find.text('Your basket is waiting'), findsOneWidget);
    expect(find.text('Browse the menu'), findsOneWidget);
  });

  testWidgets('menu search filters products and displays an empty state', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ShopShell()));
    await tester.tap(find.text('Categories').last);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'chicken pie');
    await tester.pumpAndSettle();
    expect(find.text('Chicken Pie'), findsOneWidget);
    expect(find.text('Meat Pie'), findsNothing);
    await tester.enterText(find.byType(TextField), 'not on the menu');
    await tester.pumpAndSettle();
    expect(find.text('No menu items match your search.'), findsOneWidget);
  });

  testWidgets('cart quantity and removal controls update the correct variant', (
    tester,
  ) async {
    final cart = <String, int>{cartLineKey(cupcake, firstCupcakeOption): 1};
    await tester.pumpWidget(
      MaterialApp(
        home: StatefulBuilder(
          builder: (context, setState) => CartPage(
            cart: cart,
            onChange: (product, option, delta) => setState(() {
              final key = cartLineKey(product, option);
              final next = (cart[key] ?? 0) + delta;
              if (next <= 0) {
                cart.remove(key);
              } else {
                cart[key] = next;
              }
            }),
            onShop: () {},
            onCheckout: () {},
          ),
        ),
      ),
    );
    expect(find.text('1'), findsOneWidget);
    await tester.tap(find.byIcon(Icons.add_circle_outline));
    await tester.pumpAndSettle();
    expect(find.text('2'), findsOneWidget);
    await tester.tap(find.text('Remove'));
    await tester.pumpAndSettle();
    expect(find.text('Your basket is waiting'), findsOneWidget);
  });

  testWidgets('contact screen displays configured address and telephone', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: ContactPage()));
    expect(find.text(BusinessConfig.address), findsOneWidget);
    expect(find.text(BusinessConfig.phone), findsOneWidget);
    expect(find.text('Call us'), findsOneWidget);
    expect(find.text('Chat on WhatsApp'), findsOneWidget);
  });

  testWidgets('privacy policy is available in app', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: MorePage()));
    await tester.tap(find.text('Privacy policy'));
    await tester.pumpAndSettle();
    expect(
      find.textContaining('does not create customer accounts'),
      findsOneWidget,
    );
    expect(
      find.textContaining('WhatsApp is an external service'),
      findsOneWidget,
    );
  });

  testWidgets('checkout offers copy fallback when WhatsApp is unavailable', (
    tester,
  ) async {
    const handoffChannel = MethodChannel('com.faithjj.bakingshop/handoff');
    tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
      handoffChannel,
      (call) async => false,
    );
    addTearDown(
      () => tester.binding.defaultBinaryMessenger.setMockMethodCallHandler(
        handoffChannel,
        null,
      ),
    );
    await tester.pumpWidget(
      MaterialApp(
        home: CheckoutPage(cart: {cartLineKey(cupcake, firstCupcakeOption): 1}),
      ),
    );
    expect(find.byType(CheckoutPage), findsOneWidget);
    expect(find.text('Your message is ready'), findsOneWidget);
    await tester.drag(find.byType(ListView), const Offset(0, -1000));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Continue to WhatsApp'));
    await tester.tap(find.text('Continue to WhatsApp'));
    await tester.pumpAndSettle();
    expect(
      find.text('WhatsApp could not be opened on this device.'),
      findsOneWidget,
    );
    expect(find.text('Copy order message'), findsOneWidget);
  });

  testWidgets('all selected image assets are bundled and readable', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: SizedBox()));
    final paths = <String>{
      'assets/logo/faith_jj_logo.png',
      'assets/banners/home_banner.png',
      'assets/banners/splash_screen_concept.png',
      ...categoryImages.values,
      ...products.map((product) => product.imageAsset),
      for (final icon in [
        'home',
        'categories',
        'cart',
        'contact',
        'about',
        'privacy',
        'whatsapp',
        'call',
        'location',
        'back',
      ])
        'assets/icons/clean/$icon.png',
    };
    for (final path in paths) {
      expect(
        (await rootBundle.load(path)).lengthInBytes,
        greaterThan(0),
        reason: path,
      );
    }
  });

  test(
    'native WhatsApp and dialler handoffs report unavailable without Android',
    () async {
      expect(
        await NativeHandoff.openWhatsApp(
          BusinessConfig.whatsappNumber,
          'order',
        ),
        isFalse,
      );
      expect(await NativeHandoff.call(BusinessConfig.phone), isFalse);
    },
  );
}
