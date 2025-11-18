import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:animation_flutter/viewmodels/milkshake_viewmodel.dart';

class MilkshakeView extends ConsumerStatefulWidget {
  const MilkshakeView({super.key});

  @override
  ConsumerState<MilkshakeView> createState() => _MilkshakeViewState();
}

class _MilkshakeViewState extends ConsumerState<MilkshakeView> {
  final PageController _pageController = PageController(
    viewportFraction: 0.5,
    initialPage: 1000,
  );
  final PageController _priceSlideController = PageController();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      _pageController.animateToPage(
        1001,
        duration: const Duration(milliseconds: 500),
        curve: Curves.linear,
      );
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    _priceSlideController.dispose();
    super.dispose();
  }

  void _onChangePage(int page) {
    final milkshakeViewModel = ref.read(milkshakeViewModelProvider.notifier);
    final milkshakeState = ref.read(milkshakeViewModelProvider);
    final actualPage = page % milkshakeState.milkshakes.length;
    milkshakeViewModel.setCurrentPage(actualPage);

    _priceSlideController.animateToPage(
      actualPage,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    final milkshakeState = ref.watch(milkshakeViewModelProvider);
    final currentMilkshake = milkshakeState.milkshakes.isNotEmpty
        ? milkshakeState.milkshakes[milkshakeState.currentPage]
        : null;

    if (currentMilkshake == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
      ),
      child: Scaffold(
        body: Stack(
          children: [
            MilkshakeBackground(color: currentMilkshake.color),
            ListView(
              children: [
                SizedBox(
                  width: MediaQuery.of(context).size.width,
                  height: 700,
                  child: Stack(
                    children: [
                      Positioned(
                        top: 50,
                        left: 0,
                        right: 0,
                        child: PromoCard(color: currentMilkshake.color),
                      ),
                      Positioned(
                        top: 200,
                        child: MilkshakeSlider(
                          pageController: _pageController,
                          currentPage: milkshakeState.currentPage,
                          onPageChanged: _onChangePage,
                          milkshakes: milkshakeState.milkshakes,
                        ),
                      ),
                    ],
                  ),
                ),
                PriceWidget(
                  color: currentMilkshake.color,
                  priceSlideController: _priceSlideController,
                  milkshakes: milkshakeState.milkshakes,
                ),
              ],
            ),
            // Back button - positioned on top to ensure it's clickable
            SafeArea(
              child: Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: () => Navigator.pop(context),
                      borderRadius: BorderRadius.circular(24),
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.9),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.arrow_back,
                          color: Colors.black87,
                          size: 24,
                        ),
                      ),
                    ),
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

class MilkshakeBackground extends StatelessWidget {
  final Color color;
  const MilkshakeBackground({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeInOut,
      height: MediaQuery.of(context).size.height,
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.white,
            color.withOpacity(0.4),
            Colors.white,
          ],
        ),
      ),
    );
  }
}

class PromoCard extends StatelessWidget {
  final Color color;
  const PromoCard({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ClipPath(
        clipper: TopHalfCircleClipper(),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeInOut,
          width: MediaQuery.of(context).size.width / 1.4,
          height: 300,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [color.withOpacity(0.3), color],
            ),
          ),
          child: Column(
            children: [
              const SizedBox(height: 40),
              SvgPicture.asset(
                "assets/images/star.svg",
                width: 20,
                colorFilter: const ColorFilter.mode(
                  Colors.white,
                  BlendMode.srcIn,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Only This",
                style: GoogleFonts.montserrat(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                "Weekend",
                style: GoogleFonts.greatVibes(
                  fontSize: 60,
                  color: Colors.white,
                  letterSpacing: 2,
                  fontWeight: FontWeight.bold,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class MilkshakeSlider extends StatelessWidget {
  final PageController pageController;
  final int currentPage;
  final ValueChanged<int> onPageChanged;
  final List milkshakes;

  const MilkshakeSlider({
    super.key,
    required this.pageController,
    required this.currentPage,
    required this.onPageChanged,
    required this.milkshakes,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 500,
      width: MediaQuery.of(context).size.width,
      child: AnimatedBuilder(
        animation: pageController,
        builder: (context, child) {
          return PageView.builder(
            padEnds: false,
            controller: pageController,
            onPageChanged: onPageChanged,
            itemBuilder: (context, index) {
              final actualIndex = index % milkshakes.length;
              final milkshake = milkshakes[actualIndex];

              double value = 0.0;
              if (pageController.position.haveDimensions) {
                value = index.toDouble() - (pageController.page ?? 0);
                value = (value * 0.7).clamp(-1, 1);
              }

              return GestureDetector(
                onTap: () {
                  pageController.animateToPage(
                    index,
                    duration: const Duration(milliseconds: 300),
                    curve: Curves.ease,
                  );
                },
                child: ImageFiltered(
                  imageFilter: ImageFilter.blur(
                    sigmaX: currentPage == actualIndex ? 0 : 3,
                    sigmaY: currentPage == actualIndex ? 0 : 3,
                  ),
                  child: Align(
                    alignment: Alignment.center,
                    child: Transform.translate(
                      offset: Offset(0, (value.abs() * -100)),
                      child: Transform.scale(
                        scale: 1 - (value.abs() * 0.6),
                        child: Column(
                          children: [
                            Image.asset(
                              milkshake.image,
                              width: MediaQuery.of(context).size.width,
                              height: 400,
                              fit: BoxFit.contain,
                            ),
                            const SizedBox(height: 5),
                            Text(
                              milkshake.name,
                              textAlign: TextAlign.center,
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: GoogleFonts.montserrat(
                                fontSize: 30,
                                fontWeight: FontWeight.w600,
                                color: milkshake.color,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}

class PriceWidget extends StatelessWidget {
  final Color color;
  final PageController priceSlideController;
  final List milkshakes;

  const PriceWidget({
    super.key,
    required this.color,
    required this.priceSlideController,
    required this.milkshakes,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: MediaQuery.of(context).size.width,
          child: Row(
            children: [
              Expanded(child: Divider(color: color)),
              SvgPicture.asset(
                "assets/images/star.svg",
                width: 18,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
              Expanded(child: Divider(color: color)),
              Container(
                height: 40,
                width: 170,
                decoration: BoxDecoration(
                  border: Border.all(color: color, width: 1.0),
                  borderRadius: const BorderRadius.all(Radius.circular(50.0)),
                ),
                child: PageView.builder(
                  itemCount: milkshakes.length,
                  controller: priceSlideController,
                  scrollDirection: Axis.vertical,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Center(
                      child: Text(
                        "\$${milkshakes[index].price} EACH",
                        style: GoogleFonts.montserrat(
                          fontSize: 21,
                          color: color,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    );
                  },
                ),
              ),
              Expanded(child: Divider(color: color)),
              SvgPicture.asset(
                "assets/images/star.svg",
                width: 18,
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
              Expanded(child: Divider(color: color)),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Center(
          child: Text(
            "BUY 1 GET 1 FREE",
            style: GoogleFonts.montserrat(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class TopHalfCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height);
    path.lineTo(0, size.height / 2);
    path.arcToPoint(
      Offset(size.width, size.height / 2),
      radius: Radius.circular(size.width / 2),
    );
    path.lineTo(size.width, size.height);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

