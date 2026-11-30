import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../l10n/app_strings.dart';
import '../providers/premium_provider.dart';

class PremiumScreen extends StatelessWidget {
  final String? message;

  const PremiumScreen({super.key, this.message});

  static Future<void> open(BuildContext context, {String? message}) {
    return Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PremiumScreen(message: message),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final s = context.l10n;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(s.premium),
      ),
      body: Consumer<PremiumProvider>(
        builder: (context, premiumProvider, child) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text(
                s.upgradeToPremium,
                style: theme.textTheme.headlineSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message ?? s.premiumDescription,
                style: theme.textTheme.bodyLarge,
              ),
              const SizedBox(height: 16),
              _buildOfferCard(context, premiumProvider),
              const SizedBox(height: 16),
              _buildComparison(context),
              if (premiumProvider.error != null) ...[
                const SizedBox(height: 16),
                Text(
                  premiumProvider.error!,
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ],
            ],
          );
        },
      ),
    );
  }

  Widget _buildOfferCard(
    BuildContext context,
    PremiumProvider premiumProvider,
  ) {
    final s = context.l10n;
    final theme = Theme.of(context);
    final loading =
        premiumProvider.isLoading || premiumProvider.isPurchasePending;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.premiumLaunchOffer,
              style: theme.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              s.premiumPriceInfo(premiumProvider.premiumPrice),
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: loading || premiumProvider.isPremium
                    ? null
                    : premiumProvider.buyPremium,
                child: Text(
                  premiumProvider.isPremium
                      ? s.premiumActive
                      : loading
                          ? s.loading
                          : s.buyPremium,
                ),
              ),
            ),
            TextButton(
              onPressed: loading ? null : premiumProvider.restorePurchases,
              child: Text(s.restorePurchases),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildComparison(BuildContext context) {
    final s = context.l10n;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              s.freeVsPremium,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 12),
            _featureRow(context, false, s.freeContactsLimit),
            _featureRow(context, false, s.freeGoogleDriveLocked),
            _featureRow(context, false, s.freeStandardXlsxOnly),
            const Divider(height: 24),
            _featureRow(context, true, s.premiumUnlimitedContacts),
            _featureRow(context, true, s.premiumGoogleDrive),
            _featureRow(context, true, s.premiumAllXlsxStyles),
            _featureRow(context, true, s.premiumFutureUpdates),
          ],
        ),
      ),
    );
  }

  Widget _featureRow(BuildContext context, bool premium, String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            premium ? Icons.check_circle : Icons.lock_outline,
            size: 18,
            color: premium ? Colors.green : Theme.of(context).hintColor,
          ),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
