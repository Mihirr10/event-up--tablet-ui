import 'package:flutter/material.dart';
import 'package:flutter_tablet_ui/screen/FavoriteScreen/favorite_screen.dart';
import 'package:flutter_tablet_ui/screen/HomeScreen/allevents_screen.dart';
import 'package:flutter_tablet_ui/screen/HomeScreen/event_screen.dart';
import 'package:flutter_tablet_ui/screen/HomeScreen/ticket_details.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  HomeScreenState createState() => HomeScreenState();
}

class HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Widget> _pages = [
    AlleventsScreen(),
    AllEventsTabletSplitScreen(),
    FavoriteScreen(),
    TicketDetails(),
    Center(child: Text('DashBoard')),
    Center(child: Text('Explore Events')),
    Center(child: Text('Profile')),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (int index) {
              setState(() {
                _selectedIndex = index;
              });
            },
            labelType: NavigationRailLabelType.all,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.event_available_outlined),
                label: Text('All events'),
                selectedIcon: Icon(
                  Icons.event_available,
                  color: Color(0xFF6656C0),
                ),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.event),
                label: Text('Event Details'),
                selectedIcon: Icon(Icons.event, color: Color(0xFF6656C0)),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.favorite),
                label: Text('Favorite Events'),
                selectedIcon: Icon(Icons.person, color: Color(0xFF6656C0)),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.confirmation_num_outlined),
                label: Text('My Tickets'),
                selectedIcon: Icon(
                  Icons.confirmation_num,
                  color: Color(0xFF6656C0),
                ),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.home_filled),
                label: Text('DashBoard'),
                selectedIcon: Icon(Icons.home, color: Color(0xFF6656C0)),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.search_outlined),
                label: Text('Explore Events'),
                selectedIcon: Icon(
                  Icons.search,
                  fill: 1.0,
                  weight: 700,
                  color: Color(0xFF6656C0),
                ),
              ),

              NavigationRailDestination(
                icon: Icon(Icons.analytics_outlined),
                label: Text('My Analytics'),
                selectedIcon: Icon(Icons.analytics, color: Color(0xFF6656C0)),
              ),
            ],
          ),
          VerticalDivider(thickness: 1, width: 1),
          Expanded(child: _pages[_selectedIndex]),
        ],
      ),
    );
  }
}
