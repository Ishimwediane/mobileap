import 'package:flutter/material.dart';
import '../data/products_data.dart';
import '../widgets/product_card.dart';
import '../widgets/page_indicator.dart';

class ProductShowcaseScreen extends StatefulWidget {
  const ProductShowcaseScreen({super.key});

  @override
  State<ProductShowcaseScreen> createState() => _ProductShowcaseScreenState();
}

class _ProductShowcaseScreenState extends State<ProductShowcaseScreen> {
  int currentIndex = 0;
  bool isForward = true;

  void _goToNextProduct() {
    if (currentIndex < products.length - 1) {
      setState(() {
        isForward = true;
        currentIndex++;
      });
    }
  }

  void _goToPreviousProduct() {
    if (currentIndex > 0) {
      setState(() {
        isForward = false;
        currentIndex--;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF00704A), // Starbucks green
      body: SafeArea(
        child: Column(
          children: [
            // Starbucks logo header
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20.0),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.2),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.network(
                      'https://upload.wikimedia.org/wikipedia/en/thumb/d/d3/Starbucks_Corporation_Logo_2011.svg/1200px-Starbucks_Corporation_Logo_2011.svg.png',
                      height: 24,
                      width: 24,
                      color: Colors.white,
                      errorBuilder: (context, error, stackTrace) {
                        return const Icon(
                          Icons.coffee,
                          color: Colors.white,
                          size: 24,
                        );
                      },
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'STARBUCKS',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Product card with floating image
            Expanded(
              child: ProductCard(
                product: products[currentIndex],
                isActive: true,
                isForward: isForward,
                onNext: _goToNextProduct,
                onPrevious: _goToPreviousProduct,
                hasNext: currentIndex < products.length - 1,
                hasPrevious: currentIndex > 0,
              ),
            ),

            // Page indicator
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10.0),
              child: PageIndicator(
                currentIndex: currentIndex,
                itemCount: products.length,
              ),
            ),

            // Yesterday label
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              padding: const EdgeInsets.symmetric(
                horizontal: 25,
                vertical: 10,
              ),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                'yesterday',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black87,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
