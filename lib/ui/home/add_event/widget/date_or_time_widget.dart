import 'package:eventlyproject/utils/app_styles.dart';
import 'package:flutter/material.dart';

class DateOrTimeWidget extends StatelessWidget {
  final IconData iconName;
  final String dateOrTimeName;
  final String chooseDateOrTimeName;
  final VoidCallback onChooseEventOrDate;

  const DateOrTimeWidget({
    super.key,
    required this.iconName,
    required this.dateOrTimeName,
    required this.onChooseEventOrDate,
    required this.chooseDateOrTimeName,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Row(
      children: [
        Icon(iconName, color: Theme.of(context).cardColor),
        SizedBox(width: width * 0.04),
        Text(dateOrTimeName, style: Theme.of(context).textTheme.titleSmall),
        Spacer(),
        TextButton(
          onPressed: onChooseEventOrDate,
          child: Text(chooseDateOrTimeName, style: AppStyles.medium16primary),
        ),
      ],
    );
  }
}
