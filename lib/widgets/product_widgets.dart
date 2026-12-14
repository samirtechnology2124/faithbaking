// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../data/catalog.dart';
import '../core/theme/brand.dart';
import '../core/utilities/currency.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle(this.title, this.subtitle, {super.key});
  final String title, subtitle;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(title, style: Theme.of(context).textTheme.titleLarge),
      Text(
        subtitle,
        style: TextStyle(color: cocoa.withValues(alpha: .62), fontSize: 13),
      ),
    ],
  );
}

class ProductArt extends StatelessWidget {
  const ProductArt({super.key, required this.product, this.height = 145});
  final Product product;
  final double height;
  @override
  Widget build(BuildContext context) => Container(
    height: height,
    width: double.infinity,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(18),
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xFFFFE8EF), Color(0xFFFFF7ED)],
      ),
    ),
    child: Padding(
      padding: const EdgeInsets.all(6),
      child: Image.asset(
        product.imageAsset,
        fit: BoxFit.contain,
        semanticLabel: '${product.name} illustrative image',
        errorBuilder: (_, _, _) => Center(
          child: Icon(Icons.cake_rounded, color: blush, size: height * .42),
        ),
      ),
    ),
  );
}

String priceLabel(ProductOption option) {
  if (option.isQuoteOnly) return option.label;
  final price = formatNaira(option.priceNgn!);
  if (option.isStartingEstimate) return 'Starting estimate - $price';
  return 'Suggested $price${option.unitLabel == 'each' ? ' each' : ''}';
}

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.product,
    required this.onOpen,
    required this.onAdd,
  });
  final Product product;
  final VoidCallback onOpen, onAdd;
  @override
  Widget build(BuildContext context) => Card(
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onOpen,
      child: Padding(
        padding: const EdgeInsets.all(9),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: ProductArt(product: product, height: 140)),
            const SizedBox(height: 8),
            Text(
              product.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
            ),
            Text(
              product.category,
              style: TextStyle(
                fontSize: 10,
                color: cocoa.withValues(alpha: .6),
              ),
            ),
            const SizedBox(height: 3),
            Text(
              priceLabel(product.options.first),
              style: const TextStyle(
                color: blush,
                fontWeight: FontWeight.w700,
                fontSize: 11,
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: TextButton(
                    onPressed: onOpen,
                    style: TextButton.styleFrom(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      visualDensity: VisualDensity.compact,
                    ),
                    child: const Text('View details', maxLines: 1),
                  ),
                ),
                IconButton(
                  onPressed: product.options.length > 1 ? onOpen : onAdd,
                  tooltip: product.options.length > 1
                      ? 'Choose an option for ${product.name}'
                      : 'Add ${product.name} to basket',
                  visualDensity: VisualDensity.compact,
                  style: IconButton.styleFrom(backgroundColor: blush),
                  icon: const Icon(Icons.add, color: Colors.white, size: 18),
                ),
              ],
            ),
          ],
        ),
      ),
    ),
  );
}
