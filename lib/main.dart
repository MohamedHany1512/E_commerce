import 'package:ecommerce2/features/Cart/cart_screen.dart';
import 'package:ecommerce2/features/DetailsPage/details_page.dart';
import 'package:ecommerce2/features/Home/ProductProvider/get_all_products.dart';
import 'package:ecommerce2/features/Home/home_page.dart';
import 'package:ecommerce2/features/Home/widgets/product_model.dart';
import 'package:ecommerce2/features/auth/Register/provider/register_provider.dart';
import 'package:ecommerce2/features/auth/Register/register.dart';
import 'package:ecommerce2/features/auth/login/login.dart';
import 'package:ecommerce2/features/auth/login/provider/auth_provider.dart';
import 'package:ecommerce2/features/search/provider/search_provider.dart';
import 'package:ecommerce2/features/search/search_page.dart';
import 'package:ecommerce2/features/starting/starting_screen.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:responsive_sizer/responsive_sizer.dart';


void main() {
   
  runApp(
    
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LoginProvider()),
          ChangeNotifierProvider(create: (_) => ProductsProvider()),
          ChangeNotifierProvider(create: (_) => SearchProvider()),
          ChangeNotifierProvider(create: (_) => RegisterProvider()),
      ],
       
          
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      
      builder: (p0, p2, p3) {
        return MaterialApp(
          routes:  {
            'starting': (context) => const StartingScreen(),
            'login': (context) => const Login(),
            'home': (context) =>  HomePage(),
            'productDetails': (context) =>  DetailsPage(product: ModalRoute.of(context)!.settings.arguments as Product),
            'cart': (context) =>  CartScreen(),
                'search': (context) =>  SearchPage(),
                'register': (context) => const Register(),
          },
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            body: StartingScreen()
          ),
        );
      },
    );
  }
}
