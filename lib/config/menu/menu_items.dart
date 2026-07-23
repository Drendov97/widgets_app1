import 'package:flutter/material.dart';

class MenuItems {
  final String title;
  final String subTitle;
  final String link;
  final IconData icon;

  const MenuItems({
    required this.title,
     required this.subTitle,
      required this.link,
       required this.icon});
}

const appMenuItems = <MenuItems>[
  MenuItems(
    title: 'Botones',
    subTitle: 'Varios botones en flutter',
    link: '/buttons',
    icon: Icons.smart_button_outlined
  ),

  MenuItems(
    title: 'Tarjetas',
    subTitle: 'Un Conetnedor estilizado',
    link: '/cards',
    icon: Icons.credit_card
  ),

  MenuItems(
    title: 'ProgressIndicator',
    subTitle: 'Generales y controlados',
    link: '/progress',
    icon: Icons.refresh_rounded
  ),

  MenuItems(
    title: 'Snackbar y dialogos',
    subTitle: 'indicadores en pantalla',
    link: '/snackbar',
    icon: Icons.info_outline
  ),

  MenuItems(
    title: 'Animated Container',
    subTitle: 'Stateful Widget Animated',
    link: '/animated',
    icon: Icons.person_2_outlined
  ),

  MenuItems(
    title: 'UI Controls',
    subTitle: 'Serie de controles de flutter',
    link: '/ui_controls',
    icon: Icons.car_crash_outlined
  ),

  MenuItems(
    title: 'App Introduction',
    subTitle: 'Tutorial introductorio',
    link: '/tutorial',
    icon: Icons.accessible_forward
  ),

  MenuItems(
    title: 'Infinity Scroll Demo',
    subTitle: 'Infinity Scroll Page',
    link: '/infinite',
    icon: Icons.find_in_page
  ),

  MenuItems(
    title: 'Counter Screen',
    subTitle: 'Page with a counter',
    link: '/counter',
    icon: Icons.add
  ),

  MenuItems(
    title: 'Theme Changer Screen',
    subTitle: 'Change app theme',
    link: '/theme-changer',
    icon: Icons.color_lens_outlined
  ),
];