import 'package:ecommerce2/features/Home/ProductProvider/get_all_products.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class CustomListView extends StatefulWidget {
  final Function(String) onCategorySelected;

  const CustomListView({super.key, required this.onCategorySelected});

  @override
  State<CustomListView> createState() => _CustomListViewState();
}

class _CustomListViewState extends State<CustomListView> {
  String? selectedCategory;

  @override
  Widget build(BuildContext context) {
    final productsProvider = Provider.of<ProductsProvider>(context);
    final categories = productsProvider.categories; // 👈 هنا هتاخد الكاتيجوري من البروفايدر

    if (productsProvider.isLoading) {
      return const Center(child: CircularProgressIndicator());
    }

    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: categories.length,
      separatorBuilder: (context, index) => SizedBox(width: 6.w),
      itemBuilder: (context, index) {
        final category = categories[index];
        final isSelected = selectedCategory == category;

        return GestureDetector(
          onTap: () {
            setState(() {
              selectedCategory = category;
            });
            widget.onCategorySelected(category);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 1000),
            curve: Curves.easeInOut,
            decoration: BoxDecoration(
              gradient: isSelected
                  ? const LinearGradient(
                      colors: [
                        Color(0xff99068D),
                        Color(0xff88078D),
                        Color(0xff4D0A8E),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    )
                  : null,
              color: isSelected ? null : Colors.grey[300],
              borderRadius: BorderRadius.circular(20),
              boxShadow: isSelected
                  ? [
                      BoxShadow(
                        color: Colors.purple.withOpacity(0.5),
                        blurRadius: 8,
                        offset: const Offset(0, 3),
                      ),
                    ]
                  : [],
            ),
            padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 1.2.h),
            child: Center(
              child: Text(
                category,
                style: TextStyle(
                  fontSize: 16.sp,
                  fontWeight: FontWeight.w600,
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
