import 'package:ecommerce2/features/Home/widgets/product_model.dart';
import 'package:ecommerce2/features/auth/login/widgets/custom_button.dart';
import 'package:ecommerce2/features/auth/login/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class DetailsPage extends StatelessWidget {
final Product product;
  const DetailsPage({
    super.key, required this.product,
  
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(product.image, height: 30.h, width: 150.w),
         SizedBox(height: 5.h),
            Text(
              product.name,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 2.h),
                  CustomText(
              text: "\$${product.price.toString()}",
              fontSize: 20.sp,
              color: Colors.orange,
            ),
          Row(
 
  mainAxisAlignment: MainAxisAlignment.end,
  children: [
    Icon(
      Icons.star,
      color: Colors.yellow,
      size: 20.sp,
    ),
    CustomText(text: product.rating.toString(), fontSize: 18.sp),
   CustomText(text: "(${product.count})", fontSize: 16.sp,color: Colors.grey,),
  ],
),
  SizedBox(height: 2.h),
Divider(thickness: 1,),  SizedBox(height: 2.h),
      Center(child: CustomButton(onPressed: (){
             addToCart(product);
print('added to cart');
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("${product.name} added to cart")),
        );

      }, text: "add to cart", backgraoundColor: Colors.black, textColor: Colors.white)),
            SizedBox(height: 2.h),
          ],
        ),
      ),
    );
  }
}
List cartItems = [];
void addToCart(Product product) {
  // ندور هل المنتج موجود أصلاً؟
  var existingItem = cartItems.firstWhere(
    (item) => item["name"] == product.name,
    
    orElse: () => null,
  );

  if (existingItem != null) {
    // لو موجود نزود الكمية
    existingItem["qty"] = existingItem["qty"] + 1;
  } else {
    // لو مش موجود نضيفه جديد
    cartItems.add({
      "name": product.name,
      "price": product.price,
      "image": product.image,
      "qty": 1,
    });
  }
}
