// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../data/business_config.dart';
import '../../services/native_handoff.dart';
import '../../core/theme/brand.dart';
import '../../widgets/asset_icon.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});
  Future<void> _call(BuildContext context) async {
    if (!await NativeHandoff.call(BusinessConfig.phone) && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'A phone app is unavailable. Call ${BusinessConfig.phone}.',
          ),
        ),
      );
    }
  }

  Future<void> _whatsapp(BuildContext context) async {
    if (!await NativeHandoff.openWhatsApp(
          BusinessConfig.whatsappNumber,
          'Hello ${BusinessConfig.name}!',
        ) &&
        context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'WhatsApp is unavailable. You can call ${BusinessConfig.phone}.',
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) => CustomScrollView(
    slivers: [
      const SliverAppBar(pinned: true, title: Text('Contact us')),
      SliverPadding(
        padding: const EdgeInsets.all(20),
        sliver: SliverList(
          delegate: SliverChildListDelegate([
            Center(
              child: Column(
                children: [
                  const BrandMark(size: 82),
                  const SizedBox(height: 14),
                  Text(
                    BusinessConfig.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                    ),
                  ),
                  const Text(
                    BusinessConfig.slogan,
                    style: TextStyle(color: blush, fontStyle: FontStyle.italic),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            Card(
              child: ListTile(
                leading: const AssetIcon('location', semanticLabel: 'Location'),
                title: const Text('Our bakery'),
                subtitle: const Text(BusinessConfig.address),
              ),
            ),
            Card(
              child: ListTile(
                leading: const AssetIcon('call', semanticLabel: 'Telephone'),
                title: const Text('Business telephone'),
                subtitle: const Text(BusinessConfig.phone),
              ),
            ),
            const SizedBox(height: 12),
            FilledButton.icon(
              onPressed: () => _call(context),
              icon: const AssetIcon('call', semanticLabel: 'Call'),
              label: const Text('Call us'),
            ),
            OutlinedButton.icon(
              onPressed: () => _whatsapp(context),
              icon: const AssetIcon('whatsapp', semanticLabel: 'WhatsApp'),
              label: const Text('Chat on WhatsApp'),
            ),
            const SizedBox(height: 18),
            const Text(
              'We look forward to making your day a little sweeter.',
              textAlign: TextAlign.center,
              style: TextStyle(color: cocoa),
            ),
          ]),
        ),
      ),
    ],
  );
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: const BakeryBackButton(),
      automaticallyImplyLeading: false,
      title: const Text('About us'),
    ),
    body: ListView(
      padding: const EdgeInsets.all(22),
      children: [
        const Center(child: BrandMark(size: 90)),
        const SizedBox(height: 18),
        const Text(
          BusinessConfig.name,
          textAlign: TextAlign.center,
          style: TextStyle(fontWeight: FontWeight.w800, fontSize: 21),
        ),
        const Text(
          BusinessConfig.slogan,
          textAlign: TextAlign.center,
          style: TextStyle(color: blush, fontStyle: FontStyle.italic),
        ),
        const SizedBox(height: 22),
        const Text(
          '${BusinessConfig.name} is based at the listed address in Benin City. Browse this illustrative catalogue, then contact the bakery to confirm product options, prices and availability.',
          style: TextStyle(height: 1.6),
        ),
        const SizedBox(height: 18),
        const Text(
          BusinessConfig.address,
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        const SizedBox(height: 6),
        const Text(BusinessConfig.phone),
      ],
    ),
  );
}

class PrivacyPage extends StatelessWidget {
  const PrivacyPage({super.key});
  static const policy =
      '''Privacy Policy

${BusinessConfig.name}
Last updated: 9 December 2026

This app provides a locally stored bakery catalogue and an optional way to prepare an order enquiry. It does not create customer accounts or request registration. It has no analytics or advertising trackers, customer database, or bakery server upload. Cart contents and optional checkout instructions are held temporarily in memory on your device and are cleared when the app closes. The app does not keep order history or collect device identifiers.

WhatsApp is an external service. If you choose to open WhatsApp and press Send, the message shown for your review, including any optional instructions you added, is shared with WhatsApp and ${BusinessConfig.name}. The app does not send the message for you. WhatsApp's own privacy terms apply to its service. A call button opens your device's dialler with the business number; you choose whether to place a call.

For privacy questions, contact ${BusinessConfig.name} at ${BusinessConfig.address} or ${BusinessConfig.phone}.''';
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: const BakeryBackButton(),
      automaticallyImplyLeading: false,
      title: const Text('Privacy policy'),
    ),
    body: SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: const SelectableText(policy, style: TextStyle(height: 1.65)),
    ),
  );
}

class MorePage extends StatelessWidget {
  const MorePage({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      leading: const BakeryBackButton(),
      automaticallyImplyLeading: false,
      title: const Text('Business information'),
    ),
    body: ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Card(
          child: ListTile(
            leading: const BrandMark(size: 44),
            title: const Text('About the bakery'),
            subtitle: const Text('Our story and location'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const AboutPage()),
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const AssetIcon('privacy', semanticLabel: 'Privacy'),
            title: const Text('Privacy policy'),
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const PrivacyPage()),
            ),
          ),
        ),
      ],
    ),
  );
}
