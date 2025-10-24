import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.lightBlue,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12),
      child: const TextField(
        style: TextStyle(color: AppColors.gold),
        decoration: InputDecoration(
          icon: Icon(Icons.search, color: AppColors.gold),
          hintText: 'Search',
          hintStyle: TextStyle(color: AppColors.gold),
          border: InputBorder.none,
        ),
      ),
    );
  }
}
