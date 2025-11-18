import 'package:animation_flutter/models/pizza_model.dart';

class PizzaService {
  static final List<Pizza> _pizzas = [
    Pizza(
      name: "Four Cheese",
      image: "assets/images/four_chees.png",
      prices: {
        'S': '14,90',
        'M': '18,90',
        'L': '22,90',
      },
      descriptions: {
        'S': 'Perfect for one! Our small Four Cheese pizza features a crispy crust with rich tomato sauce, creamy mozzarella, sharp cheddar, tangy Parmesan, and velvety provolone. A delightful blend of four premium cheeses in a compact size.',
        'M': 'Mozzarella offers a classic Italian delight featuring a crispy crust topped with rich tomato sauce, creamy melted mozzarella cheese, and a sprinkle of aromatic herbs. This timeless favorite brings together the simplicity of fresh ingredients with the comforting familiarity of traditional pizza, making it a beloved choice for any occasion',
        'L': 'Share the cheesy goodness! Our large Four Cheese pizza is a culinary masterpiece with generous portions of four delectable cheeses on a golden, oven-baked crust. Perfect for sharing with family and friends, featuring an indulgent blend of creamy mozzarella, sharp cheddar, tangy Parmesan, and velvety provolone.',
      },
    ),
    Pizza(
      name: "Mozzarella",
      image: "assets/images/mozzarella.png",
      prices: {
        'S': '12,99',
        'M': '15,99',
        'L': '18,99',
      },
      descriptions: {
        'S': 'A classic small pizza with our signature crispy crust, rich tomato sauce, and generous mozzarella cheese. Perfect for a quick, satisfying meal.',
        'M': 'Pizza is a culinary masterpiece that brings together the rich and distinct flavors of four delectable cheeses on a golden, oven-baked crust. Indulge in the tuxunous blend of creamy mozzarella, sharp cheddar tangy Parmesan, and velvety provolone, perfectly complemented by a savory tomato sauce',
        'L': 'The ultimate mozzarella experience! Our large pizza features an extra-large crispy crust with premium tomato sauce and an abundance of creamy, melted mozzarella cheese. Perfect for sharing and guaranteed to satisfy your cheese cravings.',
      },
    ),
    Pizza(
      name: "Salami",
      image: "assets/images/salami.png",
      prices: {
        'S': '16,99',
        'M': '20,99',
        'L': '24,99',
      },
      descriptions: {
        'S': 'A small but mighty pizza with our signature dough, robust tomato sauce, gooey melted cheese, and perfectly sliced savory salami. Packed with flavor in every bite.',
        'M': 'Salami Supreme is a mouthwatering pizza delight that boasts a perfect harmony of savory flavors and zesty spices. Our signature dough is expertly crafted and baked to guiden perfection, serving as the canvas for a tantalizing combination of robust tomato sauce gooey melted cheese, and thinly sliced, savory salarms',
        'L': 'The ultimate salami feast! Our large Salami Supreme features an extra-large crust with generous layers of robust tomato sauce, gooey melted cheese, and an abundance of thinly sliced, savory salami. Perfect for meat lovers who want maximum flavor.',
      },
    ),
    Pizza(
      name: "Capricciosa",
      image: "assets/images/capricciosa.png",
      prices: {
        'S': '14,90',
        'M': '18,90',
        'L': '22,90',
      },
      descriptions: {
        'S': 'A small Italian classic featuring hand-stretched dough with savory ham, earthy mushrooms, tangy artichoke hearts, and briny olives. A perfect introduction to authentic Italian flavors.',
        'M': 'CapriClassic Pizza is a culinary gem that embodies the essence of italian tradition and flavor, Crafted on a base of hand-stretched dough, this pizza is adornod with a symphony of premium ingredients including savory harm, earthy mushrooms, tangy artichowe hearts, and briny olives, all nestled atop a bed of rich tomato sauce and gooey mozzarella cheese',
        'L': 'A grand Italian feast! Our large Capricciosa features an extra-large hand-stretched crust with a generous symphony of premium ingredients including savory ham, earthy mushrooms, tangy artichoke hearts, and briny olives, all perfectly balanced on rich tomato sauce and gooey mozzarella.',
      },
    ),
    Pizza(
      name: "Prosciutto",
      image: "assets/images/prosciutto.png",
      prices: {
        'S': '19,00',
        'M': '24,00',
        'L': '29,00',
      },
      descriptions: {
        'S': 'A small but elegant pizza featuring artisanal dough, tangy tomato sauce, creamy mozzarella, and delicate thinly sliced prosciutto. A premium taste in a perfect size.',
        'M': 'Prosciutto Bliss is an exquisite pizza creator that Celebrates the delicate yet flavorfull inssence of thinly sliced presciutto Crafted on a foundation of artisanal dough, this pizza masterpiece is adorned with luscious layer of tangy tomato sauce and creamy mozzarella cheese perfectly complementing the sarty richness of the prosciutto',
        'L': 'The ultimate prosciutto experience! Our large pizza features an extra-large artisanal crust with generous layers of tangy tomato sauce, creamy mozzarella cheese, and an abundance of delicate, thinly sliced prosciutto. A premium Italian masterpiece perfect for special occasions.',
      },
    ),
  ];

  static List<Pizza> getPizzas() => _pizzas;
  static List<String> getPizzaSizes() => ['S', 'M', 'L'];
}

