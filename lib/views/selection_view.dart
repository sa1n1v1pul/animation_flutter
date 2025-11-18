import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animation_flutter/views/pizza_view.dart';
import 'package:animation_flutter/views/milkshake_view.dart';
import 'package:animation_flutter/views/burger_view.dart';
import 'package:animation_flutter/views/coffee_view.dart';

// -------------------------------------------------------------------
// NEW VIBRANT COLOR PALETTE
// -------------------------------------------------------------------
const Color kPizzaColor = Color(0xFFE65C00); // Vibrant Orange
const Color kShakeColor = Color(0xFFE5007A); // Electric Pink
const Color kBurgerColor = Color(0xFF6A00E5); // Deep Purple
const Color kCoffeeColor = Color(0xFF00E5B4); // Bright Teal

class SelectionView extends ConsumerStatefulWidget {
  const SelectionView({super.key});

  @override
  ConsumerState<SelectionView> createState() => _SelectionViewState();
}

class _SelectionViewState extends ConsumerState<SelectionView>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _pizzaAnimation;
  late Animation<double> _shakeAnimation;
  late Animation<double> _burgerAnimation;
  late Animation<double> _coffeeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    );

    _pizzaAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.25, curve: Curves.easeOut),
      ),
    );

    _shakeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.25, 0.5, curve: Curves.easeOut),
      ),
    );

    _burgerAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.5, 0.75, curve: Curves.easeOut),
      ),
    );

    _coffeeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.75, 1.0, curve: Curves.easeOut),
      ),
    );

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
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
        body: Stack(
          children: [
            const AnimatedBackground(), // Uses new color palette
            SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FadeTransition(
                        opacity: _pizzaAnimation,
                        child: const Text(
                          'Choose Your Menu',
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF0A1529),
                            fontFamily: 'Poppins',
                            letterSpacing: 1.2,
                          ),
                        ),
                      ),
                      const SizedBox(height: 80),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          children: [
                            // Card 1: Wider (Flex 3)
                            Expanded(
                              flex: 3,
                              child: GlassmorphicCard(
                                animation: _pizzaAnimation,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const PizzaView(),
                                    ),
                                  );
                                },
                                // New 3D "Pop" Button Colors
                                gradient: const [
                                  Color(0xFFFF8B33),
                                  kPizzaColor,
                                ],
                                glowColor: kPizzaColor,
                                icon: Icons.local_pizza,
                                title: 'Pizza',
                                subtitle: 'Delicious Pizzas',
                                margin: const EdgeInsets.only(right: 10),
                              ),
                            ),
                            // Card 2: Narrower (Flex 2)
                            Expanded(
                              flex: 2,
                              child: GlassmorphicCard(
                                animation: _shakeAnimation,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>
                                          const MilkshakeView(),
                                    ),
                                  );
                                },
                                gradient: const [
                                  Color(0xFFF03D99),
                                  kShakeColor,
                                ],
                                glowColor: kShakeColor,
                                icon: Icons.local_drink,
                                title: 'Shakes',
                                subtitle: 'Refreshing Shakes',
                                margin: const EdgeInsets.only(left: 10),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: Row(
                          children: [
                            // Card 3: Narrower (Flex 2)
                            Expanded(
                              flex: 2,
                              child: GlassmorphicCard(
                                animation: _burgerAnimation,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const BurgerView(),
                                    ),
                                  );
                                },
                                gradient: const [
                                  Color(0xFF8A33F0),
                                  kBurgerColor,
                                ],
                                glowColor: kBurgerColor,
                                icon: Icons.lunch_dining,
                                title: 'Burger',
                                subtitle: 'Delicious Burgers',
                                margin: const EdgeInsets.only(right: 10),
                              ),
                            ),
                            // Card 4: Wider (Flex 3)
                            Expanded(
                              flex: 3,
                              child: GlassmorphicCard(
                                animation: _coffeeAnimation,
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => const CoffeeView(),
                                    ),
                                  );
                                },
                                gradient: const [
                                  Color(0xFF33F0C4),
                                  kCoffeeColor,
                                ],
                                glowColor: kCoffeeColor,
                                icon: Icons.coffee,
                                title: 'Coffee',
                                subtitle: 'Premium Coffee',
                                margin: const EdgeInsets.only(left: 10),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 30),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// -------------------------------------------------------------------
