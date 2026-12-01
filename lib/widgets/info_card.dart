import 'package:flutter/material.dart';

class InfoCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String value;

  const InfoCard({
  super.key,
  required this.icon,
  required this.title,
  required this.value,

  });

@override
Widget build(BuildContext context) {
  return Card(
    elevation: 2,
    child: ListTile(
      leading: Icon(
        icon, 
        color: Theme.of(context).colorScheme.primary,
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontSize: 12,
        ),
      ),
      subtitle: Text(
        value,
        style: const TextStyle(
          fontWeight: FontWeight.w600,
        ),
      ),
    ),
  );
}

}

