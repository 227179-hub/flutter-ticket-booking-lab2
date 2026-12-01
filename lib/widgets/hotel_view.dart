import 'package:flutter/material.dart';

import '../app_styles.dart';

class HotelView extends StatelessWidget {
  const HotelView({super.key, required this.hotel, required this.onTap});
  final Map<String, dynamic> hotel;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: AppStyles.primary,
    borderRadius: BorderRadius.circular(20),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.asset(
                  hotel['image'] as String,
                  width: double.infinity,
                  fit: BoxFit.cover,
                  semanticLabel: '${hotel['place']} hotel',
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              hotel['place'] as String,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: AppStyles.body.copyWith(
                color: AppStyles.cream,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              hotel['destination'] as String,
              style: AppStyles.caption.copyWith(color: Colors.white),
            ),
            const SizedBox(height: 7),
            Text(
              '\$${hotel['price']}/night',
              style: AppStyles.body.copyWith(
                color: AppStyles.cream,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
