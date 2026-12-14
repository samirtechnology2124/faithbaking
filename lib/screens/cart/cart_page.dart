// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/theme/brand.dart';
import '../../core/utilities/currency.dart';
import '../../data/business_config.dart';
import '../../data/catalog.dart';
import '../../services/native_handoff.dart';
import '../../widgets/asset_icon.dart';
import '../../widgets/product_widgets.dart';

int? calculateSubtotal(Map<String, int> cart) {
  var total = 0;
  for (final line in cartLines(cart)) {
    final price = line.option.priceNgn;
    if (price == null) return null;
    total += price * line.quantity;
  }
  return total;
}

bool cartHasStartingEstimate(Map<String, int> cart) =>
    cartLines(cart).any((line) => line.option.isStartingEstimate);

class CartPage extends StatelessWidget {
  const CartPage({
    super.key,
    required this.cart,
    required this.onChange,
    required this.onShop,
    required this.onCheckout,
  });

  final Map<String, int> cart;
  final void Function(Product, ProductOption, int) onChange;
  final VoidCallback onShop;
  final VoidCallback onCheckout;

  @override
  Widget build(BuildContext context) {
    final lines = cartLines(cart);
    final subtotal = calculateSubtotal(cart);
    final hasEstimate = cartHasStartingEstimate(cart);
    return CustomScrollView(
      slivers: [
        const SliverAppBar(pinned: true, title: Text('Your basket')),
        if (lines.isEmpty)
          SliverFillRemaining(
            hasScrollBody: false,
            child: EmptyBasket(onShop: onShop),
          )
        else
          SliverPadding(
            padding: const EdgeInsets.all(18),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                for (final line in lines)
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(12),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              SizedBox(
                                width: 78,
                                height: 78,
                                child: ProductArt(product: line.product),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      line.product.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    Text(line.option.label),
                                    Text(
                                      priceLabel(line.option),
                                      style: const TextStyle(
                                        color: blush,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              TextButton(
                                onPressed: () => onChange(
                                  line.product,
                                  line.option,
                                  -line.quantity,
                                ),
                                child: const Text(
                                  'Remove',
                                  style: TextStyle(color: Colors.red),
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              IconButton(
                                tooltip: 'Decrease quantity',
                                onPressed: () =>
                                    onChange(line.product, line.option, -1),
                                icon: const Icon(Icons.remove_circle_outline),
                              ),
                              Text('${line.quantity}'),
                              IconButton(
                                tooltip: 'Increase quantity',
                                onPressed: () =>
                                    onChange(line.product, line.option, 1),
                                icon: const Icon(Icons.add_circle_outline),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          subtotal == null
                              ? 'Subtotal: To be confirmed'
                              : '${hasEstimate ? 'Proposed starting subtotal' : 'Proposed subtotal'}: ${formatNaira(subtotal)}',
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          subtotal == null
                              ? 'This basket contains an item that needs a quotation. Other listed prices are suggestions and have not been business-confirmed.'
                              : 'Suggested catalogue amounts only; not business-confirmed. Final price and availability will be confirmed by the bakery.',
                          style: TextStyle(
                            fontSize: 12,
                            color: cocoa.withValues(alpha: .72),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: onShop,
                  child: const Text('Continue shopping'),
                ),
                FilledButton.icon(
                  onPressed: onCheckout,
                  icon: const AssetIcon('whatsapp', size: 24),
                  label: const Text('Review order on WhatsApp'),
                ),
              ]),
            ),
          ),
      ],
    );
  }
}

class EmptyBasket extends StatelessWidget {
  const EmptyBasket({super.key, required this.onShop});
  final VoidCallback onShop;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const AssetIcon('cart', size: 64, semanticLabel: 'Empty basket'),
          const SizedBox(height: 18),
          const Text(
            'Your basket is waiting',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Browse the locally stored menu and add something you like.',
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          FilledButton(onPressed: onShop, child: const Text('Browse the menu')),
        ],
      ),
    ),
  );
}

