import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../../utils/constants/colors.dart';
import 'package:get/get.dart';
import '../../cart/cart.dart';

class THomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const THomeAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Buen día para comprar', style: Theme.of(context).textTheme.labelMedium!.apply(color: TColors.textSecondary)),
            Text('Paul', style: Theme.of(context).textTheme.headlineSmall!.apply(color: TColors.textWhite)),
          ],
        ),
        actions: [
          Stack(
            children: [
              IconButton(onPressed: () => Get.to(() => const CartScreen()), icon: const Icon(Iconsax.shopping_bag_copy, color: TColors.textWhite)),
              Positioned(
                right: 0,
                top: 0,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(100)),
                  child: Center(
                    child: Text('2', style: Theme.of(context).textTheme.labelLarge!.apply(color: TColors.textWhite, fontSizeFactor: 0.8)),
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(56.0); // TSizes.appBarHeight
}
