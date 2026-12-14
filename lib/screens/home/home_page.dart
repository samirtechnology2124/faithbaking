// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../data/business_config.dart';
import '../../data/catalog.dart';
import '../../core/theme/brand.dart';
import '../../widgets/product_widgets.dart';
import '../../widgets/asset_icon.dart';
import '../contact/contact_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
    required this.onShop,
    required this.onCategory,
    required this.onProduct,
    required this.onContact,
    required this.onAdd,
  });
  final VoidCallback onShop, onContact;
  final ValueChanged<String> onCategory;
  final ValueChanged<Product> onProduct, onAdd;
  @override
  Widget build(BuildContext context) => CustomScrollView(
    slivers: [
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
        sliver: SliverToBoxAdapter(
          child: Row(
            children: [
              const BrandMark(),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      BusinessConfig.name,
                      style: TextStyle(
                        color: cocoa,
                        fontWeight: FontWeight.w800,
                        fontSize: 15,
                        letterSpacing: .3,
                      ),
                    ),
                    Text(
                      BusinessConfig.slogan,
                      style: TextStyle(
                        color: blush,
                        fontStyle: FontStyle.italic,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                onPressed: onContact,
                tooltip: 'Contact the bakery',
                icon: const AssetIcon('whatsapp', semanticLabel: 'WhatsApp'),
              ),
            ],
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 22),
        sliver: SliverToBoxAdapter(
          child: Semantics(
            button: true,
            label: 'Shop now at FAITH JJ BAKING SHOP',
            child: InkWell(
              borderRadius: BorderRadius.circular(24),
              onTap: onShop,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(24),
                child: Image.asset(
                  'assets/banners/home_banner.png',
                  fit: BoxFit.cover,
                  width: double.infinity,
                  errorBuilder: (_, _, _) => Container(
                    padding: const EdgeInsets.all(24),
                    color: blush,
                    child: const Text(
                      'Sweetness in Every Bite\nExplore the menu',
                      style: TextStyle(color: Colors.white, fontSize: 24),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        sliver: SliverToBoxAdapter(
          child: Text(
            'Suggested prices are not business-confirmed. Product artwork is illustrative; please confirm the final design, price and availability with the bakery.',
            style: TextStyle(fontSize: 12, color: cocoa.withValues(alpha: .72)),
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
        sliver: SliverToBoxAdapter(
          child: SectionTitle('Explore categories', 'Browse the bakery menu'),
        ),
      ),
      SliverToBoxAdapter(
        child: SizedBox(
          height: 124,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, i) => InkWell(
              onTap: () => onCategory(categories[i]),
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 112,
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Expanded(
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          categoryImages[categories[i]]!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          errorBuilder: (_, _, _) => const Icon(
                            Icons.cake_outlined,
                            color: blush,
                            size: 34,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      categories[i],
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
        sliver: SliverToBoxAdapter(
          child: SectionTitle('Menu highlights', 'A few items to explore'),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
        sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate(
            (context, i) => ProductCard(
              product: products[i],
              onOpen: () => onProduct(products[i]),
              onAdd: () => onAdd(products[i]),
            ),
            childCount: 4,
          ),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: .75,
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
        sliver: SliverToBoxAdapter(
          child: SectionTitle(
            'Featured cakes',
            'Made for the moments you celebrate',
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
        sliver: SliverToBoxAdapter(
          child: SizedBox(
            height: 224,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: 3,
              separatorBuilder: (_, _) => const SizedBox(width: 12),
              itemBuilder: (context, i) {
                final p = [products[0], products[1], products[10]][i];
                return SizedBox(
                  width: 170,
                  child: ProductCard(
                    product: p,
                    onOpen: () => onProduct(p),
                    onAdd: () => onAdd(p),
                  ),
                );
              },
            ),
          ),
        ),
      ),
      SliverPadding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
        sliver: SliverToBoxAdapter(
          child: Column(
            children: [
              Card(
                child: ListTile(
                  leading: const AssetIcon(
                    'location',
                    semanticLabel: 'Location',
                  ),
                  title: const Text(
                    'Visit our bakery',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: const Text(BusinessConfig.address),
                  isThreeLine: true,
                  trailing: IconButton(
                    onPressed: onContact,
                    icon: const Icon(Icons.arrow_forward_ios, size: 16),
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const MorePage()),
                ),
                icon: const AssetIcon('about', semanticLabel: 'About'),
                label: const Text('About & privacy'),
              ),
            ],
          ),
        ),
      ),
    ],
  );
}
