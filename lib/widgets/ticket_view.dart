import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../app_styles.dart';
import 'common.dart';

class TicketView extends StatelessWidget {
  const TicketView({
    super.key,
    required this.ticket,
    this.isColor = true,
    this.onTap,
  });
  final Map<String, dynamic> ticket;
  final bool isColor;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final ink = isColor ? Colors.white : AppStyles.ink;
    final caption = isColor ? Colors.white : AppStyles.muted;
    final from = ticket['from'] as Map<String, dynamic>;
    final to = ticket['to'] as Map<String, dynamic>;
    return Semantics(
      label: 'Flight from ${from['name']} to ${to['name']}',
      button: onTap != null,
      child: Material(
        color: Colors.transparent,
        borderRadius: BorderRadius.circular(22),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                padding: const EdgeInsets.all(17),
                color: isColor ? AppStyles.ticketBlue : Colors.white,
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          from['code'] as String,
                          style: AppStyles.heading.copyWith(color: ink),
                        ),
                        const SizedBox(width: 12),
                        _ThickDot(color: ink),
                        Expanded(
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              AppLayoutBuilderWidget(color: ink),
                              Transform.rotate(
                                angle: math.pi / 2,
                                child: Icon(Icons.flight, size: 25, color: ink),
                              ),
                            ],
                          ),
                        ),
                        _ThickDot(color: ink),
                        const SizedBox(width: 12),
                        Text(
                          to['code'] as String,
                          style: AppStyles.heading.copyWith(color: ink),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            from['name'] as String,
                            style: AppStyles.caption.copyWith(color: caption),
                          ),
                        ),
                        Text(
                          ticket['flying_time'] as String,
                          style: AppStyles.caption.copyWith(color: caption),
                        ),
                        Expanded(
                          child: Text(
                            to['name'] as String,
                            textAlign: TextAlign.end,
                            style: AppStyles.caption.copyWith(color: caption),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              ColoredBox(
                color: isColor ? AppStyles.orange : Colors.white,
                child: Row(
                  children: [
                    const _TicketNotch(left: true),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 7),
                        child: AppLayoutBuilderWidget(
                          color: isColor
                              ? Colors.white
                              : const Color(0xFFDDDEE4),
                        ),
                      ),
                    ),
                    const _TicketNotch(left: false),
                  ],
                ),
              ),
              Container(
                color: isColor ? AppStyles.orange : Colors.white,
                padding: const EdgeInsets.fromLTRB(17, 10, 17, 18),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: AppColumnText(
                        top: ticket['date'] as String,
                        bottom: 'Date',
                        color: ink,
                        captionColor: caption,
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: AppColumnText(
                        top: ticket['departure_time'] as String,
                        bottom: 'Departure time',
                        align: CrossAxisAlignment.center,
                        color: ink,
                        captionColor: caption,
                      ),
                    ),
                    Expanded(
                      child: AppColumnText(
                        top: '${ticket['number']}',
                        bottom: 'Number',
                        align: CrossAxisAlignment.end,
                        color: ink,
                        captionColor: caption,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ThickDot extends StatelessWidget {
  const _ThickDot({required this.color});
  final Color color;
  @override
  Widget build(BuildContext context) => Container(
    width: 8,
    height: 8,
    decoration: BoxDecoration(
      shape: BoxShape.circle,
      border: Border.all(color: color, width: 2),
    ),
  );
}

class _TicketNotch extends StatelessWidget {
  const _TicketNotch({required this.left});
  final bool left;
  @override
  Widget build(BuildContext context) => Container(
    width: 10,
    height: 20,
    decoration: BoxDecoration(
      color: AppStyles.background,
      borderRadius: left
          ? const BorderRadius.horizontal(right: Radius.circular(10))
          : const BorderRadius.horizontal(left: Radius.circular(10)),
    ),
  );
}
