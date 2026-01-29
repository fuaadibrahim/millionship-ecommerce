import 'package:flutter/material.dart';
import 'model/product_filter_model.dart';

class FilterBottomSheet extends StatefulWidget {
  final ProductFilter currentFilter;
  final ValueChanged<ProductFilter> onApply;

  const FilterBottomSheet({
    super.key,
    required this.currentFilter,
    required this.onApply,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late String selectedCategory;
  late double maxPrice;

  final List<String> categories = [
    'All',
    'smartphones',
    'laptops',
    'fragrances',
    'skincare',
    'groceries',
  ];

  @override
  void initState() {
    super.initState();
    selectedCategory = widget.currentFilter.category;
    maxPrice = widget.currentFilter.maxPrice == double.infinity
        ? 5000
        : widget.currentFilter.maxPrice;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            'Filters',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 20),

          /// CATEGORY
          DropdownButtonFormField<String>(
            value: selectedCategory,
            decoration: const InputDecoration(labelText: 'Category'),
            items: categories
                .map(
                  (c) => DropdownMenuItem(
                    value: c,
                    child: Text(c),
                  ),
                )
                .toList(),
            onChanged: (value) =>
                setState(() => selectedCategory = value!),
          ),

          const SizedBox(height: 20),

          /// PRICE
          Text('Max Price: ₹${maxPrice.toInt()}'),
          Slider(
            min: 0,
            max: 5000,
            divisions: 50,
            value: maxPrice,
            onChanged: (value) =>
                setState(() => maxPrice = value),
          ),

          const SizedBox(height: 24),

          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () {
                    widget.onApply(const ProductFilter());
                    Navigator.pop(context);
                  },
                  child: const Text('Clear'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: ElevatedButton(
                  onPressed: () {
                    widget.onApply(
                      ProductFilter(
                        searchQuery:
                            widget.currentFilter.searchQuery,
                        category: selectedCategory,
                        maxPrice: maxPrice,
                      ),
                    );
                    Navigator.pop(context);
                  },
                  child: const Text('Apply'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
