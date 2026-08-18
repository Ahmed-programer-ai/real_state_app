import 'package:flutter/material.dart';
import 'package:real_state_app/constants.dart';
import 'package:real_state_app/responsive.dart';
import 'package:real_state_app/widgets/menu/side_menu_secion.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({Key? key, required this.mainSection}) : super(key: key);
  final Widget mainSection;

  @override
  Widget build(BuildContext context) {
    // Desktop / large tablet: side menu + content side by side.
    if (Responsive.isDesktop(context)) {
      return Scaffold(
        body: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 1440.0),
            child: SafeArea(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Expanded(flex: 2, child: SideMenuSection()),
                  Expanded(flex: 7, child: mainSection),
                ],
              ),
            ),
          ),
        ),
      );
    }
    // Mobile / tablet: content with a hamburger menu + drawer.
    return Scaffold(
      backgroundColor: kBgColor,
      appBar: AppBar(
        backgroundColor: kSecondaryColor,
        title: const Text('Real Estate'),
        leading: Builder(
          builder: (context) => IconButton(
            icon: const Icon(Icons.menu),
            tooltip: 'Open menu',
            onPressed: () => Scaffold.of(context).openDrawer(),
          ),
        ),
      ),
      drawer: Drawer(child: SideMenuSection()),
      body: SizedBox.expand(child: mainSection),
    );
  }
}
