import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';

class Dashboard extends StatefulWidget {
  const new({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Row(
            children: [ElevatedButton(onPressed: onPressed, child: child)],
          ),
        ],
      ),
    );
  }
}
