import 'package:ecommerce2/features/search/widget/custom_search.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(
  title: const Text(
    "Search",
    style: TextStyle(fontWeight: FontWeight.bold, color: Colors.white,fontSize: 30),
  ),
  centerTitle: true,
  elevation: 0,
  automaticallyImplyLeading: false,
  flexibleSpace: Container(
    decoration: const BoxDecoration(
      gradient: LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xff99068D),
          Color(0xff88078D),
          Color(0xff4D0A8E),
        ],
      ),
    ),
  ),
)
,
      body: SafeArea(child: CustomSearch()),
    );
  }
}