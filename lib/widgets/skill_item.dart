import 'package:flutter/material.dart';

class SkillItem extends StatelessWidget {
  final String skill;

  const SkillItem({
    super.key,
    required this.skill,
  });

  @override 
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Container(
        padding: const EdgeInsets.all(14),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.code,
              size: 30,
              color: Theme.of(context).colorScheme.primary,
            ),

            const SizedBox(height: 8),
            Text(
              skill,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),

    );
  }
}