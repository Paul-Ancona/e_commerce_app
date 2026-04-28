import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class TProductMetaData extends StatelessWidget {
  const TProductMetaData({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Price & Sale Price
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: TSizes.sm, vertical: TSizes.xs),
              decoration: BoxDecoration(
                color: TColors.secondary.withValues(alpha: 0.8),
                borderRadius: BorderRadius.circular(TSizes.sm),
              ),
              child: Text('25%', style: Theme.of(context).textTheme.labelLarge!.apply(color: Colors.black)),
            ),
            const SizedBox(width: TSizes.spaceBtwItems),
            Text('\$250', style: Theme.of(context).textTheme.titleSmall!.apply(decoration: TextDecoration.lineThrough)),
            const SizedBox(width: TSizes.spaceBtwItems),
            const Text('\$175', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 1.5),

        // Title
        const Text('Zapatos Deportivos Nike Air', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
        const SizedBox(height: TSizes.spaceBtwItems / 1.5),

        // Stock Status
        Row(
          children: [
            const Text('Estado:'),
            const SizedBox(width: TSizes.spaceBtwItems),
            Text('En Stock', style: Theme.of(context).textTheme.titleMedium!.apply(color: TColors.success)),
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems / 1.5),

        // Brand
        const Row(
          children: [
            Icon(Iconsax.shop_copy, size: 24),
            SizedBox(width: TSizes.xs),
            Text('Nike', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            SizedBox(width: TSizes.xs),
            Icon(Icons.verified, color: TColors.primary, size: TSizes.iconXs),
          ],
        ),
      ],
    );
  }
}
