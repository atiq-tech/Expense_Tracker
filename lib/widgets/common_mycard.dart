import 'package:flutter/material.dart';

class CommonMyCard extends StatelessWidget {
  final String title;
  final String subTitle;
  final double height;
  final Color backgroundColor;

  const CommonMyCard({
    super.key,
    required this.title,
    required this.subTitle,
    this.height = 45,
    this.backgroundColor = const Color.fromARGB(255, 242, 247, 250),
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(15),
          topRight: Radius.circular(15),
        ),
      ),
      child: Container(
        height: height,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: const BorderRadius.only(
            topLeft: Radius.circular(15),
            topRight: Radius.circular(15),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            Text(
              subTitle,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 146, 152, 155),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
