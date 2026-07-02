import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/product_ids.dart';
import '../models/purchase_result.dart';
import '../services/billing_service.dart';
import '../services/thank_you_letter_service.dart';
import '../services/username_validator.dart';
import '../services/wall_of_fame_repository.dart';
import '../widgets/cute_button.dart';
import '../widgets/thank_you_letter_sheet.dart';
import '../widgets/wall_of_fame_cta_card.dart';
import '../widgets/wishlist_card.dart';
import 'wall_of_fame_screen.dart';

class LandingScreen extends StatefulWidget {
  final WallOfFameRepository wallOfFameRepository;
  final ThankYouLetterService letterService;

  LandingScreen({
    super.key,
    WallOfFameRepository? wallOfFameRepository,
    ThankYouLetterService? letterService,
  })  : wallOfFameRepository = wallOfFameRepository ?? LocalWallOfFameRepository(),
        letterService = letterService ?? ThankYouLetterService();

  @override
  State<LandingScreen> createState() => _LandingScreenState();
}

class _LandingScreenState extends State<LandingScreen> {
  final TextEditingController _usernameController = TextEditingController();
  StreamSubscription<PurchaseResult>? _purchaseSub;

  String? _pendingProductId;
  String? _usernameError;
  String? _pendingUsername;

  @override
  void initState() {
    super.initState();
    _purchaseSub =
        context.read<BillingService>().purchaseUpdates.listen(_onPurchase);
  }

  @override
  void dispose() {
    _purchaseSub?.cancel();
    _usernameController.dispose();
    super.dispose();
  }

  Future<void> _onPurchase(PurchaseResult result) async {
    if (!mounted) return;
    setState(() => _pendingProductId = null);

    if (!result.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.error ?? 'Purchase failed.')),
      );
      return;
    }

    if (result.productId == ProductIds.donationOneEuro) {
      final letter = await widget.letterService.nextLetter('friend');
      if (!mounted) return;
      await showThankYouLetterSheet(context, letter);
    } else if (result.productId == ProductIds.wallOfFameLifetime) {
      final username = _pendingUsername;
      if (username != null) {
        await widget.wallOfFameRepository.claim(
          username: username,
          productId: ProductIds.wallOfFameLifetime,
          purchaseToken: result.purchaseToken,
        );
      }
      _usernameController.clear();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("You're on the Wall of Fame!")),
      );
    }
  }

  Future<void> _sendOneEuro() async {
    setState(() => _pendingProductId = ProductIds.donationOneEuro);
    await context.read<BillingService>().purchase(ProductIds.donationOneEuro);
  }

  Future<void> _submitWallOfFame() async {
    final raw = _usernameController.text;
    final validationError = UsernameValidator.validate(raw);
    if (validationError != null) {
      setState(() => _usernameError = validationError);
      return;
    }

    final billing = context.read<BillingService>();
    if (!billing.available) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Billing is unavailable right now.')),
      );
      return;
    }

    final username = raw.trim();
    final exists = await widget.wallOfFameRepository.nameExists(username);
    if (!mounted) return;
    if (exists) {
      setState(() => _usernameError = 'That name is already taken.');
      return;
    }

    setState(() {
      _usernameError = null;
      _pendingUsername = username;
      _pendingProductId = ProductIds.wallOfFameLifetime;
    });
    await billing.purchase(ProductIds.wallOfFameLifetime);
  }

  Future<void> _restorePurchases() async {
    await context.read<BillingService>().restorePurchases();
  }

  void _openWallOfFame() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            WallOfFameScreen(repository: widget.wallOfFameRepository),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final billing = context.watch<BillingService>();

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const SizedBox(height: 12),
            Text(
              'Please, give me 1 euro',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 10),
            Text(
              "You'll get a motivational, emotional, funny thank you letter.",
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: Colors.grey.shade600,
                  ),
            ),
            const SizedBox(height: 24),
            Center(
              child: CuteButton(
                label: 'Send 1 euro',
                icon: Icons.favorite_rounded,
                loading: _pendingProductId == ProductIds.donationOneEuro,
                onPressed: billing.available ? _sendOneEuro : null,
              ),
            ),
            const SizedBox(height: 28),
            const WishlistCard(),
            const SizedBox(height: 20),
            WallOfFameCtaCard(
              controller: _usernameController,
              errorText: _usernameError,
              busy: _pendingProductId == ProductIds.wallOfFameLifetime,
              alreadyOwned: billing.ownsWallOfFame,
              onSubmit: _submitWallOfFame,
              onOpenWallOfFame: _openWallOfFame,
            ),
            const SizedBox(height: 8),
            Center(
              child: TextButton(
                onPressed: billing.state == BillingState.restoring
                    ? null
                    : _restorePurchases,
                child: Text(
                  billing.state == BillingState.restoring
                      ? 'Restoring...'
                      : 'Restore purchases',
                ),
              ),
            ),
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}
