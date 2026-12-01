import 'package:flutter/material.dart';

class HobbyItem extends StatelessWidget {
  final String hobby;

  const HobbyItem({
    super.key,
    required this.hobby,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2, 
      child: ListTile(
        leading: Icon(
          Icons.favorite,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text(hobby),
      ),
    );
  }
}