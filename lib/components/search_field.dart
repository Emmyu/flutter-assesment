import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 12),
        filled: true,
        fillColor: Colors.grey[100],
        hintText: 'Search...',
        prefixIcon: const Icon(Icons.search),
        suffixIcon: SizedBox(
          height: 10,
          width: 10,
          child: GestureDetector(
            child: Center(
              child: Image.asset(
                'assets/icons/medcare_search_icon.png',
                height: 20,
                width: 20,
              ),
            ),
          ),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
