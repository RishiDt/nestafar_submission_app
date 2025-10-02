import 'package:flutter/material.dart';
import '../../domain/entities/order.dart';
import '../../core/constants/app_constants.dart';

class OrderSuccessPage extends StatelessWidget {
  final List<Order> orders;

  const OrderSuccessPage({Key? key, required this.orders}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(AppConstants.backgroundColor),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(AppConstants.paddingLarge),
          child: Column(
            children: [
              const Spacer(),
              _buildSuccessIcon(),
              const SizedBox(height: AppConstants.paddingLarge),
              _buildSuccessMessage(),
              const SizedBox(height: AppConstants.paddingLarge),
              _buildOrderSummary(),
              const Spacer(),
              _buildActionButtons(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSuccessIcon() {
    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: const Color(AppConstants.success).withOpacity(0.1),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.check_circle,
        size: 80,
        color: Color(AppConstants.success),
      ),
    );
  }

  Widget _buildSuccessMessage() {
    return Column(
      children: [
        Text(
          'Order Placed Successfully!',
          style: TextStyle(
            fontSize: AppConstants.fontSizeTitle,
            fontWeight: FontWeight.w700,
            color: const Color(AppConstants.textPrimary),
          ),
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: AppConstants.paddingSmall),
        Text(
          'Your delicious meal is being prepared',
          style: TextStyle(
            fontSize: AppConstants.fontSizeMedium,
            color: const Color(AppConstants.textSecondary),
          ),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }

  Widget _buildOrderSummary() {
    return Container(
      margin:
          const EdgeInsets.symmetric(horizontal: AppConstants.paddingMedium),
      padding: const EdgeInsets.all(AppConstants.paddingLarge),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total Amount',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeMedium,
                  color: const Color(AppConstants.textSecondary),
                ),
              ),
              Text(
                '\$${orders.fold<double>(0, (s, o) {
                  return s + o.total;
                }).toStringAsFixed(2)}',
                style: TextStyle(
                  fontSize: AppConstants.fontSizeLarge,
                  fontWeight: FontWeight.w700,
                  color: const Color(AppConstants.primaryColor),
                ),
              ),
            ],
          ),
          if (orders.first.estimatedDeliveryTime != null) ...[
            const SizedBox(height: AppConstants.paddingMedium),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Estimated Delivery',
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeMedium,
                    color: const Color(AppConstants.textSecondary),
                  ),
                ),
                Text(
                  _formatTime(orders.fold<DateTime?>(DateTime.now(), (s, o) {
                    return s?.add(
                        o.estimatedDeliveryTime?.difference(DateTime.now()) ??
                            Duration.zero);
                  })!),
                  style: TextStyle(
                    fontSize: AppConstants.fontSizeMedium,
                    fontWeight: FontWeight.w600,
                    color: const Color(AppConstants.textPrimary),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildActionButtons(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {
              Navigator.popUntil(context, (route) => route.isFirst);
            },
            child: const Text('Continue Shopping'),
          ),
        ),
        const SizedBox(height: AppConstants.paddingMedium),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              // Track order functionality would go here
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Order tracking feature coming soon!'),
                ),
              );
            },
            style: OutlinedButton.styleFrom(
              side: const BorderSide(color: Color(AppConstants.primaryColor)),
            ),
            child: Text(
              'Track Order',
              style: TextStyle(
                color: const Color(AppConstants.primaryColor),
              ),
            ),
          ),
        ),
      ],
    );
  }

  String _formatTime(DateTime time) {
    final hour = time.hour;
    final minute = time.minute;
    final amPm = hour >= 12 ? 'PM' : 'AM';
    final displayHour = hour > 12
        ? hour - 12
        : hour == 0
            ? 12
            : hour;
    return '${displayHour.toString().padLeft(2, '0')}:${minute.toString().padLeft(2, '0')} $amPm';
  }
}
