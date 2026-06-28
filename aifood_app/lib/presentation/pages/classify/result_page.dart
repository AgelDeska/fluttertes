import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get_it/get_it.dart';
import '../../../domain/entities/food_item.dart';
import '../../../domain/usecases/history/save_consumption_usecase.dart';
import '../../../domain/repositories/food_repository.dart';

class ResultPage extends StatefulWidget {
  final Map<String, dynamic>? classification;

  const ResultPage({super.key, this.classification});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  final _portionController = TextEditingController(text: '100');
  final _searchController = TextEditingController();
  final _foodRepository = GetIt.instance<FoodRepository>();
  final _saveConsumptionUseCase = GetIt.instance<SaveConsumptionUseCase>();

  bool _isSearching = false;
  bool _isSaving = false;
  int? _selectedFoodId;
  List<FoodItem> _searchResults = [];
  String? _message;

  @override
  void initState() {
    super.initState();
    final predicted = widget.classification?['className'] as String?;
    if (predicted != null && predicted.isNotEmpty) {
      _searchController.text = predicted;
      _searchFood(predicted);
    }
  }

  @override
  void dispose() {
    _portionController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _searchFood(String query) async {
    setState(() {
      _isSearching = true;
      _searchResults = [];
      _selectedFoodId = null;
      _message = null;
    });

    final result = await _foodRepository.searchFood(query);
    result.fold(
      (failure) {
        setState(() {
          _message = failure.message;
          _isSearching = false;
        });
      },
      (foods) {
        setState(() {
          _searchResults = foods;
          _isSearching = false;
          if (foods.isEmpty) {
            _message = 'No matching food found for "$query"';
          }
        });
      },
    );
  }

  Future<void> _saveConsumption() async {
    if (_selectedFoodId == null) {
      setState(() {
        _message = 'Please select a food item first';
      });
      return;
    }

    setState(() {
      _isSaving = true;
      _message = null;
    });

    final portion = double.tryParse(_portionController.text) ?? 100.0;
    final result = await _saveConsumptionUseCase(
      foodId: _selectedFoodId!,
      portionGrams: portion,
      confidenceScore: (widget.classification?['confidence'] as double?) ?? 0.0,
    );

    result.fold(
      (failure) {
        setState(() {
          _message = failure.message;
          _isSaving = false;
        });
      },
      (_) {
        setState(() {
          _isSaving = false;
          _message = 'Consumption saved successfully';
        });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final predictions = (widget.classification?['predictions'] as List<dynamic>?) ?? [];
    final className = widget.classification?['className'] as String? ?? 'Unknown';
    final confidence = (widget.classification?['confidence'] as double?) ?? 0.0;

    return Scaffold(
      appBar: AppBar(title: const Text('Classification Result')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Detected food:', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 8),
              Text(className, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('${(confidence * 100).toStringAsFixed(1)}% confidence', style: const TextStyle(color: Colors.grey)),
              const SizedBox(height: 16),
              const Text('Top Predictions', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              ...predictions.map((item) {
                final label = item['class'] as String? ?? 'Unknown';
                final score = (item['confidence'] as double?) ?? 0.0;
                return ListTile(
                  title: Text(label),
                  trailing: Text('${(score * 100).toStringAsFixed(1)}%'),
                );
              }),
              const Divider(),
              const SizedBox(height: 8),
              const Text('Find matching food in database', style: TextStyle(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              TextFormField(
                controller: _searchController,
                decoration: const InputDecoration(
                  labelText: 'Search food label',
                  border: OutlineInputBorder(),
                ),
                onFieldSubmitted: _searchFood,
              ),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _isSearching ? null : () => _searchFood(_searchController.text),
                  child: _isSearching ? const CircularProgressIndicator(color: Colors.white) : const Text('Search Food'),
                ),
              ),
              const SizedBox(height: 16),
              if (_message != null) ...[
                Text(_message!, style: const TextStyle(color: Colors.red)),
                const SizedBox(height: 16),
              ],
              if (_searchResults.isNotEmpty) ...[
                const Text('Select a food item', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                RadioGroup<int>(
                  groupValue: _selectedFoodId,
                  onChanged: (value) {
                    setState(() {
                      _selectedFoodId = value;
                    });
                  },
                  child: Column(
                    children: _searchResults.map((food) {
                      return RadioListTile<int>(
                        title: Text(food.name),
                        subtitle: Text('${food.caloriesPer100g.toStringAsFixed(1)} kcal / 100g'),
                        value: food.id,
                      );
                    }).toList(),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              if (_selectedFoodId != null) ...[
                const Text('Portion (grams)', style: TextStyle(fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                TextFormField(
                  controller: _portionController,
                  decoration: const InputDecoration(border: OutlineInputBorder()),
                  keyboardType: TextInputType.number,
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _isSaving ? null : _saveConsumption,
                    child: _isSaving ? const CircularProgressIndicator(color: Colors.white) : const Text('Save Consumption'),
                  ),
                ),
              ],
              const SizedBox(height: 16),
              TextButton(
                onPressed: () => context.go('/manual-input'),
                child: const Text('Enter food manually instead'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
