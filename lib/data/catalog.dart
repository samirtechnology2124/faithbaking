/// One editable, local source for product descriptions, imagery, options and
/// suggested NGN prices. These suggestions have not been business-approved.
class ProductOption {
  const ProductOption({
    required this.id,
    required this.label,
    this.priceNgn,
    this.unitLabel = 'each',
    this.isStartingEstimate = false,
  });

  final String id;
  final String label;
  final int? priceNgn;
  final String unitLabel;
  final bool isStartingEstimate;

  bool get isQuoteOnly => priceNgn == null;
}

class Product {
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.imageAsset,
    required this.options,
  });

  final String id;
  final String name;
  final String description;
  final String category;
  final String imageAsset;
  final List<ProductOption> options;
}

class CartLine {
  const CartLine({
    required this.product,
    required this.option,
    required this.quantity,
  });

  final Product product;
  final ProductOption option;
  final int quantity;
  String get key => cartLineKey(product, option);
}

const categories = [
  'Birthday Cakes',
  'Wedding Cakes',
  'Cupcakes',
  'Doughnuts',
  'Bread',
  'Pastries',
  'Meat Pies',
  'Chicken Pies',
  'Cookies',
  'Special Cakes',
];

const categoryImages = <String, String>{
  'Birthday Cakes': 'assets/categories/birthday_cakes.jpg',
  // No wedding-specific category asset was supplied; use a single cake image
  // as an illustration, never the source collage.
  'Wedding Cakes': 'assets/products/chocolate_drip_cake.jpg',
  'Cupcakes': 'assets/categories/cupcakes.jpg',
  'Doughnuts': 'assets/categories/doughnuts.jpg',
  'Bread': 'assets/categories/bread.jpg',
  'Pastries': 'assets/categories/pastries.jpg',
  'Meat Pies': 'assets/categories/pastries.jpg',
  'Chicken Pies': 'assets/categories/pastries.jpg',
  'Cookies': 'assets/categories/cookies.jpg',
  'Special Cakes': 'assets/categories/special_cakes.jpg',
};

