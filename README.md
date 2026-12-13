# Sky Tickets | Flutter Labs 2 and 3

Zhang Jiaqian · SSW3401 Mobile Application Development

| Source code | What to try |
| --- | --- |
| [Lab 2 · Basic Flutter GUI](https://github.com/227179-hub/flutter-ticket-booking-lab2/tree/lab2) | Check the home layout and local image, then switch between the bottom navigation tabs. |
| [Lab 3 · Advanced Flutter GUI](https://github.com/227179-hub/flutter-ticket-booking-lab2/tree/lab3) | Search for flights, open a ticket, browse the hotel grid and expand a hotel description. |

The default branch (`main`) contains the latest version. The instructions below cover Lab 3, which builds on Lab 2 and follows the assigned course from 03:03:00 to the end.

## Run

```sh
flutter pub get
flutter run
```

Flutter SDK used for validation: 3.47.5, Dart 3.13.4. The app has no third-party runtime packages beyond the Lab 2 dependencies. Images and sample barcode assets are bundled locally.

## Features

- On Home, tap **Search flights** to open the flight form in the Search tab. Tap **View all** beside Upcoming Flights to browse all tickets.
- Flight and hotel cards scroll horizontally. Switching tabs preserves the search fields.
- Blue and orange reusable ticket cards with notches, dynamically spaced dashes and a rotated aircraft icon.
- Local List and Map records rendered into cards, lists and a hotel grid.
- Named routes for all tickets, selected ticket details, all hotels and selected hotel details.
- Search screen with airline and hotel tabs, departure and arrival fields, destination field, result filtering and empty-result messages.
- Ticket detail screen with passenger information, booking code, payment summary and a Code 128 sample barcode.
- Upcoming and previous sample tickets with state preserved when switching bottom navigation tabs.
- Hotel detail page with CustomScrollView, pinned SliverAppBar, expandable description, photo gallery and a working back button.

All flight, passenger, passport, payment and hotel records are demonstration data. This project demonstrates GUI behaviour and does not connect to an airline, payment provider or hotel booking backend. Images illustrate sample hotel records and do not represent verified properties.

## Source structure

- `lib/main.dart`: MaterialApp and theme.
- `lib/app_media.dart`: local asset paths.
- `lib/app_styles.dart`: shared colours and text styles, reused with copyWith.
- `lib/app_routes.dart`: named routes and selected record index arguments.
- `lib/data/all_json.dart`: List and Map sample data.
- `lib/widgets/`: shared heading, tabs, column text, responsive dash, ticket and hotel widgets.
- `lib/screens/`: bottom navigation, home, search, ticket lists/details and hotel grid/details.
- `test/widget_test.dart`: navigation, search direction, selected record, tab state, expandable text and screen-size checks.

## Verification

```sh
dart format lib test
flutter analyze
flutter test
flutter build apk --debug
```

## Course coverage

| Course section | Implementation |
| --- | --- |
| 03:03 to 03:59 | Separate media/style files, search box and reusable heading |
| 03:59 to 05:54 | TicketView, LayoutBuilder, Stack, Expanded, dots, notches, dashes, rotation, reusable text |
| 06:04 to 07:19 | List and Map rendering, limited home records, named routes and callbacks |
| 07:19 to 09:05 | Hotel widget, data-driven images, search tabs, fields and offer layout |
| 09:05 to 10:53 | Ticket detail styling, dividers, payment information and selected ticket index |
| 10:53 to end | Hotel grid, selected hotel routing, CustomScrollView, SliverAppBar and back button |

## Learning notes

- StatelessWidget builds from immutable input. StatefulWidget owns values that change, such as selected tabs and expanded text.
- setState asks Flutter to rebuild after those values change.
- final assigns once at runtime; const creates a compile-time constant.
- copyWith changes selected style properties while retaining the others.
- Expanded shares remaining Row or Column space. LayoutBuilder reads local constraints.
- Stack overlaps children. Positioned places the ticket cut-outs and decorative circles.
- Navigator.pushNamed puts a new page on the route stack; Navigator.pop returns to the previous page.
- ListView.builder and GridView.builder build records as needed.
- A CustomScrollView combines slivers; a pinned SliverAppBar stays visible as its image area collapses.

## References and image credits

Assigned course: https://www.youtube.com/watch?v=DsTMhjaRQws
Author's course page: https://www.dbestech.com/tutorials/flutter-ticket-booking-app

The original Lab 2 aircraft image is retained. The author's linked image archive was unavailable, so the hotel sample images use these Unsplash photographs:

- `hotel_pool.jpg`: https://images.unsplash.com/photo-1566073771259-6a8506099945
- `hotel_city.jpg`: https://images.unsplash.com/photo-1564501049412-61c2a3083791
- `hotel_building.jpg`: https://images.unsplash.com/photo-1542314831-068cd1dbfeeb

Unsplash licence: https://unsplash.com/license


## Validation results

- `flutter analyze` reported no issues.
- All 9 widget tests passed, including the flight search shortcut and the separate ticket list action.
- `flutter build apk --debug` built the Android debug APK at `build/app/outputs/flutter-apk/app-debug.apk`.
