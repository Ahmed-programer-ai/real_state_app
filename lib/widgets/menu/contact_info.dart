import 'package:flutter/material.dart';
import 'package:real_state_app/constants.dart';

class ContactInfo extends StatelessWidget {
  const ContactInfo({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildContactInfo(context, 'Address', 'Station Street 5'),
        _buildContactInfo(context, 'Country', 'Australia'),
        _buildContactInfo(context, 'Email', 'email@website.com'),
        _buildContactInfo(context, 'mobile', '+43 123 456 789'),
        _buildContactInfo(context, 'website', 'mywebsite.com'),
      ],
    );
  }

  Padding _buildContactInfo(BuildContext context, String title, String text) {
    final double padding = kResponsivePadding(context);
    return Padding(
      padding: EdgeInsets.only(bottom: padding),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.white)),
          const SizedBox(width: 8.0),
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.right,
            ),
          ),
        ],
      ),
    );
  }
}
