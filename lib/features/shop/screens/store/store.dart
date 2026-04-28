import 'package:flutter/material.dart';
import '../../../../common/widgets/custom_shapes/containers/search_container.dart';
import '../../../../common/widgets/texts/section_heading.dart';
import '../../../../common/widgets/layouts/grid_layout.dart';
import '../../../../common/widgets/brands/brand_card.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/colors.dart';
import '../home/widgets/home_appbar.dart';

class StoreScreen extends StatelessWidget {
  const StoreScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 5,
      child: Scaffold(
        appBar: const THomeAppBar(),
        body: NestedScrollView(
          headerSliverBuilder: (_, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                automaticallyImplyLeading: false,
                pinned: true,
                floating: true,
                backgroundColor: Theme.of(context).brightness == Brightness.dark ? TColors.dark : TColors.light,
                expandedHeight: 440,
                flexibleSpace: Padding(
                  padding: const EdgeInsets.all(TSizes.defaultSpace),
                  child: ListView(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    children: [
                      const SizedBox(height: TSizes.spaceBtwItems),
                      const TSearchContainer(text: 'Buscar en la tienda...', showBorder: true, showBackground: false),
                      const SizedBox(height: TSizes.spaceBtwSections),

                      // Featured Brands
                      const TSectionHeading(title: 'Marcas Destacadas'),
                      const SizedBox(height: TSizes.spaceBtwItems / 1.5),

                      TGridLayout(
                        itemCount: 4,
                        mainAxisExtent: 80,
                        itemBuilder: (_, index) {
                          return const TBrandCard(showBorder: true);
                        },
                      )
                    ],
                  ),
                ),
                bottom: const TTabBar(
                  tabs: [
                    Tab(child: Text('Deportes')),
                    Tab(child: Text('Muebles')),
                    Tab(child: Text('Electrónica')),
                    Tab(child: Text('Ropa')),
                    Tab(child: Text('Cosméticos')),
                  ],
                ),
              )
            ];
          },
          body: const TabBarView(
            children: [
              Center(child: Text('Deportes')),
              Center(child: Text('Muebles')),
              Center(child: Text('Electrónica')),
              Center(child: Text('Ropa')),
              Center(child: Text('Cosméticos')),
            ],
          ),
        ),
      ),
    );
  }
}

class TTabBar extends StatelessWidget implements PreferredSizeWidget {
  const TTabBar({super.key, required this.tabs});
  final List<Widget> tabs;

  @override
  Widget build(BuildContext context) {
    final dark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: dark ? TColors.dark : TColors.light,
      child: TabBar(
        isScrollable: true,
        indicatorColor: TColors.primary,
        unselectedLabelColor: TColors.textSecondary,
        labelColor: dark ? TColors.textWhite : TColors.primary,
        tabs: tabs,
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
