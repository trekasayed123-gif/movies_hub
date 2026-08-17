import 'package:flutter/material.dart';


class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  double _minRating = 0;
  String _sortBy = 'download_count';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Filter')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Minimum Rating', style: TextStyle(fontWeight: FontWeight.bold)),
            Slider(
              value: _minRating,
              min: 0,
              max: 9,
              divisions: 9,
              label: _minRating.toStringAsFixed(0),
              onChanged: (value) => setState(() => _minRating = value),
            ),
            const SizedBox(height: 16),
            const Text('Sort By', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              children: [
                ChoiceChip(
                  label: const Text('Popular'),
                  selected: _sortBy == 'download_count',
                  onSelected: (_) => setState(() => _sortBy = 'download_count'),
                ),
                ChoiceChip(
                  label: const Text('Rating'),
                  selected: _sortBy == 'rating',
                  onSelected: (_) => setState(() => _sortBy = 'rating'),
                ),
                ChoiceChip(
                  label: const Text('Year'),
                  selected: _sortBy == 'year',
                  onSelected: (_) => setState(() => _sortBy = 'year'),
                ),
              ],
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // TODO: pass _minRating / _sortBy back to HomeCubit
                  Navigator.of(context).pop();
                },
                child: const Text('Apply'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
