import 'package:flutter/material.dart';
import 'package:animation_flutter/models/pizza_model.dart';

class PizzaDetails extends StatelessWidget {
  final Pizza pizzaDetails;
  final int selectedSize; // 0 = S, 1 = M, 2 = L

  const PizzaDetails({
    super.key,
    required this.pizzaDetails,
    required this.selectedSize,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    
    // Responsive font sizes based on screen size
    final priceFontSize = screenWidth < 360 ? 20.0 : screenWidth < 400 ? 22.0 : 24.0;
    final descriptionFontSize = screenWidth < 360 ? 12.0 : screenWidth < 400 ? 13.0 : 14.0;
    final spacing = screenHeight < 700 ? 6.0 : 8.0;
    
    // Get price and description based on selected size
    final price = pizzaDetails.getPrice(selectedSize);
    final description = pizzaDetails.getDescription(selectedSize);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        AnimatedSwitcher(
          duration: const Duration(milliseconds: 300),
          child: Text(
            "\$$price",
            key: ValueKey(price),
            textAlign: TextAlign.start,
            style: TextStyle(
                fontSize: priceFontSize,
                color: const Color.fromARGB(255, 87, 147, 215),
                fontWeight: FontWeight.w600),
          ),
        ),
        SizedBox(
          height: spacing,
        ),
        Flexible(
          child: AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Text(
              description,
              key: ValueKey(description),
              textAlign: TextAlign.start,
              style: TextStyle(
                  fontSize: descriptionFontSize,
                  height: screenHeight < 700 ? 1.25 : 1.3,
                  color: Colors.grey[500]!,
                  fontWeight: FontWeight.w400),
              maxLines: null,
              overflow: TextOverflow.visible,
            ),
          ),
        ),
      ],
    );
  }
}

