import 'package:flutter/material.dart';
import 'package:real_state_app/constants.dart';

class Logo extends StatelessWidget {
  const Logo({super.key});

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.23,
      child: Container(
        color: kSecondaryColor,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            const Spacer(),
            LayoutBuilder(
              builder: (context, constraints) {
                final double imageWidth = (constraints.maxWidth * 0.4)
                    .clamp(40.0, 100.0)
                    .toDouble();
                return Image(
                  image: const AssetImage("assets/images/logo.png"),
                  width: imageWidth,
                );
              },
            ),
            const Spacer(),
            Text("Real Estate", style: Theme.of(context).textTheme.titleSmall),
            const Text(
              'Modern home with \n great interior design',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w200, height: 1.5),
            ),
            const Spacer(),
          ],
        ),
      ),
    );
  }
}
