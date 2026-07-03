import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../config/product_ids.dart';
import '../config/theme.dart';
import '../l10n/app_localizations.dart';
import '../l10n/language_provider.dart';
import '../models/purchase_result.dart';
import '../services/billing_service.dart';
import '../services/thank_you_letter_service.dart';
import '../services/username_validator.dart';
import '../services/wall_of_fame_repository.dart';
import '../widgets/comic_button.dart';
import '../widgets/halftone_background.dart';
import '../widgets/language_dropdown.dart';
import '../widgets/star_burst.dart';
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
    final l = AppLocalizations.of(context);

    if (!result.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result.error ?? l.purchaseFailed)),
      );
      return;
    }

    if (result.productId == ProductIds.donationOneEuro) {
      final languageCode = context.read<LanguageProvider>().locale.languageCode;
      final letter = await widget.letterService.nextLetter('', languageCode);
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
        SnackBar(content: Text(l.addedToWallOfFame)),
      );
    }
  }

  Future<void> _sendOneEuro() async {
    setState(() => _pendingProductId = ProductIds.donationOneEuro);
    await context.read<BillingService>().purchase(ProductIds.donationOneEuro);
  }

  Future<void> _submitWallOfFame() async {
    final l = AppLocalizations.of(context);
    final raw = _usernameController.text;
    final validationError = UsernameValidator.validate(raw);
    if (validationError != null) {
      setState(() => _usernameError = l.errorMessage(validationError));
      return;
    }

    final billing = context.read<BillingService>();
    if (!billing.available) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(l.billingUnavailable)),
      );
      return;
    }

    final username = raw.trim();
    final exists = await widget.wallOfFameRepository.nameExists(username);
    if (!mounted) return;
    if (exists) {
      setState(() => _usernameError = l.nameTaken);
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
    final l = AppLocalizations.of(context);

    return Scaffold(
      body: SafeArea(
        child: HalftoneBackground(
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const Align(
                alignment: Alignment.topRight,
                child: LanguageDropdown(),
              ),
              const SizedBox(height: 12),
              Text(
                l.appTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(
                l.subtitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: AppTheme.inkBlack.withValues(alpha: 0.6),
                    ),
              ),
              const SizedBox(height: 24),
              Center(
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    const StarBurst(size: 190),
                    ComicButton(
                      label: l.sendOneEuro,
                      icon: Icons.favorite_rounded,
                      loading: _pendingProductId == ProductIds.donationOneEuro,
                      onPressed: billing.available ? _sendOneEuro : null,
                    ),
                  ],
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
                        ? l.restoring
                        : l.restorePurchases,
                  ),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}
