import 'package:flutter/material.dart';
import '../pages/dashboard_page.dart';
import '../pages/counter_page.dart';
import '../pages/contacts_page.dart';
import '../pages/weather_page.dart';
import '../pages/gallery_page.dart';

class AppConfig {
  static const String appName = 'MobileHub';
  
  static final Map<String, WidgetBuilder> routes = {
    '/': (context) => const DashboardPage(),
    '/counter': (context) => const CounterPage(),
    '/contacts': (context) => const ContactsPage(),
    '/weather': (context) => const WeatherPage(),
    '/gallery': (context) => const GalleryPage(),
  };

  static final List<MenuItem> menuItems = [
    MenuItem(
      title: 'Dashboard',
      route: '/',
      icon: Icons.dashboard_rounded,
    ),
    MenuItem(
      title: 'Counter',
      route: '/counter',
      icon: Icons.calculate_rounded,
    ),
    MenuItem(
      title: 'Contacts',
      route: '/contacts',
      icon: Icons.people_rounded,
    ),
    MenuItem(
      title: 'Weather',
      route: '/weather',
      icon: Icons.wb_sunny_rounded,
    ),
    MenuItem(
      title: 'Gallery',
      route: '/gallery',
      icon: Icons.photo_library_rounded,
    ),
  ];
}

class MenuItem {
  final String title;
  final String route;
  final IconData icon;

  MenuItem({
    required this.title,
    required this.route,
    required this.icon,
  });
}