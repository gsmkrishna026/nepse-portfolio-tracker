import 'package:flutter/material.dart';

enum PortfolioSort { profit, value, name, date }

class PortfolioFilter extends StatelessWidget {
  final String searchText;

  final PortfolioSort selectedSort;

  final ValueChanged<String> onSearchChanged;

  final ValueChanged<PortfolioSort> onSortChanged;

  const PortfolioFilter({
    super.key,

    required this.searchText,

    required this.selectedSort,

    required this.onSearchChanged,

    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(12),

      child: Padding(
        padding: const EdgeInsets.all(12),

        child: Column(
          children: [
            TextField(
              controller: TextEditingController(text: searchText),

              decoration: const InputDecoration(
                labelText: "Search Company",

                prefixIcon: Icon(Icons.search),

                border: OutlineInputBorder(),
              ),

              onChanged: onSearchChanged,
            ),

            const SizedBox(height: 12),

            DropdownButtonFormField<PortfolioSort>(
              initialValue: selectedSort,

              decoration: const InputDecoration(
                labelText: "Sort By",

                border: OutlineInputBorder(),
              ),

              items: const [
                DropdownMenuItem(
                  value: PortfolioSort.profit,

                  child: Text("Highest Profit"),
                ),

                DropdownMenuItem(
                  value: PortfolioSort.value,

                  child: Text("Highest Value"),
                ),

                DropdownMenuItem(
                  value: PortfolioSort.name,

                  child: Text("Company Name"),
                ),

                DropdownMenuItem(
                  value: PortfolioSort.date,

                  child: Text("Purchase Date"),
                ),
              ],

              onChanged: (value) {
                if (value != null) {
                  onSortChanged(value);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
