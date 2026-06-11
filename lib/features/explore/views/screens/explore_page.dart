import 'package:flutter/material.dart';
import '../../../../core/api/mock_yummy_service.dart';
import '../components/restaurant_section.dart';
import '../components/category_section.dart';
import '../components/post_section.dart';
import '../../../../core/controllers/cart_controller.dart';
import '../../../../core/controllers/order_controller.dart';

class ExplorePage extends StatelessWidget {
  final mockService = MockYummyService();
  final CartController cartController;
  final OrderController orderController;

  ExplorePage({
    super.key,
    required this.cartController, 
    required this.orderController});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: mockService.getExploreData(),
      builder: (context, AsyncSnapshot<ExploreData> snapshot) {
        if (snapshot.connectionState == ConnectionState.done) {
          final restaurants = snapshot.data?.restaurants ?? [];
          final categories = snapshot.data?.categories ?? [];
          final posts = snapshot.data?.friendPosts ?? [];
          return ListView(
              shrinkWrap: true,
              scrollDirection: Axis.vertical,
              children: [
                RestaurantSection(
                  restaurants: restaurants,
                  cartController: cartController,
                  orderController: orderController,),
                CategorySection(categories: categories),
                PostSection(posts: posts),
              ]);
        } else {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
      },
    );
  }
}
