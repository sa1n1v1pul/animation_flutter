import 'package:flutter/material.dart';

class PizzaSize extends StatefulWidget {
  final Function(int) onSizeChanged;
  
  const PizzaSize({
    super.key,
    required this.onSizeChanged,
  });

  @override
  State<PizzaSize> createState() => _PizzaSizeState();
}

class _PizzaSizeState extends State<PizzaSize> {
  int selectedSized = 1;

  @override
  void initState() {
    super.initState();
    // Notify parent of initial size
    WidgetsBinding.instance.addPostFrameCallback((_) {
      widget.onSizeChanged(selectedSized);
    });
  }

  static const List<String> pizzaSizes = ['S', 'M', 'L'];

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < pizzaSizes.length; i++)
          Padding(
            padding: const EdgeInsets.only(right: 5),
            child: OutlinedButton(
              style: OutlinedButton.styleFrom(
                minimumSize: const Size(40, 55),
                padding: const EdgeInsets.all(1),
                backgroundColor: selectedSized == i
                    ? const Color(0xFFB4E0FB)
                    : Colors.transparent,
                shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.all(Radius.circular(25))),
                side: BorderSide(
                    color: selectedSized == i
                        ? Colors.transparent
                        : Colors.grey[600]!,
                    width: 1),
              ),
              onPressed: () {
                setState(() {
                  selectedSized = i;
                });
                widget.onSizeChanged(i);
              },
              child: Text(
                pizzaSizes[i],
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    color: selectedSized == i
                        ? Colors.grey[800]!
                        : Colors.grey[600]!),
              ),
            ),
          ),
      ],
    );
  }
}

