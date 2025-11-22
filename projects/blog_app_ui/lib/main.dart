import 'package:blog_app_ui/consts.dart';
import 'package:blog_app_ui/screens/home_screen.dart';
import 'package:blog_app_ui/screens/project_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: MainNavigationScreen(),
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: primaryColor,
        primarySwatch: Colors.grey,
      ),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  MainNavigationScreenState createState() => MainNavigationScreenState();
}

class MainNavigationScreenState extends State<MainNavigationScreen>
    with SingleTickerProviderStateMixin {
  int _selectedIndex = 1;
  bool _isSidebarExpanded = false;
  late AnimationController _animationController;
  late Animation<double> _sidebarAnimation;

  final List<Widget> _screens = [HomeScreen(), ProjectScreen()];

  final List<String> _screenTitles = ['Blogs', 'Projects'];

  final List<IconData> _icons = [
    Icons.dashboard_outlined,
    Icons.folder_outlined,
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: Duration(milliseconds: 300),
      vsync: this,
    );
    _sidebarAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    if (_isSidebarExpanded) _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _toggleSidebar() {
    setState(() {
      _isSidebarExpanded = !_isSidebarExpanded;
      if (_isSidebarExpanded) {
        _animationController.forward();
      } else {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: Row(
        children: [
          // Main Content Area
          Expanded(
            child: Column(
              children: [
                // Top App Bar
                Container(
                  height: 60,
                  padding: EdgeInsets.symmetric(horizontal: 20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(color: Colors.grey[100]!, width: 1),
                    ),
                  ),
                  child: Row(
                    children: [
                      Text(
                        "P",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          color: Colors.grey[800],
                        ),
                      ),
                      Spacer(),
                      SizedBox(width: 8),
                      IconButton(
                        icon: AnimatedRotation(
                          turns: _isSidebarExpanded ? 0.0 : 0.5,
                          duration: Duration(milliseconds: 300),
                          child: Icon(
                            Icons.menu,
                            color: Colors.grey[700],
                            size: 22,
                          ),
                        ),
                        onPressed: _toggleSidebar,
                        splashRadius: 20,
                      ),
                    ],
                  ),
                ),

                // Screen Content
                Expanded(
                  child: AnimatedSwitcher(
                    duration: Duration(milliseconds: 200),
                    child: Container(
                      key: ValueKey(_selectedIndex),
                      padding: EdgeInsets.all(20),
                      color: primaryColor,
                      child: _screens[_selectedIndex],
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Right Sidebar
          AnimatedBuilder(
            animation: _sidebarAnimation,
            builder: (context, child) {
              return SizedBox(
                width: _sidebarAnimation.value * 280,
                child: _sidebarAnimation.value > 0.1
                    ? Container(
                        decoration: BoxDecoration(
                          color: Colors.white,
                          border: Border(
                            left: BorderSide(
                              color: Colors.grey[100]!,
                              width: 1,
                            ),
                          ),
                        ),
                        child: Opacity(
                          opacity: _sidebarAnimation.value,
                          child: Column(
                            children: [
                              // Header
                              Container(
                                padding: EdgeInsets.all(20),
                                child: Row(
                                  children: [
                                    SizedBox(width: 32, height: 32),
                                    SizedBox(width: 12),
                                  ],
                                ),
                              ),

                              // Navigation Items
                              Expanded(
                                child: ListView.builder(
                                  padding: EdgeInsets.symmetric(horizontal: 12),
                                  itemCount: _screens.length,
                                  itemBuilder: (context, index) {
                                    final isSelected = _selectedIndex == index;
                                    return Container(
                                      margin: EdgeInsets.only(bottom: 4),
                                      child: Material(
                                        color: isSelected
                                            ? Colors.grey[50]
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(8),
                                        child: InkWell(
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                          onTap: () {
                                            setState(() {
                                              _selectedIndex = index;
                                            });
                                          },
                                          child: Padding(
                                            padding: EdgeInsets.symmetric(
                                              horizontal: 12,
                                              vertical: 12,
                                            ),
                                            child: Row(
                                              children: [
                                                Icon(
                                                  _icons[index],
                                                  color: isSelected
                                                      ? Colors.grey[800]
                                                      : Colors.grey[500],
                                                  size: 20,
                                                ),
                                                SizedBox(width: 12),
                                                Text(
                                                  _screenTitles[index],
                                                  style: TextStyle(
                                                    color: isSelected
                                                        ? Colors.grey[800]
                                                        : Colors.grey[600],
                                                    fontWeight: isSelected
                                                        ? FontWeight.w500
                                                        : FontWeight.w400,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                                if (isSelected) ...[
                                                  Spacer(),
                                                  Container(
                                                    width: 4,
                                                    height: 4,
                                                    decoration: BoxDecoration(
                                                      color: Colors.grey[400],
                                                      shape: BoxShape.circle,
                                                    ),
                                                  ),
                                                ],
                                              ],
                                            ),
                                          ),
                                        ),
                                      ),
                                    );
                                  },
                                ),
                              ),

                              // User Section
                              Container(
                                padding: EdgeInsets.all(16),
                                margin: EdgeInsets.all(12),
                                decoration: BoxDecoration(
                                  color: Colors.grey[25],
                                  borderRadius: BorderRadius.circular(8),
                                  border: Border.all(color: Colors.grey[100]!),
                                ),
                                child: Row(
                                  children: [
                                    CircleAvatar(
                                      radius: 16,
                                      backgroundColor: Colors.grey[200],
                                      child: Icon(
                                        Icons.person_outline,
                                        color: Colors.grey[600],
                                        size: 18,
                                      ),
                                    ),
                                    SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        'User',
                                        style: TextStyle(
                                          fontSize: 12,
                                          color: Colors.grey[600],
                                        ),
                                      ),
                                    ),
                                    IconButton(
                                      icon: Icon(
                                        Icons.logout,
                                        color: Colors.grey[500],
                                        size: 16,
                                      ),
                                      onPressed: () {},
                                      splashRadius: 16,
                                      padding: EdgeInsets.zero,
                                      constraints: BoxConstraints(),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : SizedBox.shrink(),
              );
            },
          ),
        ],
      ),
    );
  }
}
