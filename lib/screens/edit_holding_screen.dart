import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/holding.dart';
import '../providers/live_portfolio_provider.dart';
import '../providers/portfolio_provider.dart';

class EditHoldingScreen extends ConsumerStatefulWidget {
  final Holding holding;
  final int index;

  const EditHoldingScreen({
    super.key,
    required this.holding,
    required this.index,
  });

  @override
  ConsumerState<EditHoldingScreen> createState() => _EditHoldingScreenState();
}

class _EditHoldingScreenState extends ConsumerState<EditHoldingScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _quantityController;
  late TextEditingController _buyPriceController;

  DateTime? _buyDate;

  @override
  void initState() {
    super.initState();

    _quantityController = TextEditingController(
      text: widget.holding.quantity.toString(),
    );

    _buyPriceController = TextEditingController(
      text: widget.holding.buyPrice.toString(),
    );

    _buyDate = widget.holding.buyDate;
  }

  @override
  void dispose() {
    _quantityController.dispose();
    _buyPriceController.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _buyDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );

    if (selected != null) {
      setState(() {
        _buyDate = selected;
      });
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final updatedHolding = widget.holding.copyWith(
      quantity: int.parse(_quantityController.text),

      buyPrice: double.parse(_buyPriceController.text),

      buyDate: _buyDate,
    );

    await ref
        .read(portfolioProvider.notifier)
        .updateHolding(widget.index, updatedHolding);

    ref.invalidate(livePortfolioProvider);

    if (mounted) {
      Navigator.pop(context, true);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Holding")),

      body: Form(
        key: _formKey,

        child: ListView(
          padding: const EdgeInsets.all(16),

          children: [
            Text(
              widget.holding.symbol,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            TextFormField(
              controller: _quantityController,

              keyboardType: TextInputType.number,

              decoration: const InputDecoration(
                labelText: "Quantity",
                border: OutlineInputBorder(),
              ),

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter quantity";
                }

                if (int.tryParse(value) == null) {
                  return "Invalid quantity";
                }

                return null;
              },
            ),

            const SizedBox(height: 16),

            TextFormField(
              controller: _buyPriceController,

              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),

              decoration: const InputDecoration(
                labelText: "Buy Price",
                border: OutlineInputBorder(),
              ),

              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Enter buy price";
                }

                if (double.tryParse(value) == null) {
                  return "Invalid price";
                }

                return null;
              },
            ),

            const SizedBox(height: 16),

            OutlinedButton.icon(
              onPressed: _pickDate,

              icon: const Icon(Icons.calendar_month),

              label: Text(
                _buyDate == null
                    ? "Select Buy Date"
                    : "${_buyDate!.day}/"
                          "${_buyDate!.month}/"
                          "${_buyDate!.year}",
              ),
            ),

            const SizedBox(height: 30),

            FilledButton.icon(
              onPressed: _save,

              icon: const Icon(Icons.save),

              label: const Text("Update Holding"),
            ),
          ],
        ),
      ),
    );
  }
}
