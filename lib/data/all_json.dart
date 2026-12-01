import '../app_media.dart';

// Local sample data: List and Map populate the reusable cards.
const List<Map<String, dynamic>> ticketList = [
  {
    'from': {'code': 'NYC', 'name': 'New York'},
    'to': {'code': 'LDN', 'name': 'London'},
    'flying_time': '8H 30M',
    'date': '1 MAY',
    'departure_time': '08:00 AM',
    'number': 23,
    'passenger': 'Zhang Jiaqian',
    'passport': 'DEMO 36869',
    'e_ticket': '2465 65894046865',
    'booking_code': '846859',
    'price': '249.99',
    'previous': false,
  },
  {
    'from': {'code': 'DK', 'name': 'Dhaka'},
    'to': {'code': 'SH', 'name': 'Shanghai'},
    'flying_time': '4H 20M',
    'date': '10 MAY',
    'departure_time': '09:00 AM',
    'number': 45,
    'passenger': 'Zhang Jiaqian',
    'passport': 'DEMO 36869',
    'e_ticket': '2465 65894046866',
    'booking_code': '964101',
    'price': '189.99',
    'previous': false,
  },
  {
    'from': {'code': 'KUL', 'name': 'Kuala Lumpur'},
    'to': {'code': 'SIN', 'name': 'Singapore'},
    'flying_time': '1H 10M',
    'date': '20 APR',
    'departure_time': '10:30 AM',
    'number': 12,
    'passenger': 'Zhang Jiaqian',
    'passport': 'DEMO 36869',
    'e_ticket': '2465 65894046867',
    'booking_code': '438207',
    'price': '79.99',
    'previous': true,
  },
];

const List<Map<String, dynamic>> hotelList = [
  {
    'image': AppMedia.hotelPool,
    'place': 'Open Space',
    'destination': 'London',
    'price': 25,
    'description':
        'Open Space offers a quiet place to rest between adventures. '
        'Relax beside the outdoor pool, enjoy bright shared spaces and start '
        'the day with breakfast before exploring the city. The rooms provide '
        'comfortable beds, a private bathroom and complimentary Wi-Fi. '
        'The reception team can help with local sightseeing suggestions. '
        'A sun terrace and lounge provide space to unwind after a busy day. '
        'This sample property demonstrates the hotel detail layout in the app.',
    'images': [AppMedia.hotelPool, AppMedia.hotelCity, AppMedia.hotelBuilding],
  },
  {
    'image': AppMedia.hotelCity,
    'place': 'Global Will',
    'destination': 'London',
    'price': 40,
    'description':
        'Global Will combines welcoming interiors with a convenient '
        'city setting. Large windows bring natural light into the rooms, while '
        'a comfortable lounge provides somewhere to plan your next stop. '
        'Facilities include complimentary Wi-Fi, a private bathroom and a '
        'breakfast area. Nearby transport makes it easy to explore local '
        'attractions. Return in the evening for a peaceful night of rest. '
        'This sample property demonstrates scrolling and expandable text.',
    'images': [AppMedia.hotelCity, AppMedia.hotelBuilding, AppMedia.hotelPool],
  },
  {
    'image': AppMedia.hotelBuilding,
    'place': 'Tallest Building',
    'destination': 'Dubai',
    'price': 68,
    'description':
        'Tallest Building is a city escape with elegant architecture '
        'and inviting rooms. Enjoy the landscaped entrance and spacious '
        'communal areas before setting out to discover the city. Rooms include '
        'a private bathroom, a desk and complimentary Wi-Fi. Guests can relax '
        'in the lounge after a day of sightseeing. The hotel offers a calm '
        'base for exploring the surrounding neighbourhood. This is local '
        'sample data for the Flutter GUI laboratory exercise.',
    'images': [AppMedia.hotelBuilding, AppMedia.hotelPool, AppMedia.hotelCity],
  },
];
