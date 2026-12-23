import 'package:flutter/material.dart';

/// Card reutilizável versátil para Produtos e Reservas
class MyCard extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final Widget? delete;
  final IconData leadingIcon;
  final Color iconColor;
  final VoidCallback? onTap;

  const MyCard({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
    this.delete,
    this.leadingIcon = Icons.inventory,
    this.iconColor = Colors.orange,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      child: ListTile(
        onTap: onTap,
        leading: Icon(leadingIcon, color: iconColor),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: subtitle != null ? Text(subtitle!) : null,
        trailing: trailing,

    ),
    );
  }
}
