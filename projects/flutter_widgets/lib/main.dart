import 'package:flutter/material.dart';
import 'package:flutter_widgets/screens/bottom_tabs_screen.dart';
import 'package:flutter_widgets/screens/drawer_screen.dart';
import 'package:flutter_widgets/screens/tops_tabs_screen.dart';

List<String> items = ["Top Tabs", "Bottom Tabs", "Drawer"];
void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.from(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.purple),
        useMaterial3: true,
      ),
      routes: {
        '/top-tabs': (context) => const TopTabsScreen(),
        '/bottom-tabs': (context) => const BottomTabsScreen(),
        '/drawer': (context) => const DrawerScreen(),
      },
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Navigation Examples",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        top: true,
        child: ListView(
          children: items
              .map(
                (item) => ListTile(
                  title: Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8.0),
                            child: Image.asset(
                              'images/${item.toLowerCase().replaceAll(' ', '-')}.png',
                              width: double.infinity,
                              fit: BoxFit.cover,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            item,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  onTap: () {
                    final route = "/${item.toLowerCase().replaceAll(' ', '-')}";
                    Navigator.of(context).pushNamed(route);
                  },
                ),
              )
              .toList(),
        ),
      ),
    );
  }
}
