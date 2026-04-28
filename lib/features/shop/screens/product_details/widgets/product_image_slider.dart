import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';
import '../../../../../common/widgets/custom_shapes/curved_edges/curved_edges_widget.dart';

class TProductImageSlider extends StatelessWidget {
  const TProductImageSlider({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;

    return TCurvedEdgeWidget(
      child: Container(
        color: dark ? TColors.dark : TColors.light,
        child: Stack(
          children: [
            // Main Large Image
            const SizedBox(
              height: 400,
              child: Padding(
                padding: EdgeInsets.all(TSizes.defaultSpace * 2),
                child: Center(child: Icon(Iconsax.image_copy, size: 150)),
              ),
            ),

            // Image Slider
            Positioned(
              right: 0,
              bottom: 30,
              left: TSizes.defaultSpace,
              child: SizedBox(
                height: 80,
                child: ListView.separated(
                  shrinkWrap: true,
                  scrollDirection: Axis.horizontal,
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemCount: 6,
                  separatorBuilder: (_, __) => const SizedBox(width: TSizes.spaceBtwItems),
                  itemBuilder: (_, index) => Container(
                    width: 80,
                    decoration: BoxDecoration(
                      color: dark ? TColors.dark : TColors.lightContainer,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: TColors.primary),
                    ),
                    child: const Icon(Iconsax.image_copy),
                  ),
                ),
              ),
            ),

            // Appbar Icons
            const TAppBarWithIcons(),
          ],
        ),
      ),
    );
  }
}

class TAppBarWithIcons extends StatelessWidget {
  const TAppBarWithIcons({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace, vertical: TSizes.appBarHeight / 2),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(
            decoration: BoxDecoration(color: TColors.light.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(100)),
            child: IconButton(onPressed: () => Get.back(), icon: const Icon(Iconsax.arrow_left_copy, color: TColors.dark)),
          ),
          Container(
            decoration: BoxDecoration(color: TColors.light.withValues(alpha: 0.8), borderRadius: BorderRadius.circular(100)),
            child: IconButton(onPressed: () {}, icon: const Icon(Icons.favorite, color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
