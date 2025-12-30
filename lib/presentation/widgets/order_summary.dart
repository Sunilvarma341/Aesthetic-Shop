import 'package:flutter/material.dart';
import '../../core/theme/app_theme.dart';

/// Order summary widget
class OrderSummary extends StatelessWidget {
  final double subtotal;
  final double tax;
  final double discount;
  final double total;
  final String? couponCode;

  const OrderSummary({
    Key? key,
    required this.subtotal,
    required this.tax,
    required this.discount,
    required this.total,
    this.couponCode,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppTheme.radiusMedium),
      ),
      child: Padding(
        padding: const EdgeInsets.all(AppTheme.spacingMedium),
        child: Column(
          children: [
            // Subtotal
            _buildSummaryRow(context, 'Subtotal', subtotal, isTotal: false),
            const Divider(height: AppTheme.spacingMedium),

            // Tax
            _buildSummaryRow(context, 'Tax (10%)', tax, isTotal: false),

            // Discount (if applied)
            if (discount > 0) ...[
              const Divider(height: AppTheme.spacingMedium),
              _buildSummaryRow(
                context,
                'Discount${couponCode != null ? ' ($couponCode)' : ''}',
                -discount,
                isTotal: false,
                isDiscount: true,
              ),
            ],

            const Divider(height: AppTheme.spacingMedium),

            // Total
            _buildSummaryRow(context, 'Total', total, isTotal: true),
          ],
        ),
      ),
    );
  }

  /// Build summary row
  Widget _buildSummaryRow(
    BuildContext context,
    String label,
    double amount, {
    bool isTotal = false,
    bool isDiscount = false,
  }) {
    final textColor = isDiscount
        ? AppTheme.successColor
        : (isTotal ? AppTheme.primaryColor : AppTheme.textPrimaryColor);
    final textStyle = isTotal
        ? Theme.of(context).textTheme.titleLarge?.copyWith(
            color: textColor,
            fontWeight: FontWeight.bold,
          )
        : Theme.of(context).textTheme.bodyMedium?.copyWith(color: textColor);

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: textStyle),
        Text(
          '${isDiscount ? '-' : ''}${isDiscount ? '\$' : '\$'}${amount.abs().toStringAsFixed(2)}',
          style: textStyle,
        ),
      ],
    );
  }
}
