import 'package:flutter/widgets.dart';
import 'package:my_notes/widgets/color_item.dart';

class ColorsListview extends StatelessWidget {
  const ColorsListview({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 20 * 2,
      child: ListView.builder(
        itemCount: 12,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: ColorItem(),
          );
        },
      ),
    );
  }
}