const products = <Product>[
  Product(
    id: 'birthday-cake',
    name: 'Simple Birthday Cake',
    category: 'Birthday Cakes',
    imageAsset: 'assets/products/strawberry_chocolate_cake.jpg',
    description: 'The supplied cake image is illustrative. Confirm the final cake design, size and availability with the bakery.',
    options: [
      ProductOption(
        id: '6-inch',
        label: '6-inch simple cake',
        priceNgn: 15000,
        unitLabel: 'per cake',
      ),
      ProductOption(
        id: '8-inch',
        label: '8-inch simple cake',
        priceNgn: 25000,
        unitLabel: 'per cake',
      ),
    ],
  ),
  Product(
    id: 'wedding-cake',
    name: 'Wedding Cake',
    category: 'Wedding Cakes',
    imageAsset: 'assets/products/chocolate_drip_cake.jpg',
    description: 'Illustrative cake artwork. The suggested starting estimate depends on the requested design; confirm the quote and availability with the bakery.',
    options: [
      ProductOption(
        id: 'wedding-starting-estimate',
        label: 'Wedding cake - starting estimate',
        priceNgn: 85000,
        unitLabel: 'starting estimate per cake',
        isStartingEstimate: true,
      ),
    ],
  ),
  Product(
    id: 'pink-cupcake',
    name: 'Cupcake',
    category: 'Cupcakes',
    imageAsset: 'assets/products/pink_cupcake.jpg',
    description: 'The supplied cupcake image is illustrative. The suggested price is per cupcake; confirm design and availability.',
    options: [
      ProductOption(
        id: 'each',
        label: 'Each',
        priceNgn: 1000,
        unitLabel: 'each',
      ),
    ],
  ),
  Product(
    id: 'chocolate-cupcake',
    name: 'Chocolate Cupcake',
    category: 'Cupcakes',
    imageAsset: 'assets/products/chocolate_cupcakes.jpg',
    description: 'The supplied cupcake image is illustrative. The suggested price is per cupcake; confirm design and availability.',
    options: [
      ProductOption(
        id: 'each',
        label: 'Each',
        priceNgn: 1000,
        unitLabel: 'each',
      ),
    ],
  ),
  Product(
    id: 'doughnuts',
    name: 'Doughnut',
    category: 'Doughnuts',
    imageAsset: 'assets/products/pink_doughnuts.jpg',
    description: 'The supplied doughnut image is illustrative. The suggested price is per doughnut; confirm availability.',
    options: [
      ProductOption(
        id: 'each',
        label: 'Each',
        priceNgn: 500,
        unitLabel: 'each',
      ),
    ],
  ),
  Product(
    id: 'bread',
    name: 'Bread Loaf',
    category: 'Bread',
    imageAsset: 'assets/products/fresh_bread.jpg',
    description: 'The supplied bread image is illustrative. Choose a loaf size and confirm availability with the bakery.',
    options: [
      ProductOption(
        id: 'small-loaf',
        label: 'Small loaf',
        priceNgn: 700,
        unitLabel: 'per loaf',
      ),
      ProductOption(
        id: 'family-loaf',
        label: 'Family loaf',
        priceNgn: 1500,
        unitLabel: 'per loaf',
      ),
    ],
  ),
  Product(
    id: 'meat-pie',
    name: 'Meat Pie',
    category: 'Meat Pies',
    imageAsset: 'assets/products/sausage_pastries.jpg',
    description: 'The supplied pastry artwork does not verify the filling or final product. Confirm the meat pie design, price and availability with the bakery.',
    options: [
      ProductOption(
        id: 'each',
        label: 'Each',
        priceNgn: 1000,
        unitLabel: 'each',
      ),
    ],
  ),
  Product(
    id: 'chicken-pie',
    name: 'Chicken Pie',
    category: 'Chicken Pies',
    imageAsset: 'assets/products/sausage_pastries.jpg',
    description: 'The supplied pastry artwork does not verify the filling or final product. Confirm the chicken pie design, price and availability with the bakery.',
    options: [
      ProductOption(
        id: 'each',
        label: 'Each',
        priceNgn: 1800,
        unitLabel: 'each',
      ),
    ],
  ),
  Product(
    id: 'pastry',
    name: 'Pastry',
    category: 'Pastries',
    imageAsset: 'assets/products/sausage_pastries.jpg',
    description: 'Illustrative pastry artwork. Confirm the pastry type, price and availability with the bakery.',
    options: [ProductOption(id: 'quote', label: 'Contact for price')],
  ),
  Product(
    id: 'cookies',
    name: 'Cookies',
    category: 'Cookies',
    imageAsset: 'assets/categories/cookies.jpg',
    description: 'Illustrative category artwork. Contact the bakery for the cookie selection, price and availability.',
    options: [ProductOption(id: 'quote', label: 'Contact for price')],
  ),
  Product(
    id: 'special-cake',
    name: 'Special Decorated Cake',
    category: 'Special Cakes',
    imageAsset: 'assets/products/pink_rose_cake.jpg',
    description: 'Illustrative cake artwork. The suggested amount is a starting estimate; final design and price require bakery confirmation.',
    options: [
      ProductOption(
        id: 'decorated-starting-estimate',
        label: 'Special decorated cake - starting estimate',
        priceNgn: 30000,
        unitLabel: 'starting estimate per cake',
        isStartingEstimate: true,
      ),
    ],
  ),
  Product(
    id: 'custom-cake',
    name: 'Custom Cake',
    category: 'Special Cakes',
    imageAsset: 'assets/products/pink_rose_cake.jpg',
    description: 'Illustrative cake artwork. Request a custom quotation from the bakery; the amount is not set in this catalogue.',
    options: [
      ProductOption(id: 'custom-quote', label: 'Contact for quotation'),
    ],
  ),
];

String cartLineKey(Product product, ProductOption option) =>
    '${product.id}::${option.id}';

List<CartLine> cartLines(Map<String, int> cart) {
  final lines = <CartLine>[];
  for (final product in products) {
    for (final option in product.options) {
      final quantity = cart[cartLineKey(product, option)] ?? 0;
      if (quantity > 0) {
        lines.add(
          CartLine(product: product, option: option, quantity: quantity),
        );
      }
    }
  }
  return lines;
}
