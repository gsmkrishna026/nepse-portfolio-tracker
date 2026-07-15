import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/holding.dart';
import '../models/stock_price.dart';
import '../providers/market_provider.dart';
import '../providers/portfolio_provider.dart';

class AddHoldingScreen extends ConsumerStatefulWidget {
  const AddHoldingScreen({super.key});

  @override
  ConsumerState<AddHoldingScreen> createState() =>
      _AddHoldingScreenState();
}

class _AddHoldingScreenState
    extends ConsumerState<AddHoldingScreen> {
final _formKey = GlobalKey<FormState>();

final TextEditingController _symbolController =
TextEditingController();

final TextEditingController _quantityController =
TextEditingController();

final TextEditingController _buyPriceController =
TextEditingController();

DateTime? _buyDate;
StockPrice? _stock;

@override
void dispose() {
_symbolController.dispose();
_quantityController.dispose();
_buyPriceController.dispose();
super.dispose();
}

Future<void> _fetchStock() async {
FocusScope.of(context).unfocus();

final symbol = _symbolController.text.trim().toUpperCase();

if (symbol.isEmpty) {
if (!mounted) return;

ScaffoldMessenger.of(context).showSnackBar(
const SnackBar(
content: Text("Please enter a stock symbol."),
),
);
return;
}

await ref
.read(marketProvider.notifier)
.fetchStock(symbol);

if (!mounted) return;

final marketState = ref.read(marketProvider);

marketState.whenOrNull(
data: (stock) {
setState(() {
_stock = stock;
});
},
error: (error, _) {
ScaffoldMessenger.of(context).showSnackBar(
SnackBar(
content: Text(error.toString()),
),
);
},
);
}

Future<void> _pickDate() async {
final selectedDate = await showDatePicker(
context: context,
initialDate: _buyDate ?? DateTime.now(),
firstDate: DateTime(2000),
lastDate: DateTime.now(),
);

if (selectedDate == null) return;

setState(() {
_buyDate = selectedDate;
});
}

@override
Widget build(BuildContext context) {
final marketState = ref.watch(marketProvider);

return Scaffold(
appBar: AppBar(
title: const Text("Add Holding"),
centerTitle: true,
),
body: SafeArea(
child: Form(
key: _formKey,
child: ListView(
padding: const EdgeInsets.all(16),
children: [              TextFormField(
controller: _symbolController,
textCapitalization: TextCapitalization.characters,
decoration: const InputDecoration(
labelText: "Stock Symbol",
hintText: "e.g. NABIL",
border: OutlineInputBorder(),
prefixIcon: Icon(Icons.business),
),
onChanged: (value) {
final upper = value.toUpperCase();

_symbolController.value = TextEditingValue(
text: upper,
selection: TextSelection.collapsed(
offset: upper.length,
),
);
},
validator: (value) {
if (value == null || value.trim().isEmpty) {
return "Please enter a stock symbol";
}
return null;
},
),

const SizedBox(height: 16),

SizedBox(
height: 50,
child: FilledButton.icon(
onPressed: _fetchStock,
icon: const Icon(Icons.search),
label: const Text("Fetch Stock"),
),
),

const SizedBox(height: 20),

marketState.when(
loading: () => const Center(
child: Padding(
padding: EdgeInsets.all(24),
child: CircularProgressIndicator(),
),
),
error: (error, stackTrace) => Card(
child: Padding(
padding: const EdgeInsets.all(16),
child: Text(
error.toString(),
style: const TextStyle(
color: Colors.red,
),
),
),
),
data: (stock) {
if (stock == null) {
return const SizedBox.shrink();
}

return Card(
elevation: 2,
child: Padding(
padding: const EdgeInsets.all(16),
child: Column(
crossAxisAlignment:
CrossAxisAlignment.start,
children: [
Text(
stock.companyName,
style: const TextStyle(
fontSize: 18,
fontWeight: FontWeight.bold,
),
),

const SizedBox(height: 8),

Text("Symbol : ${stock.symbol}"),

const SizedBox(height: 4),

Text(
"Current LTP : Rs. ${stock.ltp.toStringAsFixed(2)}",
style: const TextStyle(
fontWeight: FontWeight.w600,
),
),
],
),
),
);
},
),

const SizedBox(height: 20),

TextFormField(
controller: _quantityController,
keyboardType: TextInputType.number,
decoration: const InputDecoration(
labelText: "Quantity",
border: OutlineInputBorder(),
prefixIcon: Icon(Icons.numbers),
),
validator: (value) {
if (value == null || value.isEmpty) {
return "Please enter quantity";
}

final qty = int.tryParse(value);

if (qty == null || qty <= 0) {
return "Enter a valid quantity";
}

return null;
},
),

const SizedBox(height: 16),

TextFormField(
controller: _buyPriceController,
keyboardType:
const TextInputType.numberWithOptions(
decimal: true,
),
decoration: const InputDecoration(
labelText: "Buy Price",
border: OutlineInputBorder(),
prefixIcon: Icon(Icons.currency_rupee),
),
validator: (value) {
if (value == null || value.isEmpty) {
return "Please enter buy price";
}

final price = double.tryParse(value);

if (price == null || price <= 0) {
return "Enter a valid buy price";
}

return null;
},
),

const SizedBox(height: 16),

SizedBox(
width: double.infinity,
child: OutlinedButton.icon(
onPressed: _pickDate,
icon: const Icon(Icons.calendar_today),
label: Text(
_buyDate == null
? "Select Buy Date"
: "${_buyDate!.day}/${_buyDate!.month}/${_buyDate!.year}",
),
),
),

const SizedBox(height: 30),              SizedBox(
    height: 50,
    child: FilledButton.icon(
      onPressed: () async {
        if (!_formKey.currentState!.validate()) {
          return;
        }

        if (_stock == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Please fetch the stock before saving."),
            ),
          );
          return;
        }

        final holding = Holding(
          symbol: _stock!.symbol,
          companyName: _stock!.companyName,
          quantity: int.parse(_quantityController.text),
          buyPrice: double.parse(_buyPriceController.text),
          buyDate: _buyDate,
        );

        final navigator = Navigator.of(context);

        await ref
            .read(portfolioProvider.notifier)
            .addHolding(holding);

        if (!mounted) return;

        navigator.pop(true);
      },
      icon: const Icon(Icons.save),
      label: const Text("Save Holding"),
    ),
  )
],
),
),
),
);
}
}