import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:animation_flutter/viewmodels/pizza_viewmodel.dart';
import 'package:animation_flutter/widgets/bottom_rounded_clipper.dart';
import 'package:animation_flutter/widgets/order_button.dart';
import 'package:animation_flutter/widgets/pizza_details.dart';
import 'package:animation_flutter/widgets/pizza_size.dart';

class PizzaView extends ConsumerStatefulWidget {
  const PizzaView({super.key});

  @override
  ConsumerState<PizzaView> createState() => _PizzaViewState();
}

class _PizzaViewState extends ConsumerState<PizzaView> {
  final PageController _titleSlideController = PageController();
  final PageController _imageSlideController = PageController(
    viewportFraction: 0.70,
  );
  final PageController _detailsSlideController = PageController();
  double _dragDistance = 0.0;

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 100), () {
      _imageSlideController.animateToPage(1,
          duration: const Duration(milliseconds: 400), curve: Curves.linear);
    });
    _imageSlideController.addListener(_syncControllers);
  }

  void _syncControllers() {
    if (!_imageSlideController.position.hasContentDimensions) return;
    final imageOffset = _imageSlideController.offset;
    final titleOffset = imageOffset * 0.148;
    if (_titleSlideController.hasClients &&
        (_titleSlideController.offset - titleOffset).abs() > 0.1) {
      _titleSlideController.jumpTo(titleOffset);
    }
  }

  @override
  void dispose() {
    _titleSlideController.dispose();
    _imageSlideController.dispose();
    _detailsSlideController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final pizzaState = ref.watch(pizzaViewModelProvider);
    final pizzaViewModel = ref.read(pizzaViewModelProvider.notifier);

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        body: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Column(
            children: [
              GestureDetector(
                behavior: HitTestBehavior.translucent,
                onVerticalDragStart: (details) {
                  _dragDistance = 0.0;
                },
                onVerticalDragUpdate: (details) {
                  if (_imageSlideController.hasClients &&
                      _imageSlideController.position.haveDimensions) {
                    final delta = details.primaryDelta ?? 0;
                    _dragDistance += delta.abs();
                    final currentOffset = _imageSlideController.offset;
                    final maxScrollExtent =
                        _imageSlideController.position.maxScrollExtent;
                    final newOffset = (currentOffset - delta * 1.5)
                        .clamp(0.0, maxScrollExtent);
                    _imageSlideController.jumpTo(newOffset);
                  }
                },
                onVerticalDragEnd: (details) {
                  if (_imageSlideController.hasClients &&
                      _imageSlideController.position.haveDimensions) {
                    final currentPage = _imageSlideController.page ?? 0;
                    final velocity = details.velocity.pixelsPerSecond.dy;

                    int targetPage;
                    if (velocity.abs() > 150 || _dragDistance > 20) {
                      if (velocity.abs() > 150) {
                        targetPage = velocity < 0
                            ? currentPage.ceil()
                            : currentPage.floor();
                      } else {
                        final pageOffset = currentPage - currentPage.floor();
                        targetPage = pageOffset > 0.3
                            ? currentPage.ceil()
                            : currentPage.floor();
                      }
                    } else {
                      targetPage = (currentPage + 0.5).round();
                    }

                    final clampedPage = targetPage
                        .clamp(0, pizzaState.pizzas.length - 1);
                    pizzaViewModel.setCurrentPizzaIndex(clampedPage);
                    _imageSlideController.animateToPage(
                      clampedPage,
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeOut,
                    );
                    _dragDistance = 0.0;
                  }
                },
                child: Stack(
                  children: [
                    ClipPath(
                      clipper: BottomRoundedClipper(),
                      child: Container(
                        width: MediaQuery.of(context).size.width,
                        height: 450,
                        decoration: BoxDecoration(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                    SafeArea(
                      child: Column(
                        children: [
                          // Back button
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: IconButton(
                                icon: const Icon(Icons.arrow_back, color: Colors.white),
                                onPressed: () => Navigator.pop(context),
                                iconSize: 28,
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          SizedBox(
                            height: 45,
                            child: PageView.builder(
                              itemCount: pizzaState.pizzas.length,
                              controller: _titleSlideController,
                              scrollDirection: Axis.vertical,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (context, index) {
                                return Text(
                                  pizzaState.pizzas[index].name,
                                  textAlign: TextAlign.center,
                                  style: const TextStyle(
                                      fontSize: 25,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600),
                                );
                              },
                            ),
                          ),
                          SizedBox(
                            height: 320,
                            child: AnimatedBuilder(
                                animation: _imageSlideController,
                                builder: (context, child) {
                                  return PageView.builder(
                                    itemCount: pizzaState.pizzas.length,
                                    controller: _imageSlideController,
                                    physics: const ClampingScrollPhysics(),
                                    onPageChanged: (page) {
                                      pizzaViewModel.setCurrentPizzaIndex(page);
                                      if (_detailsSlideController.hasClients) {
                                        _detailsSlideController.animateToPage(
                                          page,
                                          duration:
                                              const Duration(milliseconds: 150),
                                          curve: Curves.easeOut,
                                        );
                                      }
                                    },
                                    itemBuilder: (context, index) {
                                      double value = 0.0;
                                      if (_imageSlideController
                                          .position.haveDimensions) {
                                        value = index.toDouble() -
                                            (_imageSlideController.page ?? 0);
                                        value = (value * 0.7).clamp(-1, 1);
                                      }

                                      return Align(
                                        alignment: Alignment.topCenter,
                                        child: AnimatedScale(
                                          scale: pizzaViewModel.sizeScale *
                                              (1 - (value.abs() * 0.4)),
                                          duration:
                                              const Duration(milliseconds: 300),
                                          curve: Curves.easeInOut,
                                          child: Transform.translate(
                                            offset: Offset(
                                                0, 10 + (value.abs() * 40)),
                                            child: Transform.rotate(
                                              angle: value * 5,
                                              child: Image.asset(
                                                pizzaState.pizzas[index].image,
                                                width: MediaQuery.of(context)
                                                    .size
                                                    .width,
                                                height: 310,
                                                fit: BoxFit.contain,
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    },
                                  );
                                }),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              SizedBox(
                width: MediaQuery.of(context).size.width,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AnimatedBuilder(
                          animation: _imageSlideController,
                          builder: (context, child) {
                            final screenHeight =
                                MediaQuery.of(context).size.height;
                            final dynamicHeight =
                                screenHeight < 700 ? 160.0 : 170.0;

                            return SizedBox(
                              height: dynamicHeight,
                              child: PageView.builder(
                                itemCount: pizzaState.pizzas.length,
                                controller: _detailsSlideController,
                                scrollDirection: Axis.vertical,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (context, index) {
                                  double opacity = 0.0;
                                  if (_imageSlideController.hasClients &&
                                      _imageSlideController
                                          .position.haveDimensions) {
                                    final imagePage =
                                        _imageSlideController.page ?? 0;
                                    final distance =
                                        (index.toDouble() - imagePage).abs();
                                    opacity = distance < 0.5
                                        ? 1.0 -
                                            (distance * 2.0).clamp(0.0, 1.0)
                                        : 0.0;
                                  } else {
                                    final currentPage =
                                        _imageSlideController.hasClients &&
                                                _imageSlideController
                                                    .position.haveDimensions
                                            ? (_imageSlideController.page ?? 0)
                                                .round()
                                            : 0;
                                    opacity = index == currentPage ? 1.0 : 0.0;
                                  }

                                  return Opacity(
                                    opacity: opacity,
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 4.0),
                                      child: PizzaDetails(
                                        pizzaDetails: pizzaState.pizzas[index],
                                        selectedSize: pizzaState.selectedSize,
                                      ),
                                    ),
                                  );
                                },
                              ),
                            );
                          }),
                      const SizedBox(height: 10),
                      PizzaSize(
                        onSizeChanged: (size) {
                          pizzaViewModel.setSelectedSize(size);
                        },
                      ),
                      const SizedBox(height: 20),
                      const OrderButton(),
                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

