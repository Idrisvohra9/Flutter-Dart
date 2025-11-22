import 'package:flutter/material.dart';

class TopTabsScaffold extends StatelessWidget {
  const TopTabsScaffold({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tabs Demo'),
        bottom: TabBar(
          tabs: const [
            Tab(icon: Icon(Icons.directions_car), text: 'Car'),
            Tab(icon: Icon(Icons.directions_transit), text: 'Transit'),
            Tab(icon: Icon(Icons.directions_bike), text: 'Bike'),
          ],
          // Add padding around the TabBar
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          // Add space between tabs
          labelPadding: const EdgeInsets.symmetric(horizontal: 8),
          // Use pill-shaped indicator
          // indicator: BoxDecoration(
          //   borderRadius: BorderRadius.circular(30), // Make it pill-shaped
          //   color: Theme.of(context).colorScheme.primaryContainer,
          // ),
          // // Make tabs themselves pill-shaped
          // dividerColor: Colors.transparent,
          // indicatorSize: TabBarIndicatorSize.tab,
          // // Customize the label colors
          // labelColor: Theme.of(context).colorScheme.onPrimaryContainer,
          // unselectedLabelColor: Theme.of(context).colorScheme.onSurfaceVariant,
          // // Add custom hover effect
          // overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
          //   if (states.contains(WidgetState.hovered)) {
          //     return Theme.of(
          //       context,
          //     ).colorScheme.primary.withValues(alpha: 0.5);
          //   }
          //   if (states.contains(WidgetState.pressed)) {
          //     return Theme.of(
          //       context,
          //     ).colorScheme.primary.withValues(alpha: 0.2);
          //   }
          //   return null;
          // }),
          // // Add hover cursor
          // mouseCursor: WidgetStateMouseCursor.clickable,
        ),
      ),
      body: TabBarView(
        children: const [
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.directions_car, size: 64),
                SizedBox(height: 16),
                Text('Car Tab Content'),
              ],
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.directions_transit, size: 64),
                SizedBox(height: 16),
                Text('Transit Tab Content'),
              ],
            ),
          ),
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.directions_bike, size: 64),
                SizedBox(height: 16),
                Text('Bike Tab Content'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
