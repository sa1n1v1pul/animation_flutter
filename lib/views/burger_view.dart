import 'package:animation_flutter/widgets/burger/burger_quantity_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../widgets/burger/burger_size_selector.dart';
import '../widgets/burger/burger_type_selector.dart';
import '../widgets/burger/burger_image_display.dart';
import '../widgets/burger/add_to_cart_button.dart';

class BurgerView extends StatefulWidget {
  const BurgerView({super.key});

  @override
  _BurgerViewState createState() => _BurgerViewState();
}

class _BurgerViewState extends State<BurgerView>
    with TickerProviderStateMixin {
  String selectedSize = 'S';
  String selectedType = 'White';
  int quantity = 0;
  double position = 0.0;

  late PageController _bottomImageSlideController;
  late PageController _topImageSlideController;
  late AnimationController _mAnimationController;
  late AnimationController _lAnimationController;

  @override
  void initState() {
    super.initState();
    _topImageSlideController = PageController(initialPage: 1);
    _bottomImageSlideController = PageController(initialPage: 1);
    _mAnimationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
    _lAnimationController = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 200));
  }

  @override
  void dispose() {
    _topImageSlideController.dispose();
    _bottomImageSlideController.dispose();
    _mAnimationController.dispose();
    _lAnimationController.dispose();
    super.dispose();
  }

  void triggerBounce() {
    if (selectedSize == 'M') {
      _mAnimationController.forward(from: 0.0);
    }
    if (selectedSize == 'L') {
      _mAnimationController.forward(from: 0.0);
      _lAnimationController.forward(from: 0.0);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                // Back Button
                Align(
                  alignment: Alignment.topLeft,
                  child: Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: IconButton(
                      padding: EdgeInsets.zero,
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(
                        Icons.arrow_back,
                        size: 25,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),

              /// Size & Type Selector
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  BurgerSizeSelector(
                    selectedSize: selectedSize,
                    onSizeSelected: (size) {
                      setState(() {
                        position = size == 'S'
                            ? 0
                            : size == 'M'
                                ? 50
                                : 100;
                        selectedSize = size;
                      });
                      triggerBounce();
                    },
                  ),
                  BurgerTypeSelector(
                    selectedType: selectedType,
                    onTypeSelected: (type) {
                      setState(() {
                        selectedType = type;
                      });
                      _topImageSlideController.animateToPage(
                        type == 'Black' ? 0 : 1,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                      _bottomImageSlideController.animateToPage(
                        type == 'Black' ? 0 : 1,
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 50),

              /// Burger Image Display
              BurgerImageDisplay(
                selectedSize: selectedSize,
                selectedType: selectedType,
                position: position,
                topImageController: _topImageSlideController,
                bottomImageController: _bottomImageSlideController,
                mediumPattyController: _mAnimationController,
                largePattyController: _lAnimationController,
              ),

              const SizedBox(height: 30),

              BurgerQuantitySelector(
                quantity: quantity,
                onIncrement: () {
                  if (quantity < 10) {
                    setState(() {
                      quantity++;
                    });
                  }
                },
                onDecrement: () {
                  if (quantity > 0) {
                    setState(() {
                      quantity--;
                    });
                  }
                },
              ),

              const SizedBox(height: 30),

              /// Add to Cart Button
              AddToCartButton(
                price: 10.40, // Replace with dynamic price if needed
                onPressed: () {
                  // Implement your add-to-cart logic here
                },
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
      ),
    );
  }
}

