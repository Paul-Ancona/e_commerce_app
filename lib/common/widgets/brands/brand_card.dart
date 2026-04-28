import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../utils/constants/colors.dart';
import '../../../../utils/constants/sizes.dart';
import '../custom_shapes/containers/circular_container.dart';

class TBrandCard extends StatelessWidget {
  const TBrandCard({
    super.key,
    required this.showBorder,
    this.onTap,
  });

  final bool showBorder;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(TSizes.sm),
        decoration: BoxDecoration(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(TSizes.cardRadiusLg),
          border: showBorder ? Border.all(color: TColors.borderPrimary) : null,
        ),
        child: Row(
          children: [
            // Icon
            Flexible(
              child: TCircularContainer(
                backgroundColor: Colors.transparent,
                child: const Icon(Iconsax.shop_copy, color: TColors.primary, size: TSizes.iconLg),
              ),
            ),
            const SizedBox(width: TSizes.spaceBtwItems / 2),

            // Text
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Row(
                    children: [
                      Text('Nike', overflow: TextOverflow.ellipsis, style: TextStyle(fontWeight: FontWeight.bold)),
                      SizedBox(width: TSizes.xs),
                      Icon(Icons.verified, color: TColors.primary, size: TSizes.iconXs),
                    ],
                  ),
                  Text(
                    '256 Productos',
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.labelMedium,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
