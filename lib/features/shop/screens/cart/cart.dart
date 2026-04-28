import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/colors.dart';
import 'checkout.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Carrito de Compras', style: Theme.of(context).textTheme.headlineSmall)),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ElevatedButton(
          onPressed: () => Get.to(() => const CheckoutScreen()),
          child: const Text('Checkout \$250.00'),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(TSizes.defaultSpace),
        child: ListView.separated(
          shrinkWrap: true,
          itemCount: 4,
          separatorBuilder: (_, __) => const SizedBox(height: TSizes.spaceBtwSections),
          itemBuilder: (_, index) => const TCartItem(),
        ),
      ),
    );
  }
}

class TCartItem extends StatelessWidget {
  const TCartItem({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return Row(
      children: [
        // Image
        Container(
          width: 60,
          height: 60,
          padding: const EdgeInsets.all(TSizes.sm),
          decoration: BoxDecoration(
            color: dark ? TColors.dark : TColors.light,
            borderRadius: BorderRadius.circular(TSizes.sm),
          ),
          child: const Icon(Iconsax.image_copy),
        ),
        const SizedBox(width: TSizes.spaceBtwItems),

        // Title, Price, & Size
        Expanded(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Text('Nike', style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(width: TSizes.xs),
                  Icon(Icons.verified, color: TColors.primary, size: TSizes.iconXs),
                ],
              ),
              const Flexible(
                child: Text('Zapatos Deportivos Nike Air', maxLines: 1, overflow: TextOverflow.ellipsis),
              ),
              // Attributes
              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(text: 'Color ', style: Theme.of(context).textTheme.bodySmall),
                    TextSpan(text: 'Verde ', style: Theme.of(context).textTheme.bodyLarge),
                    TextSpan(text: 'Talla ', style: Theme.of(context).textTheme.bodySmall),
                    TextSpan(text: 'EU 34 ', style: Theme.of(context).textTheme.bodyLarge),
                  ],
                ),
              )
            ],
          ),
        ),

        // Add/Remove Buttons & Total Price
        Column(
          children: [
            const Text('\$250', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: TSizes.sm),
            Row(
              children: [
                _buildCircularButton(context, Iconsax.minus_copy, dark),
                const SizedBox(width: TSizes.spaceBtwItems),
                Text('2', style: Theme.of(context).textTheme.titleSmall),
                const SizedBox(width: TSizes.spaceBtwItems),
                _buildCircularButton(context, Iconsax.add_copy, dark, backgroundColor: TColors.primary, iconColor: TColors.textWhite),
              ],
            )
          ],
        )
      ],
    );
  }

  Widget _buildCircularButton(BuildContext context, IconData icon, bool dark, {Color? backgroundColor, Color? iconColor}) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: backgroundColor ?? (dark ? TColors.dark : TColors.light),
        borderRadius: BorderRadius.circular(100),
      ),
      child: Center(
        child: Icon(icon, color: iconColor ?? (dark ? TColors.textWhite : TColors.textPrimary), size: TSizes.iconSm),
      ),
    );
  }
}
