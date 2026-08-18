import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:real_state_app/constants.dart';

class Goals extends StatelessWidget {
  const Goals({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final double spacing = kResponsivePadding(context) / 2;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: spacing * 2),
          child: Text('Goals', style: Theme.of(context).textTheme.titleSmall),
        ),
        BuildGoals(text: 'planning Stage', spacing: spacing),
        BuildGoals(text: 'Development ', spacing: spacing),
        BuildGoals(text: 'Excution Phase', spacing: spacing),
        BuildGoals(text: 'New way to live', spacing: spacing),
      ],
    );
  }

  Padding BuildGoals({required String text, required double spacing}) {
    return Padding(
      padding: EdgeInsets.only(bottom: spacing),
      child: Row(
        children: [
          SvgPicture.asset('assets/icons/check.svg'),
          SizedBox(width: spacing),
          Text(text),
        ],
      ),
    );
  }
}
