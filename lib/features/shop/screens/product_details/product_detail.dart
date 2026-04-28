import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../utils/constants/sizes.dart';
import 'widgets/product_image_slider.dart';
import 'widgets/product_meta_data.dart';
import 'widgets/product_attributes.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../cart/cart.dart';
import '../cart/checkout.dart';

class ProductDetailScreen extends StatelessWidget {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: Container(
        padding: const EdgeInsets.symmetric(horizontal: TSizes.defaultSpace, vertical: TSizes.defaultSpace / 2),
        decoration: BoxDecoration(
          color: Theme.of(context).brightness == Brightness.dark ? Colors.black : Colors.white,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(TSizes.cardRadiusLg),
            topRight: Radius.circular(TSizes.cardRadiusLg),
          ),
        ),
        child: ElevatedButton(
          onPressed: () => Get.to(() => const CartScreen()),
          child: const Text('Añadir al Carrito'),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Product Image Slider
            TProductImageSlider(),

            // Product Details
            Padding(
              padding: EdgeInsets.only(right: TSizes.defaultSpace, left: TSizes.defaultSpace, bottom: TSizes.defaultSpace),
              child: Column(
                children: [
                  // Rating & Share
                  SizedBox(height: TSizes.spaceBtwItems),
                  
                  // Price, Title, Stock & Brand
                  TProductMetaData(),
                  SizedBox(height: TSizes.spaceBtwSections),

                  // Attributes (Colors & Sizes)
                  TProductAttributes(),
                  SizedBox(height: TSizes.spaceBtwSections),

                  // Checkout Button
                  SizedBox(width: double.infinity, child: ElevatedButton(onPressed: () => Get.to(() => const CheckoutScreen()), child: Text('Comprar ahora'))),
                  SizedBox(height: TSizes.spaceBtwSections),

                  // Description
                  TSectionHeading(title: 'Descripción', showActionButton: false),
                  SizedBox(height: TSizes.spaceBtwItems),
                  Text('Este es un texto de descripción del producto. Puedes usarlo para detallar las especificaciones y características principales del producto deportivo que estás ofreciendo en tu tienda e-commerce.'),
                  SizedBox(height: TSizes.spaceBtwSections),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
