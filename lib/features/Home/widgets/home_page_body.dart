import 'package:ecommerce2/features/Home/ProductProvider/get_all_products.dart';
import 'package:ecommerce2/features/Home/widgets/custom_list_view.dart';
import 'package:ecommerce2/features/Home/widgets/custom_logo.dart';
import 'package:ecommerce2/features/Home/widgets/product_card.dart';
import 'package:ecommerce2/features/auth/login/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class HomePageBody extends StatefulWidget {
  const HomePageBody({super.key});

  @override
  State<HomePageBody> createState() => _HomePageBodyState();
}

class _HomePageBodyState extends State<HomePageBody> {
  @override
  void initState() {
    super.initState();
    // استدعاء المنتجات عند فتح الصفحة
    Future.microtask(() =>
        Provider.of<ProductsProvider>(context, listen: false).fetchProducts());
  }

  @override

  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: productsProvider.isLoading
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                children: [
             
                  // Logo
                  Padding(
                    padding: const EdgeInsets.all(20),
                    child: SizedBox(
                      height: 20.h,
                      child: CustomLogo(),
                    ),
                  ),

                  SizedBox(height: 3.h),

                  // Horizontal List (Categories)
                  SizedBox(
                    height: 5.h,
                    child: CustomListView(
                      onCategorySelected: (cat) =>
                          productsProvider.filterByCategory(cat),
                    ),
                  ),

                  SizedBox(height: 2.h),

                  Align(
                    alignment: Alignment.centerLeft,
                    child: CustomText(text: 'Products', fontSize: 5.w),
                  ),

                  SizedBox(height: 2.h),

                  // Products Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      childAspectRatio: 3 / 4,
                    ),
                    itemCount: productsProvider.filteredProducts.length,
                    itemBuilder: (context, index) {
                      final product =
                          productsProvider.filteredProducts[index];
                      return ProductCard(product: product);
                    },
                  ),
                ],
              ),
      ),
    );
  }
}
