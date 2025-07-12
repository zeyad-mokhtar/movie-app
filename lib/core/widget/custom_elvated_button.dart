import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movie/core/resources/colors_manger.dart';
class CustomElvatedButton extends StatelessWidget {
  const CustomElvatedButton({
    super.key,
    required this.title,
    required this.onClick,
    this.colorButton,
    this.colorTextButton,
    this.image,
  });

  final VoidCallback onClick;
  final String title;
  final String? image;
  final Color? colorButton;
  final Color? colorTextButton;

  @override
  Widget build(BuildContext context) {
    // تحديد لون الزر
    final Color buttonColor = colorButton ?? ColorsManger.yellow;

    // تحديد لون النص تلقائيًا بناءً على لون الزر
    final Color textColor = colorButton == ColorsManger.red
        ? Colors.white
        : colorTextButton ?? ColorsManger.dark;

    return ElevatedButton(
      style: Theme.of(context).elevatedButtonTheme.style?.copyWith(
        backgroundColor: MaterialStateProperty.all(buttonColor),
        foregroundColor: MaterialStateProperty.all(textColor),
      ),
      onPressed: onClick,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (image != null) ...[
            SvgPicture.asset(image!, height: 24, color: textColor),
            SizedBox(width: 8),
          ],
          Flexible(
            child: Text(
              title,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                color: textColor,
              ),
              overflow: TextOverflow.ellipsis,
              softWrap: false,
            ),
          ),
        ],
      ),
    );
  }
}