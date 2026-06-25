import 'package:design/features/home/screens/widget/icon_card.dart';
import 'package:design/utils/contstants/assets/app_vector.dart';
import 'package:design/utils/contstants/sizes.dart';
import 'package:flutter/material.dart';

class chipSection extends StatelessWidget {
  const chipSection({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      // spacing: USizes.sm,
      // runSpacing: USizes.sm,
      children: [
        Expanded(
            child: IconCard(text: 'Marketplace', image: APpVectors.maskgroup)),
        SizedBox(
          width: USizes.sm,
        ),
        Expanded(
            child: IconCard(text: 'Directory', image: APpVectors.directory)),
        SizedBox(
          width: USizes.sm,
        ),
        Expanded(
            child: IconCard(
                text: 'Best Practises', image: APpVectors.bestPractice)),
      ],
    );
  }
}
