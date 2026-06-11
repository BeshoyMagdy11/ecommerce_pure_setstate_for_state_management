import 'package:flutter/material.dart';

import '../../../checkout/page/checkout_page.dart';
import '../components/item_details.dart';
import '../components/restaurant_item.dart';
import '../../../../core/controllers/cart_controller.dart';
import '../../../../core/controllers/order_controller.dart';
import '../../../../core/models/restaurant.dart';

class RestaurantPage extends StatefulWidget {
  final Restaurant restaurant;
  final CartController cartController;
  final OrderController ordersController;

  const RestaurantPage({
    super.key,
    required this.restaurant,
    required this.cartController,
    required this.ordersController,
  });

  @override
  State<RestaurantPage> createState() => _RestaurantPageState();
}

class _RestaurantPageState extends State<RestaurantPage> {
  static const double largeScreenPercentage = 0.9;
  static const double maxWidth = 1000;
  static const desktopThreshold = 700;
  // TODO: Define Drawer Max Width
  // TODO: Define Scaffold Key

  double _calculateConstrainedWidth(double screenWidth) {
    return (screenWidth > desktopThreshold
            ? screenWidth * largeScreenPercentage
            : screenWidth)
        .clamp(0.0, maxWidth);
  }

  int calculateColumnCount(double screenWidth) {
    const desktopThreshold = 700;
    return screenWidth > desktopThreshold ? 2 : 1;
  }

  // TODO: Show Bottom Sheet
  // TODO: Create Drawer
  // TODO: Open Drawer
  // TODO: Create Floating Action Button

  void _showBottomSheet(Item item) {
    showModalBottomSheet<void>(
      isScrollControlled: true,
      context: context,
      constraints: const BoxConstraints(maxWidth: 480),
      builder: (context) {
        return ItemDetails(
            item: item,
            cartController: widget.cartController,
            quantityUpdated: () {
              setState(() {});
            });
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final constrainedWidth = _calculateConstrainedWidth(screenWidth);
    final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
    void openDrawer() {
      scaffoldKey.currentState!.openEndDrawer();
    }

    return Scaffold(
      floatingActionButton: FloatingActionButton.extended(
        onPressed: openDrawer,
        tooltip: 'Cart',
        icon: const Icon(Icons.shopping_cart),
        label: Text('${widget.cartController.items.length} Items incart'),
      ),
      key: scaffoldKey,
      endDrawer: SizedBox(
        width: 375,
        child: CheckoutPage(
          cartController: widget.cartController,
          didUpdate: () => setState(() {}),
          onSubmit: (order) {
            widget.ordersController.addOrder(order);
            Navigator.popUntil(context, (route) => route.isFirst);
          },
        ),
      ),
      body: Center(
        child: SizedBox(
          width: constrainedWidth,
          child: RestaurantCustomScrollView(
            restaurant: widget.restaurant,
            onItemTap: _showBottomSheet,
            columns: calculateColumnCount(screenWidth),
          ),
        ),
      ),
    );
  }
}

class RestaurantSliverAppBar extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantSliverAppBar({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    return SliverAppBar(
      pinned: true,
      expandedHeight: 300.0,
      flexibleSpace: FlexibleSpaceBar(
        background: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 16.0, right: 16.0, top: 64.0),
            child: Stack(
              children: [
                Container(
                  margin: const EdgeInsets.only(bottom: 30.0),
                  decoration: BoxDecoration(
                    color: Colors.grey,
                    borderRadius: BorderRadius.circular(16.0),
                    image: DecorationImage(
                      image: AssetImage(restaurant.imageUrl),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
                const Positioned(
                  bottom: 0.0,
                  left: 16.0,
                  child: CircleAvatar(
                    radius: 30,
                    child: Icon(
                      Icons.store,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class RestaurantInfoSection extends StatelessWidget {
  final Restaurant restaurant;
  const RestaurantInfoSection({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SliverToBoxAdapter(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              restaurant.name,
              style: textTheme.headlineLarge,
            ),
            Text(
              restaurant.address,
              style: textTheme.bodySmall,
            ),
            Text(
              restaurant.getRatingAndDistance(),
              style: textTheme.bodySmall,
            ),
            Text(
              restaurant.attributes,
              style: textTheme.labelSmall,
            ),
          ],
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  const SectionTitle({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

class RestaurantGridView extends StatelessWidget {
  final Restaurant restaurant;
  final int columns;
  final void Function(Item item) onItemTap;

  const RestaurantGridView({
    super.key,
    required this.restaurant,
    required this.columns,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(0),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 3.5,
        crossAxisCount: columns,
      ),
      itemBuilder: (context, index) {
        final item = restaurant.items[index];
        return InkWell(
            onTap: () => onItemTap(item), child: RestaurantItem(item: item));
      },
      itemCount: restaurant.items.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
    );
  }
}

class RestaurantGridViewSection extends StatelessWidget {
  final Restaurant restaurant;
  final int columns;
  final String title;
  final void Function(Item item) onItemTap;

  const RestaurantGridViewSection({
    super.key,
    required this.restaurant,
    required this.columns,
    required this.title,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    return SliverToBoxAdapter(
      child: Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(title: title),
            RestaurantGridView(
              restaurant: restaurant,
              columns: columns,
              onItemTap: onItemTap,
            ),
          ],
        ),
      ),
    );
  }
}

class RestaurantCustomScrollView extends StatelessWidget {
  final Restaurant restaurant;
  final void Function(Item item) onItemTap;
  final int columns;

  const RestaurantCustomScrollView({
    super.key,
    required this.restaurant,
    required this.onItemTap,
    required this.columns,
  });

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        RestaurantSliverAppBar(restaurant: restaurant),
        RestaurantInfoSection(restaurant: restaurant),
        RestaurantGridViewSection(
          title: 'Menu',
          restaurant: restaurant,
          columns: columns,
          onItemTap: onItemTap,
        ),
      ],
    );
  }
}