// UPDATED REUSABLE WIDGET FOR 3D GLASSMORPHISM
// -------------------------------------------------------------------

class GlassmorphicCard extends StatelessWidget {
  final Animation<double> animation;
  final VoidCallback onTap;
  final List<Color> gradient;
  final Color glowColor;
  final IconData icon;
  final String title;
  final String subtitle;
  final EdgeInsets margin;

  const GlassmorphicCard({
    super.key,
    required this.animation,
    required this.onTap,
    required this.gradient,
    required this.glowColor,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        return Transform(
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateX(animation.value * 0.1)
            ..translate(0.0, (1 - animation.value) * 50),
          child: Opacity(
            opacity: animation.value,
            child: GestureDetector(
              onTap: onTap,
              child: Container(
                margin: margin,
                height: 180,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(30),
                  child: BackdropFilter(
                    // The "glass" blur effect
                    filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
                    child: Container(
                      decoration: BoxDecoration(
                        // The "clean" glass: semi-transparent white
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Colors.white.withOpacity(0.4),
                            Colors.white.withOpacity(0.1),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(30),
                        // Sharp white border to define the edge
                        border: Border.all(
                          color: Colors.white.withOpacity(0.6),
                          width: 1.5,
                        ),
                        boxShadow: [
                          // Soft shadow for depth
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 20,
                            spreadRadius: 2,
                            offset: const Offset(5, 5),
                          ),
                        ],
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // This is the new 3D "Pop" Button
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              // Rich color gradient for a 3D feel
                              gradient: LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: gradient,
                              ),
                              // The "Glow" shadow makes it "pop"
                              boxShadow: [
                                BoxShadow(
                                  color: glowColor.withOpacity(0.5),
                                  blurRadius: 15,
                                  spreadRadius: 2,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                            ),
                            child: Icon(icon, size: 60, color: Colors.white),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            title,
                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.w400,
                              // Dark text for high contrast
                              color: Color(0xFF0A1529),
                              fontFamily: 'Poppins',
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            subtitle,
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.black.withOpacity(0.6),
                              fontFamily: 'Poppins',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

// -------------------------------------------------------------------
// UPDATED BACKGROUND WIDGETS (with new colors)
// -------------------------------------------------------------------

class AnimatedBackground extends StatefulWidget {
  const AnimatedBackground({super.key});

  @override
  State<AnimatedBackground> createState() => _AnimatedBackgroundState();
}

class _AnimatedBackgroundState extends State<AnimatedBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Alignment> _anim1;
  late Animation<Alignment> _anim2;
  late Animation<Alignment> _anim3;
  late Animation<Alignment> _anim4;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..repeat(reverse: true);

    _anim1 = AlignmentTween(
      begin: const Alignment(-1.5, -1.5),
      end: const Alignment(1.5, 1.5),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _anim2 = AlignmentTween(
      begin: const Alignment(1.5, -1.5),
      end: const Alignment(-1.5, 1.5),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInQuad));
    _anim3 = AlignmentTween(
      begin: const Alignment(-1.5, 1.5),
      end: const Alignment(1.5, -1.5),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
    _anim4 = AlignmentTween(
      begin: const Alignment(1.5, 1.5),
      end: const Alignment(-1.5, -1.5),
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutQuad));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return ImageFiltered(
          // This blur is what the glass "sees"
          imageFilter: ImageFilter.blur(sigmaX: 70, sigmaY: 70),
          child: Stack(
            children: [
              Align(
                alignment: _anim1.value,
                child: const Blob(color: kPizzaColor, size: 200), // Orange
              ),
              Align(
                alignment: _anim2.value,
                child: const Blob(color: kShakeColor, size: 300), // Pink
              ),
              Align(
                alignment: _anim3.value,
                child: const Blob(color: kBurgerColor, size: 150), // Purple
              ),
              Align(
                alignment: _anim4.value,
                child: const Blob(color: kCoffeeColor, size: 250), // Teal
              ),
            ],
          ),
        );
      },
    );
  }
}

class Blob extends StatelessWidget {
  final Color color;
  final double size;
  const Blob({super.key, required this.color, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color.withOpacity(0.3),
        shape: BoxShape.circle,
      ),
    );
  }
}
