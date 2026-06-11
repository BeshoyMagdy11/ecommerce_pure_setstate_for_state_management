import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../core/controllers/cart_controller.dart';
import '../../../core/models/order.dart';

class CheckoutPage extends StatefulWidget {
  final CartController cartController;
  final Function() didUpdate;
  final Function(Order) onSubmit;
  const CheckoutPage({
    super.key,
    required this.cartController,
    required this.didUpdate,
    required this.onSubmit,
  });
  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final Map<int, Widget> myTabs = const <int, Widget>{
    0: Text('Delivery'),
    1: Text('Self Pick-Up'),
  };
  Set<int> selectedSegment = {0};
  TimeOfDay? selectedTime;
  DateTime? selectedDate;
  final DateTime _firstDate = DateTime(DateTime.now().year - 2);
  final DateTime _lastDate = DateTime(DateTime.now().year + 1);
  final TextEditingController _nameController = TextEditingController();
  void onSegmentSelected(Set<int> segmentIndex) {
    setState(() {
      selectedSegment = segmentIndex;
    });
  }

  String formatDate(DateTime? dateTime) {
    if (dateTime == null) {
      return 'Select Date';
    }
    final formatter = DateFormat('yyyy-MM-dd');
    return formatter.format(dateTime);
  }

  Future<void> _selectDate(BuildContext context) async {
    // 2
    final picked = await showDatePicker(
      // 3
      context: context,
      // 4
      initialDate: selectedDate ?? DateTime.now(),
      // 5
      firstDate: _firstDate,
      lastDate: _lastDate,
    );
    // 6
    if (picked != null && picked != selectedDate) {
      setState(() {
        selectedDate = picked;
      });
    }
  }

  String formatTimeOfDay(TimeOfDay? timeOfDay) {
    // 2
    if (timeOfDay == null) {
      return 'Select Time';
    }
    // 3
    final hour = timeOfDay.hour.toString().padLeft(2, '0');
    final minute = timeOfDay.minute.toString().padLeft(2, '0');
    return '$hour:$minute';
  }

  void _selectTime(BuildContext context) async {
    final picked = await showTimePicker(
      context: context,
      initialEntryMode: TimePickerEntryMode.input,
      initialTime: selectedTime ?? TimeOfDay.now(),
      // 6
      builder: (context, child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            alwaysUse24HourFormat: true,
          ),
          child: child!,
        );
      },
    );
    // 7
    if (picked != null && picked != selectedTime) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

  // TODO: Add State Properties
  // TODO: Configure Date Format
  // TODO: Configure Time of Day
  // TODO: Set Selected Segment
  // TODO: Build Segmented Control
  // TODO: Build Name Textfield
  // TODO: Select Date Picker
  // TODO: Select Time Picker
  // TODO: Build Order Summary
  // TODO: Build Submit Order Button
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context)
        .textTheme
        .apply(displayColor: Theme.of(context).colorScheme.onSurface);

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Order Details',
              style: textTheme.headlineSmall,
            ),
            const SizedBox(height: 16.0),
            SegmentedButton<int>(
              showSelectedIcon: false,
              segments: myTabs.entries.map((entry) {
                return ButtonSegment<int>(
                  value: entry.key,
                  label: entry.value,
                );
              }).toList(),
              selected: selectedSegment,
              onSelectionChanged: onSegmentSelected,
            ),
            const SizedBox(height: 16.0),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Contact Name',
              ),
            ),
            const SizedBox(height: 16.0),
            Row(
              children: [
                TextButton(
                  child: Text(formatDate(selectedDate)),
                  onPressed: () => _selectDate(context),
                ),
                TextButton(
                  child: Text(formatTimeOfDay(selectedTime)),
                  onPressed: () => _selectTime(context),
                ),
              ],
            ),
            const SizedBox(height: 16.0),
            Text('Order Summary', style: textTheme.headlineSmall),
            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: widget.cartController.items.length,
                itemBuilder: (context, index) {
                  final item = widget.cartController.itemAt(index);
                  return Dismissible(
                    key: ValueKey(item.id),
                    direction: DismissDirection.endToStart,
                    background: Container(),
                    secondaryBackground: const SizedBox(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(Icons.delete),
                        ],
                      ),
                    ),
                    onDismissed: (direction) {
                      setState(() {
                        widget.cartController.removeItem(item.id);
                      });
                      widget.didUpdate();
                    },
                    child: ListTile(
                      leading: Container(
                        padding: const EdgeInsets.all(8.0),
                        decoration: BoxDecoration(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8.0)),
                          border: Border.all(
                            color: Theme.of(context).colorScheme.primary,
                            width: 2.0,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius:
                              const BorderRadius.all(Radius.circular(8.0)),
                          child: Text('x${item.quantity}'),
                        ),
                      ),
                      title: Text(item.name),
                      subtitle: Text('Price: \$${item.price}'),
                    ),
                  );
                },
              ),
            ),
            ElevatedButton(
              // 2
              onPressed: widget.cartController.isEmpty
                  ? null
                  // 3
                  : () {
                      final selectedSegment = this.selectedSegment;
                      final selectedTime = this.selectedTime;
                      final selectedDate = this.selectedDate;
                      final name = _nameController.text;
                      final items = widget.cartController.items;
                      final order = Order(
                        selectedSegment: selectedSegment,
                        selectedTime: selectedTime,
                        selectedDate: selectedDate,
                        name: name,
                        items: items,
                      );
                      widget.cartController.resetCart();
                      widget.onSubmit(order);
                    },
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                // 7
                child: Text(
                    '''Submit Order - \$${widget.cartController.totalCost.toStringAsFixed(2)}'''),
              ),
            )
            // TODO: Add Submit Order Button
          ],
        ),
      ),
    );
  }
}
