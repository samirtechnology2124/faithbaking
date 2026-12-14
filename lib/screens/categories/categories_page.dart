// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/theme/brand.dart';
import '../../data/catalog.dart';
import '../../widgets/product_widgets.dart';
import '../../widgets/asset_icon.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({
    super.key,
    required this.selected,
    required this.onSelect,
    required this.onProduct,
    required this.onAdd,
  });
  final String selected;
  final ValueChanged<String> onSelect;
  final ValueChanged<Product> onProduct;
  final ValueChanged<Product> onAdd;

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  final searchController = TextEditingController();

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final query = searchController.text.trim().toLowerCase();
    final shown = products.where((product) {
      final matchesCategory =
          widget.selected == 'All' || product.category == widget.selected;
      final matchesSearch =
          query.isEmpty ||
          product.name.toLowerCase().contains(query) ||
          product.description.toLowerCase().contains(query) ||
          product.category.toLowerCase().contains(query);
      return matchesCategory && matchesSearch;
    }).toList();
    return CustomScrollView(
      slivers: [
        const SliverAppBar(pinned: true, title: Text('Our Menu')),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 0),
            child: TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                labelText: 'Search the menu',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: query.isEmpty
                    ? null
                    : IconButton(
                        tooltip: 'Clear search',
                        onPressed: () {
                          searchController.clear();
                          setState(() {});
                        },
                        icon: const Icon(Icons.close),
                      ),
                border: const OutlineInputBorder(),
              ),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 18),
            child: Row(
              children: ['All', ...categories]
                  .map(
                    (c) => Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: ChoiceChip(
                        label: Text(c),
                        selected: widget.selected == c,
                        onSelected: (_) => widget.onSelect(c),
                      ),
                    ),
                  )
                  .toList(),
            ),
          ),
        ),
        if (shown.isEmpty)
          const SliverFillRemaining(
            hasScrollBody: false,
            child: Center(child: Text('No menu items match your search.')),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(18, 0, 18, 24),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, i) => ProductCard(
                  product: shown[i],
                  onOpen: () => widget.onProduct(shown[i]),
                  onAdd: () => widget.onAdd(shown[i]),
                ),
                childCount: shown.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: .72,
              ),
            ),
          ),
      ],
    );
  }
}

class ProductDetails extends StatefulWidget {
  const ProductDetails({super.key, required this.product, required this.onAdd});
  final Product product;
  final void Function(ProductOption, int) onAdd;
  @override
  State<ProductDetails> createState() => _ProductDetailsState();
}

class _ProductDetailsState extends State<ProductDetails> {
  int qty = 1;
  late ProductOption option;
  @override
  void initState() {
    super.initState();
    option = widget.product.options.first;
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: const BakeryBackButton(),
      automaticallyImplyLeading: false,
      title: const Text('Product details'),
    ),
    body: ListView(
      padding: const EdgeInsets.all(20),
      children: [
        ProductArt(product: widget.product, height: 270),
        const SizedBox(height: 20),
        Text(
          widget.product.name,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        Text(
          widget.product.category,
          style: const TextStyle(color: blush, fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 12),
        Text(widget.product.description),
        const SizedBox(height: 14),
        Text(
          priceLabel(option),
          style: const TextStyle(
            color: blush,
            fontSize: 19,
            fontWeight: FontWeight.w800,
          ),
        ),
        if (widget.product.options.length > 1) ...[
          const SizedBox(height: 14),
          const Text(
            'Choose an option',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          Wrap(
            spacing: 8,
            children: widget.product.options
                .map(
                  (o) => ChoiceChip(
                    label: Text('${o.label} · ${priceLabel(o)}'),
                    selected: option == o,
                    onSelected: (_) => setState(() => option = o),
                  ),
                )
                .toList(),
          ),
        ],
        const SizedBox(height: 8),
        Text(
          option.isQuoteOnly ? 'Price requires a quotation from the bakery.' : 'Suggested price, not yet confirmed by the business. Confirm the final price and availability before ordering.',
          style: TextStyle(color: cocoa.withValues(alpha: .72), fontSize: 12),
        ),
        const SizedBox(height: 20),
        Row(
          children: [
            const Text(
              'Quantity',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const Spacer(),
            IconButton(
              onPressed: () => setState(() => qty = (qty - 1).clamp(1, 99)),
              icon: const Icon(Icons.remove_circle_outline),
            ),
            Text('$qty', style: const TextStyle(fontWeight: FontWeight.bold)),
            IconButton(
              onPressed: () => setState(() => qty = (qty + 1).clamp(1, 99)),
              icon: const Icon(Icons.add_circle_outline),
            ),
          ],
        ),
        FilledButton.icon(
          onPressed: () {
            widget.onAdd(option, qty);
            Navigator.pop(context);
          },
          icon: const Icon(Icons.shopping_bag_outlined),
          label: const Text('Add to basket'),
        ),
      ],
    ),
  );
}
