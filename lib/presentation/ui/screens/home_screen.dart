import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:product_dashboard/presentation/state_holders/product_controller.dart';
import '../widgets/product_card.dart';
import '../widgets/search.dart';
import '../widgets/skeleton_loader.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final ProductController productController = Get.find<ProductController>();

  @override
  void initState() {
    super.initState();
    productController.getProducts();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Icon(Icons.home, size: 35),
            const SizedBox(width: 10),
            Text('Home'),
          ],
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Search(productController: productController),
            const SizedBox(height: 16),
            Expanded(
              child: GetBuilder<ProductController>(
                builder: (controller) {
                  if (controller.inProgress) {
                    return SkeletonLoader();
                  }

                  if (controller.errorMessage != null) {
                    return Center(child: Text('${controller.errorMessage}'));
                  }

                  if (controller.productList.isEmpty) {
                    return Center(child: Text('No products found!'));
                  }

                  return RefreshIndicator(
                    onRefresh: () async {
                      controller.getProducts();
                    },
                    child: GridView.builder(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8,
                        mainAxisSpacing: 8,
                      ),
                      itemCount: controller.productList.length,
                      itemBuilder: (context, index) {
                        final product = controller.productList[index];
                        return ProductCard(product: product);
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
