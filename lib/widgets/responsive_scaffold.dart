import 'package:flutter/material.dart';
import 'app_drawer.dart';

class ResponsiveScaffold extends StatelessWidget {
  final String title;
  final Widget body;
  final List<Widget>? actions;
  final bool showDrawer;

  const ResponsiveScaffold({
    Key? key,
    required this.title,
    required this.body,
    this.actions,
    this.showDrawer = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final isMobile = MediaQuery.of(context).size.width < 800;

    if (isMobile) {
      return Scaffold(
        appBar: AppBar(
          title: Text(title),
          elevation: 1,
          actions: actions,
        ),
        drawer: showDrawer ? const AppDrawer() : null,
        body: body,
      );
    } else {
      return Scaffold(
        appBar: AppBar(
          title: Text(title),
          elevation: 1,
          actions: actions,
        ),
        body: Row(
          children: [
            Container(
              width: 280,
              decoration: BoxDecoration(
                border: Border(
                  right: BorderSide(
                    color: Colors.grey[300]!,
                    width: 1,
                  ),
                ),
              ),
              child: SingleChildScrollView(
                child: AppDrawer(isExpanded: true),
              ),
            ),
            Expanded(
              child: body,
            ),
          ],
        ),
      );
    }
  }
}
