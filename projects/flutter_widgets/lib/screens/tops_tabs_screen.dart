import 'package:flutter/material.dart';
import 'package:flutter_widgets/widgets/top_tabs_scaffold.dart';

class TopTabsScreen extends StatelessWidget {
  const TopTabsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(length: 3, child: const TopTabsScaffold());
  }
}
