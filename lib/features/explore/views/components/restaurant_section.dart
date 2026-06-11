import 'package:flutter/material.dart';

import '../components/restaurant_landscape_card.dart';
import '../../../../core/controllers/cart_controller.dart';
import '../../../../core/controllers/order_controller.dart';
import '../../../../core/models/restaurant.dart';
import '../../../restaurant/views/screens/restaurant_page.dart';

class RestaurantSection extends StatelessWidget {
  final List<Restaurant> restaurants;
  final CartController cartController;
  final OrderController orderController;

  const RestaurantSection({
    super.key,
    required this.restaurants,
    required this.cartController,
    required this.orderController,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 16.0, bottom: 8.0),
            child: Text(
              'Food near me',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          SizedBox(
            height: 230,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: restaurants.length,
              itemBuilder: (context, index) {
                return SizedBox(
                  width: 300,
                  child: RestaurantLandscapeCard(
                    restaurant: restaurants[index],
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RestaurantPage(
                            restaurant: restaurants[index],
                            cartController: cartController,
                            ordersController: orderController,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
