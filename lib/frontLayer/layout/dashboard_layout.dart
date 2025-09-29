import 'package:dashboard/frontLayer/view/pages/bookings_page.dart';
import 'package:dashboard/frontLayer/view/pages/bookings_page_status.dart';
import 'package:dashboard/frontLayer/view/pages/cars_page.dart';
import 'package:dashboard/frontLayer/view/pages/home_page.dart';
import 'package:dashboard/frontLayer/view/pages/users_page%20.dart';
import 'package:flutter/material.dart';

// تعريف enum للصفحات
enum DashboardPage { home, cars, users, bookings, newBookings }

class DashboardScreen extends StatefulWidget {
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  DashboardPage selectedPage = DashboardPage.home;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Row(
        children: [
          // NavigationRail منفصل
          DashboardNavigationRail(
            selectedPage: selectedPage,
            onPageSelected: (page) {
              setState(() {
                selectedPage = page;
              });
            },
          ),
          // الصفحات باستخدام IndexedStack
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: IndexedStack(
                index: selectedPage.index,
                children: const [
                  HomePage(),
                  CarsPage(),
                  UsersPage(),
                  BookingsView(),
                  BookingsPageStatus(stuts: "Pending"),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// NavigationRail في ويدجت مستقل
class DashboardNavigationRail extends StatelessWidget {
  final DashboardPage selectedPage;
  final ValueChanged<DashboardPage> onPageSelected;

  const DashboardNavigationRail({
    super.key,
    required this.selectedPage,
    required this.onPageSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationRail(
      selectedIndex: selectedPage.index,
      onDestinationSelected: (index) {
        onPageSelected(DashboardPage.values[index]);
      },
      labelType: NavigationRailLabelType.all,
      destinations: const [
        NavigationRailDestination(
          icon: Icon(Icons.dashboard),
          label: Text("Home"),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.car_rental),
          label: Text("Cars"),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.people),
          label: Text("Users"),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.book_online),
          label: Text("Bookings"),
        ),
        NavigationRailDestination(
          icon: Icon(Icons.book_online),
          label: Text("New Bookings"),
        ),
      ],
    );
  }
}
