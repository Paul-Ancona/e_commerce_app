import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';

import 'package:get/get.dart';
import '../../../../../features/shop/screens/product_details/product_detail.dart';

class TProductCardVertical extends StatelessWidget {
  const TProductCardVertical({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () => Get.to(() => const ProductDetailScreen()),
      child: Container(
        width: 180,
        padding: const EdgeInsets.all(1),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(color: TColors.dark.withValues(alpha: 0.1), blurRadius: 50, spreadRadius: 7, offset: const Offset(0, 2))
          ],
          borderRadius: BorderRadius.circular(TSizes.productImageRadius),
          color: dark ? TColors.dark : TColors.lightContainer,
        ),
        child: Column(
          children: [
            // Thumbnail, Wishlist Button, Discount Tag
            Container(
              height: 180,
              padding: const EdgeInsets.all(TSizes.sm),
              decoration: BoxDecoration(
                color: dark ? TColors.dark : TColors.light,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(TSizes.productImageRadius),
                  topRight: Radius.circular(TSizes.productImageRadius),
                ),
              ),
              child: Stack(
                children: [
                  // Thumbnail placeholder
                  const Center(child: Icon(Iconsax.image_copy, size: 80, color: Colors.grey)),

                  // Sale Tag
                  Positioned(
                    top: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: TSizes.sm, vertical: TSizes.xs),
                      decoration: BoxDecoration(
                        color: TColors.secondary.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(TSizes.sm),
                      ),
                      child: Text('25%', style: Theme.of(context).textTheme.labelLarge!.apply(color: Colors.black)),
                    ),
                  ),

                  // Favorite Icon Button
                  Positioned(
                    top: 0,
                    right: 0,
                    child: Container(
                      decoration: BoxDecoration(
                        color: dark ? TColors.dark.withValues(alpha: 0.9) : TColors.light.withValues(alpha: 0.9),
                        borderRadius: BorderRadius.circular(100),
                      ),
                      child: IconButton(onPressed: () {}, icon: const Icon(Icons.favorite, color: Colors.red)),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: TSizes.spaceBtwItems / 2),

            // Details
            const Padding(
              padding: EdgeInsets.only(left: TSizes.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Zapatos Nike Air', overflow: TextOverflow.ellipsis, maxLines: 2, style: TextStyle(fontWeight: FontWeight.bold)),
                  SizedBox(height: TSizes.spaceBtwItems / 2),
                  Row(
                    children: [
                      Text('Nike', overflow: TextOverflow.ellipsis, maxLines: 1),
                      SizedBox(width: TSizes.xs),
                      Icon(Icons.verified, color: TColors.primary, size: TSizes.iconXs),
                    ],
                  ),
                ],
              ),
            ),

            const Spacer(),

            // Price Row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: TSizes.sm),
                  child: Text('\$35.0', maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ),
                Container(
                  decoration: const BoxDecoration(
                    color: TColors.primary,
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(TSizes.cardRadiusMd),
                      bottomRight: Radius.circular(TSizes.productImageRadius),
                    ),
                  ),
                  child: const SizedBox(
                    width: TSizes.iconLg * 1.2,
                    height: TSizes.iconLg * 1.2,
                    child: Center(child: Icon(Iconsax.add_copy, color: TColors.textWhite)),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
