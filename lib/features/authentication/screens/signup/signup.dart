import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/colors.dart';

class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(TSizes.defaultSpace),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text('Crear cuenta', style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: TSizes.spaceBtwSections),

              // Form
              Form(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextFormField(
                            expands: false,
                            decoration: const InputDecoration(labelText: 'Nombre', prefixIcon: Icon(Iconsax.user_copy)),
                          ),
                        ),
                        const SizedBox(width: TSizes.spaceBtwInputFields),
                        Expanded(
                          child: TextFormField(
                            expands: false,
                            decoration: const InputDecoration(labelText: 'Apellido', prefixIcon: Icon(Iconsax.user_copy)),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: TSizes.spaceBtwInputFields),

                    // Username
                    TextFormField(
                      decoration: const InputDecoration(labelText: 'Usuario', prefixIcon: Icon(Iconsax.user_edit_copy)),
                    ),
                    const SizedBox(height: TSizes.spaceBtwInputFields),

                    // Email
                    TextFormField(
                      decoration: const InputDecoration(labelText: 'E-Mail', prefixIcon: Icon(Iconsax.direct_copy)),
                    ),
                    const SizedBox(height: TSizes.spaceBtwInputFields),

                    // Phone Number
                    TextFormField(
                      decoration: const InputDecoration(labelText: 'Teléfono', prefixIcon: Icon(Iconsax.call_copy)),
                    ),
                    const SizedBox(height: TSizes.spaceBtwInputFields),

                    // Password
                    TextFormField(
                      obscureText: true,
                      decoration: const InputDecoration(
                        labelText: 'Contraseña',
                        prefixIcon: Icon(Iconsax.password_check_copy),
                        suffixIcon: Icon(Iconsax.eye_slash_copy),
                      ),
                    ),
                    const SizedBox(height: TSizes.spaceBtwSections),

                    // Terms and conditions checkbox
                    Row(
                      children: [
                        SizedBox(width: 24, height: 24, child: Checkbox(value: true, onChanged: (value) {})),
                        const SizedBox(width: TSizes.spaceBtwItems),
                        Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(text: 'Acepto los ', style: Theme.of(context).textTheme.bodySmall),
                              TextSpan(text: 'Términos de Uso', style: Theme.of(context).textTheme.bodyMedium!.apply(
                                color: TColors.primary,
                                decoration: TextDecoration.underline,
                                decorationColor: TColors.primary,
                              )),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: TSizes.spaceBtwSections),

                    // Sign Up Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(onPressed: () => Get.back(), child: const Text('Crear Cuenta')),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
