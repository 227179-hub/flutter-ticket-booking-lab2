import 'package:flutter/material.dart';

import '../app_styles.dart';

class AppDoubleText extends StatelessWidget {
  const AppDoubleText({super.key, required this.title, required this.onTap});
  final String title;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Row(
    children: [
      Expanded(child: Text(title, style: AppStyles.heading)),
      TextButton(onPressed: onTap, child: const Text('View all')),
    ],
  );
}

class AppLayoutBuilderWidget extends StatelessWidget {
  const AppLayoutBuilderWidget({
    super.key,
    this.color = Colors.white,
    this.dashWidth = 5,
  });
  final Color color;
  final double dashWidth;
  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      // Derive the dash count from the available width on this device.
      final count = (constraints.maxWidth / (dashWidth * 2)).floor();
      return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(
          count,
          (_) => SizedBox(
            width: dashWidth,
            height: 1,
            child: ColoredBox(color: color),
          ),
        ),
      );
    },
  );
}

class AppColumnText extends StatelessWidget {
  const AppColumnText({
    super.key,
    required this.top,
    required this.bottom,
    this.align = CrossAxisAlignment.start,
    this.color = AppStyles.ink,
    this.captionColor = AppStyles.muted,
  });
  final String top;
  final String bottom;
  final CrossAxisAlignment align;
  final Color color;
  final Color captionColor;
  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: align,
    children: [
      Text(
        top,
        style: AppStyles.body.copyWith(
          color: color,
          fontWeight: FontWeight.w600,
        ),
      ),
      const SizedBox(height: 5),
      Text(bottom, style: AppStyles.caption.copyWith(color: captionColor)),
    ],
  );
}

class AppTicketTabs extends StatelessWidget {
  const AppTicketTabs({
    super.key,
    required this.labels,
    required this.selected,
    required this.onChanged,
  });
  final List<String> labels;
  final int selected;
  final ValueChanged<int> onChanged;
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.all(5),
    decoration: BoxDecoration(
      color: const Color(0xFFF4F3F8),
      borderRadius: BorderRadius.circular(30),
    ),
    child: Row(
      children: List.generate(
        labels.length,
        (index) => Expanded(
          child: Semantics(
            selected: selected == index,
            child: Material(
              color: selected == index ? Colors.white : Colors.transparent,
              borderRadius: BorderRadius.circular(25),
              child: InkWell(
                borderRadius: BorderRadius.circular(25),
                onTap: () => onChanged(index),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  child: Text(
                    labels[index],
                    textAlign: TextAlign.center,
                    style: AppStyles.caption.copyWith(color: AppStyles.ink),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ),
  );
}

class EmptyResults extends StatelessWidget {
  const EmptyResults({super.key, required this.message});
  final String message;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
    child: Column(
      children: [
        const Icon(Icons.search_off, size: 48, color: AppStyles.muted),
        const SizedBox(height: 16),
        Text(message, textAlign: TextAlign.center, style: AppStyles.body),
      ],
    ),
  );
}
