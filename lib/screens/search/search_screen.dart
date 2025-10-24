import 'package:flutter/material.dart';
import '../../core/constants/colors.dart';
import '../../data/models/product_model.dart';
import 'widgets/product_card.dart';
import 'widgets/search_bar.dart';

class SearchScreen extends StatelessWidget {
  const SearchScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ProductModel> products = [
      ProductModel(name: 'Krishna Statue', price: '\$10.00', image: '../assets/images/krishna.png'),
      ProductModel(name: 'Ganeche Idol', price: '\$18.00', image: '../assets/images/ganesh.png'),
      ProductModel(name: 'Tulsi Diya', price: '\$18.00', image: '../assets/images/diya.png'),
      ProductModel(name: 'Hans Man', price: '\$18.00', image: '../assets/images/hans.png'),
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.darkBlue,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: AppColors.gold),
          onPressed: () {},
        ),
        title: const Text('Search', style: TextStyle(color: AppColors.gold)),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const CustomSearchBar(),
            const SizedBox(height: 20),
            const Text(
              'Popular',
              style: TextStyle(
                color: AppColors.gold,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: GridView.builder(
                itemCount: products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.8,
                ),
                itemBuilder: (context, index) {
                  return ProductCard(product: products[index]);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
