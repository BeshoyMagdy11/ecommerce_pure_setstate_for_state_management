import 'package:flutter/material.dart';

class CartControl extends StatefulWidget {
  const CartControl({super.key, required this.addToCart});
  final void Function(int) addToCart;

  @override
  State<CartControl> createState() => _CartControlState();
}

class _CartControlState extends State<CartControl> {
  int _cartNumber = 1;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          icon: const Icon(Icons.remove),
          // 3
          onPressed: () {
            setState(() {
              // 4
              if (_cartNumber > 1) {
                _cartNumber--;
              }
            });
          },
          tooltip: 'Decrease Cart Count',
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          color: colorScheme.onPrimary,
          child: Text(_cartNumber.toString()),
        ),
        IconButton(
          icon: const Icon(Icons.add),
          onPressed: () {
            setState(() {
              _cartNumber++;
            });
          },
          tooltip: 'Increase Cart Count',
        ),
        const Spacer(),
        FilledButton(
          onPressed: () {
            widget.addToCart(_cartNumber);
          },
          child: const Text('Add to Cart'),
        ),
      ],
    );
  }
}
