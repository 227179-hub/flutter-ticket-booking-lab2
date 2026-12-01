import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../app_styles.dart';
import '../data/all_json.dart';
import '../widgets/common.dart';
import '../widgets/ticket_view.dart';

class AllTickets extends StatelessWidget {
  const AllTickets({super.key, this.query = ''});
  final String query;
  @override
  Widget build(BuildContext context) {
    final terms = query.toLowerCase().split('|');
    final entries = ticketList.asMap().entries.where((entry) {
      final from = entry.value['from'] as Map<String, dynamic>;
      final to = entry.value['to'] as Map<String, dynamic>;
      // Preserve the departure/arrival direction when searching from the form.
      if (terms.length == 2) {
        return '${from['code']} ${from['name']}'.toLowerCase().contains(
              terms[0].trim(),
            ) &&
            '${to['code']} ${to['name']}'.toLowerCase().contains(
              terms[1].trim(),
            );
      }
      return '${from['code']} ${from['name']} ${to['code']} ${to['name']}'
          .toLowerCase()
          .contains(query.toLowerCase().trim());
    }).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('All tickets')),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),
          child: ListView(
            padding: const EdgeInsets.all(20),
            children: [
              if (entries.isEmpty)
                const EmptyResults(
                  message: 'No matching flights. Try NYC to LDN, or leave the fields empty.',
                ),
              ...entries.map(
                (entry) => Padding(
                  padding: const EdgeInsets.only(bottom: 20),
                  child: TicketView(
                    key: ValueKey('ticket-${entry.key}'),
                    ticket: entry.value,
                    onTap: () => Navigator.pushNamed(
                      context,
                      AppRoutes.ticketScreen,
                      arguments: entry.key,
                    ),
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

class TicketsTab extends StatefulWidget {
  const TicketsTab({super.key});
  @override
  State<TicketsTab> createState() => _TicketsTabState();
}

class _TicketsTabState extends State<TicketsTab> {
  int selected = 0;
  @override
  Widget build(BuildContext context) {
    final entries = ticketList
        .asMap()
        .entries
        .where((entry) => entry.value['previous'] == (selected == 1))
        .toList();
    return ListView(
      key: const PageStorageKey('ticket-scroll'),
      padding: const EdgeInsets.fromLTRB(20, 28, 20, 28),
      children: [
        const Text('Tickets', style: AppStyles.title),
        const SizedBox(height: 20),
        AppTicketTabs(
          labels: const ['Upcoming', 'Previous'],
          selected: selected,
          onChanged: (index) => setState(() => selected = index),
        ),
        const SizedBox(height: 22),
        TicketDetails(ticket: entries.first.value),
        ...entries
            .skip(1)
            .map(
              (entry) => Padding(
                padding: const EdgeInsets.only(top: 22),
                child: TicketView(
                  ticket: entry.value,
                  onTap: () => Navigator.pushNamed(
                    context,
                    AppRoutes.ticketScreen,
                    arguments: entry.key,
                  ),
                ),
              ),
            ),
      ],
    );
  }
}

class TicketScreen extends StatelessWidget {
  const TicketScreen({super.key, required this.index});
  final int index;
  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Ticket details')),
    body: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 650),
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [TicketDetails(ticket: ticketList[index])],
        ),
      ),
    ),
  );
}

class TicketDetails extends StatelessWidget {
  const TicketDetails({super.key, required this.ticket});
  final Map<String, dynamic> ticket;
  @override
  Widget build(BuildContext context) => Column(
    children: [
      TicketView(ticket: ticket, isColor: false),
      const SizedBox(height: 2),
      Stack(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              children: [
                _DetailRow(
                  left: ticket['passenger'] as String,
                  leftLabel: 'Passenger',
                  right: ticket['passport'] as String,
                  rightLabel: 'Passport',
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 18),
                  child: AppLayoutBuilderWidget(color: Color(0xFFCDD0D6)),
                ),
                _DetailRow(
                  left: ticket['e_ticket'] as String,
                  leftLabel: 'E-ticket number',
                  right: ticket['booking_code'] as String,
                  rightLabel: 'Booking code',
                ),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 18),
                  child: AppLayoutBuilderWidget(color: Color(0xFFCDD0D6)),
                ),
                _DetailRow(
                  left: 'VISA •••• 2462',
                  leftLabel: 'Payment method',
                  right: '\$${ticket['price']}',
                  rightLabel: 'Price',
                ),
                const SizedBox(height: 22),
                Image.asset(
                  'assets/images/barcode_${ticket['booking_code']}.png',
                  height: 64,
                  width: double.infinity,
                  fit: BoxFit.fill,
                  semanticLabel: 'Sample barcode ${ticket['booking_code']}',
                ),
                const SizedBox(height: 12),
                const Text(
                  'Sample ticket for the Flutter GUI lab',
                  style: AppStyles.caption,
                ),
              ],
            ),
          ),
          const Positioned(left: -7, top: 66, child: _DetailCircle()),
          const Positioned(right: -7, top: 66, child: _DetailCircle()),
        ],
      ),
    ],
  );
}

class _DetailRow extends StatelessWidget {
  const _DetailRow({
    required this.left,
    required this.leftLabel,
    required this.right,
    required this.rightLabel,
  });
  final String left, leftLabel, right, rightLabel;
  @override
  Widget build(BuildContext context) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        flex: 3,
        child: AppColumnText(top: left, bottom: leftLabel),
      ),
      const SizedBox(width: 12),
      Expanded(
        flex: 2,
        child: AppColumnText(
          top: right,
          bottom: rightLabel,
          align: CrossAxisAlignment.end,
        ),
      ),
    ],
  );
}

class _DetailCircle extends StatelessWidget {
  const _DetailCircle();
  @override
  Widget build(BuildContext context) => Container(
    width: 17,
    height: 17,
    decoration: BoxDecoration(
      color: AppStyles.background,
      shape: BoxShape.circle,
      border: Border.all(color: AppStyles.muted, width: 3),
    ),
  );
}
