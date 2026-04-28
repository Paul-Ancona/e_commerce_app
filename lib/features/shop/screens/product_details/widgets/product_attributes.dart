import 'package:flutter/material.dart';
import '../../../../../utils/constants/colors.dart';
import '../../../../../utils/constants/sizes.dart';

class TProductAttributes extends StatelessWidget {
  const TProductAttributes({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Colors
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Colores', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: TSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                _buildChoiceChip(context, 'Verde', TColors.success, true),
                _buildChoiceChip(context, 'Azul', TColors.info, false),
                _buildChoiceChip(context, 'Rojo', TColors.error, false),
              ],
            )
          ],
        ),
        const SizedBox(height: TSizes.spaceBtwItems),

        // Sizes
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Tallas', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: TSizes.spaceBtwItems / 2),
            Wrap(
              spacing: 8,
              children: [
                _buildChoiceChip(context, 'EU 34', null, true),
                _buildChoiceChip(context, 'EU 36', null, false),
                _buildChoiceChip(context, 'EU 38', null, false),
              ],
            )
          ],
        )
      ],
    );
  }

  Widget _buildChoiceChip(BuildContext context, String text, Color? color, bool selected) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    
    return Theme(
      data: Theme.of(context).copyWith(canvasColor: Colors.transparent),
      child: ChoiceChip(
        label: color != null ? const SizedBox() : Text(text),
        selected: selected,
        onSelected: (value) {},
        labelStyle: TextStyle(color: selected ? Colors.white : (dark ? Colors.white : Colors.black)),
        avatar: color != null ? Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(color: color, shape: BoxShape.circle),
        ) : null,
        shape: color != null ? const CircleBorder() : null,
        labelPadding: color != null ? const EdgeInsets.all(0) : null,
        padding: color != null ? const EdgeInsets.all(0) : null,
        backgroundColor: color ?? (dark ? TColors.dark : Colors.white),
        selectedColor: color ?? TColors.primary,
      ),
    );
  }
}
