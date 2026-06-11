import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

import '../../../../core/controllers/cart_controller.dart';
import '../../../../core/models/restaurant.dart';
import '../../../../core/models/cart_item.dart';
import 'cart_control.dart';

class ItemDetails extends StatefulWidget {
  const ItemDetails({
    super.key,
    required this.item,
    required this.cartController,
    required this.quantityUpdated,
  });
  final Item item;
  final CartController cartController;
  final void Function() quantityUpdated;

  @override
  State<ItemDetails> createState() => _ItemDetailsState();
}

class _ItemDetailsState extends State<ItemDetails> {
  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context)
        .textTheme
        .apply(displayColor: Theme.of(context).colorScheme.onSurface);
    final colorTheme = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Wrap(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.item.name,
                style: textTheme.headlineMedium,
              ),
              const SizedBox(height: 16.0),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  padding: const EdgeInsets.all(4.0),
                  color: colorTheme.onPrimary,
                  child: const Text('#1 Most Liked'),
                ),
              ),
              const SizedBox(height: 16.0),
              Text(widget.item.description),
              const SizedBox(height: 16.0),
              Container(
                height: 200,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.0),
                  image: DecorationImage(
                    image: NetworkImage(widget.item.imageUrl),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 16.0),
              CartControl(
                addToCart: (number) {
                  const uuid = Uuid();
                  final uniqueId = uuid.v4();
                  final cartItem = CartItem(
                    id: uniqueId,
                    name: widget.item.name,
                    price: widget.item.price,
                    quantity: number,
                  );
                  setState(() {
                    widget.cartController.addItem(cartItem);
                    widget.quantityUpdated();
                  });
                  Navigator.pop(context);
                },
              )
            ],
          ),
        ],
      ),
    );
  }
}
