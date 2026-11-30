import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../l10n/app_strings.dart';
import '../providers/premium_provider.dart';
import '../providers/xlsx_style_provider.dart';
import 'premium_screen.dart';

class XlsxStyleScreen extends StatelessWidget {
  const XlsxStyleScreen({super.key});

  Color _fromHex(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }

  @override
  Widget build(BuildContext context) {
    final styleProvider = Provider.of<XlsxStyleProvider>(context);
    final premiumProvider = Provider.of<PremiumProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.xlsxExportStylePremium),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: XlsxStyleConfig.styles.length,
        itemBuilder: (context, index) {
          final config = XlsxStyleConfig.styles[index];
          final isSelected = config.style == styleProvider.currentStyle;
          final isLocked = !premiumProvider.isPremium &&
              config.style != XlsxExportStyle.standard;

          return Card(
            margin: const EdgeInsets.only(bottom: 24),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(
                color: isSelected
                    ? Theme.of(context).primaryColor
                    : Colors.transparent,
                width: 2,
              ),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () {
                if (isLocked) {
                  PremiumScreen.open(
                    context,
                    message: context.l10n.xlsxStylePremiumMessage,
                  );
                  return;
                }
                styleProvider.setStyle(config.style);
              },
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          context.l10n.xlsxStyleName(config.name),
                          style: Theme.of(context)
                              .textTheme
                              .titleMedium
                              ?.copyWith(fontWeight: FontWeight.bold),
                        ),
                        if (isLocked)
                          Icon(
                            Icons.lock_outline,
                            color: Theme.of(context).hintColor,
                          )
                        else if (isSelected)
                          Icon(Icons.check_circle,
                              color: Theme.of(context).primaryColor),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildExcelSimulation(context, config),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExcelSimulation(BuildContext context, XlsxStyleConfig config) {
    final headerBg = _fromHex(config.headerBgHex);
    final headerFont = _fromHex(config.headerFontHex);
    final bodyBg =
        config.bodyBgHex != null ? _fromHex(config.bodyBgHex!) : Colors.white;
    final bodyFont = _fromHex(config.bodyFontHex);

    Widget buildCell(String text, bool isHeader) {
      return Container(
        decoration: BoxDecoration(
          color: isHeader ? headerBg : bodyBg,
          border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
        ),
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        alignment: Alignment.centerLeft,
        child: Text(
          text,
          style: TextStyle(
            color: isHeader ? headerFont : bodyFont,
            fontWeight: isHeader ? FontWeight.bold : FontWeight.normal,
            fontSize: 12,
          ),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      );
    }

    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Colors.grey.withValues(alpha: 0.5)),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(flex: 1, child: buildCell('ID', true)),
                Expanded(
                  flex: 2,
                  child: buildCell(context.l10n.firstName, true),
                ),
                Expanded(flex: 2, child: buildCell(context.l10n.phone, true)),
              ],
            ),
            Row(
              children: [
                Expanded(flex: 1, child: buildCell('1', false)),
                Expanded(flex: 2, child: buildCell('John', false)),
                Expanded(flex: 2, child: buildCell('+1 555-0198', false)),
              ],
            ),
            Row(
              children: [
                Expanded(flex: 1, child: buildCell('2', false)),
                Expanded(flex: 2, child: buildCell('Anna', false)),
                Expanded(flex: 2, child: buildCell('+44 123-4567', false)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