String orderMessage(Map<String, int> cart, String instructions) {
  final lines = <String>[BusinessConfig.name, 'Order enquiry', ''];
  final items = cartLines(cart);
  for (final line in items) {
    final option = line.option;
    final price = option.priceNgn;
    final prefix = option.isStartingEstimate
        ? 'Starting estimate'
        : 'Suggested unit price';
    final priceText = price == null
        ? 'Contact for price'
        : '$prefix ${formatNaira(price)} (${option.unitLabel}; not confirmed)';
    final lineTotal = price == null || option.isStartingEstimate
        ? ''
        : ' | Suggested line total: ${formatNaira(price * line.quantity)}';
    lines.add(
      '- ${line.product.name} - ${option.label} x ${line.quantity} | $priceText$lineTotal',
    );
  }

  final subtotal = calculateSubtotal(cart);
  final hasEstimate = cartHasStartingEstimate(cart);
  lines.add('');
  if (subtotal == null) {
    lines.add(
      'Subtotal: To be confirmed with the bakery (quotation required).',
    );
  } else if (hasEstimate) {
    lines.add(
      'Suggested subtotal at listed starting amounts: ${formatNaira(subtotal)} (not confirmed; final amount may be higher).',
    );
  } else {
    lines.add(
      'Suggested subtotal: ${formatNaira(subtotal)} (not business-confirmed).',
    );
  }
  if (instructions.trim().isNotEmpty) {
    lines.addAll(['', 'Optional instructions: ${instructions.trim()}']);
  }
  lines.addAll(['', 'Please confirm product availability and final pricing.']);
  return lines.join('\n');
}

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key, required this.cart});
  final Map<String, int> cart;
  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final controller = TextEditingController();
  bool unavailable = false;
  bool busy = false;

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final message = orderMessage(widget.cart, controller.text);
    final hasItems = cartLines(widget.cart).isNotEmpty;
    return Scaffold(
      appBar: AppBar(
        leading: const BakeryBackButton(),
        automaticallyImplyLeading: false,
        title: const Text('Review your order'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Your message is ready',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 6),
          const Text(
            'Review the complete message below. Nothing is sent until you choose Send in WhatsApp.',
          ),
          const SizedBox(height: 20),
          TextField(
            controller: controller,
            maxLines: 3,
            maxLength: 300,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              labelText: 'Optional instructions',
              hintText: 'Anything you would like the bakery to know?',
              border: OutlineInputBorder(),
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: gold.withValues(alpha: .4)),
            ),
            child: SelectableText(
              message,
              style: const TextStyle(height: 1.55),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'When you send this message, the information in it is shared with WhatsApp and the bakery. You choose whether to send it.',
            style: TextStyle(fontSize: 12),
          ),
          const SizedBox(height: 8),
          Text(
            'Your order is not confirmed until ${BusinessConfig.name} responds to your WhatsApp message.',
            style: const TextStyle(fontWeight: FontWeight.w700, color: cocoa),
          ),
          if (unavailable)
            Card(
              color: const Color(0xFFFFE8EF),
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('WhatsApp could not be opened on this device.'),
                    const SizedBox(height: 8),
                    OutlinedButton.icon(
                      onPressed: () async {
                        await Clipboard.setData(ClipboardData(text: message));
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Order message copied.'),
                            ),
                          );
                        }
                      },
                      icon: const Icon(Icons.copy),
                      label: const Text('Copy order message'),
                    ),
                  ],
                ),
              ),
            ),
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: !hasItems || busy
                ? null
                : () async {
                    setState(() {
                      busy = true;
                      unavailable = false;
                    });
                    final opened = await NativeHandoff.openWhatsApp(
                      BusinessConfig.whatsappNumber,
                      message,
                    );
                    if (mounted) {
                      setState(() {
                        busy = false;
                        unavailable = !opened;
                      });
                    }
                  },
            icon: busy
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const AssetIcon('whatsapp', size: 24),
            label: const Text('Continue to WhatsApp'),
          ),
        ],
      ),
    );
  }
}
