import 'package:flutter/material.dart';

import '../app_routes.dart';
import '../app_styles.dart';
import '../data/all_json.dart';
import '../widgets/common.dart';
import '../widgets/hotel_view.dart';

class AllHotels extends StatelessWidget {
  const AllHotels({super.key, this.query = ''});
  final String query;
  @override
  Widget build(BuildContext context) {
    final entries = hotelList
        .asMap()
        .entries
        .where(
          (entry) => '${entry.value['place']} ${entry.value['destination']}'
              .toLowerCase()
              .contains(query.trim().toLowerCase()),
        )
        .toList();
    return Scaffold(
      appBar: AppBar(title: const Text('All hotels')),
      body: entries.isEmpty
          ? const EmptyResults(
              message: 'No matching hotels. Try London or Dubai.',
            )
          : Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 900),
                child: LayoutBuilder(
                  builder: (context, constraints) => GridView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: entries.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: constraints.maxWidth >= 700 ? 3 : 2,
                      mainAxisExtent: 270,
                      mainAxisSpacing: 18,
                      crossAxisSpacing: 14,
                    ),
                    itemBuilder: (context, index) => HotelView(
                      hotel: entries[index].value,
                      onTap: () => Navigator.pushNamed(
                        context,
                        AppRoutes.hotelDetail,
                        arguments: entries[index].key,
                      ),
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}

class HotelDetail extends StatefulWidget {
  const HotelDetail({super.key, required this.index});
  final int index;
  @override
  State<HotelDetail> createState() => _HotelDetailState();
}

class _HotelDetailState extends State<HotelDetail> {
  bool expanded = false;
  @override
  Widget build(BuildContext context) {
    final hotel = hotelList[widget.index];
    final images = hotel['images'] as List<String>;
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: 280,
            backgroundColor: AppStyles.primary,
            leading: Padding(
              padding: const EdgeInsets.all(8),
              child: CircleAvatar(
                backgroundColor: AppStyles.primary,
                child: IconButton(
                  tooltip: 'Back',
                  icon: const Icon(Icons.arrow_back, color: Colors.white),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
            flexibleSpace: FlexibleSpaceBar(
              titlePadding: const EdgeInsetsDirectional.only(
                start: 60,
                bottom: 16,
                end: 16,
              ),
              title: Text(
                hotel['place'] as String,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                ),
              ),
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    hotel['image'] as String,
                    fit: BoxFit.cover,
                    semanticLabel: '${hotel['place']} hotel exterior',
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [Colors.transparent, Color(0x99000000)],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 800),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on_outlined,
                            size: 20,
                            color: AppStyles.primary,
                          ),
                          const SizedBox(width: 6),
                          Expanded(child: Text(hotel['destination'] as String)),
                          Text(
                            '\$${hotel['price']}/night',
                            style: AppStyles.body.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 22),
                      const Text('About this hotel', style: AppStyles.heading),
                      const SizedBox(height: 12),
                      Text(
                        hotel['description'] as String,
                        maxLines: expanded ? null : 5,
                        overflow: expanded
                            ? TextOverflow.visible
                            : TextOverflow.ellipsis,
                        style: AppStyles.body.copyWith(height: 1.6),
                      ),
                      TextButton(
                        key: const ValueKey('hotel-read-more'),
                        onPressed: () => setState(() => expanded = !expanded),
                        child: Text(expanded ? 'Show less' : 'Show more'),
                      ),
                      const SizedBox(height: 12),
                      const Text('More images', style: AppStyles.heading),
                      const SizedBox(height: 16),
                      SizedBox(
                        height: 190,
                        child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          itemCount: images.length,
                          separatorBuilder: (_, index) =>
                              const SizedBox(width: 14),
                          itemBuilder: (context, index) => ClipRRect(
                            borderRadius: BorderRadius.circular(14),
                            child: Image.asset(
                              images[index],
                              width: 210,
                              fit: BoxFit.cover,
                              semanticLabel: 'Hotel gallery photo ${index + 1}',
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 28),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
