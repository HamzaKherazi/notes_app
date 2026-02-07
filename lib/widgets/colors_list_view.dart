import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:my_notes/cubits/add_note_cubit/add_note_cubit.dart';
import 'package:my_notes/widgets/color_item.dart';

class ColorsListview extends StatefulWidget {
  const ColorsListview({super.key});

  @override
  State<ColorsListview> createState() => _ColorsListviewState();
}

class _ColorsListviewState extends State<ColorsListview> {
  int selectedIndex = 0;

  List<Color> colors = [
    Color(0xFFAA968A),
    Color(0xFFA8AFBB),
    Color(0xFF599DBC),
    Color(0xFFE7B24F),
    Color(0xFFF5C475),
    Color(0xFFB7D14F),
    Color(0xFF43AE9E),
    Color(0xFF88A29B),
    Color(0xFFB1CDCC),
    Color(0xFFD6E9E5),
  ];
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 26 * 2,
      child: ListView.builder(
        itemCount: 10,
        scrollDirection: Axis.horizontal,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 4),
            child: GestureDetector(
              onTap: () {
                selectedIndex = index;

                BlocProvider.of<AddNoteCubit>(context).color =
                    colors[selectedIndex];
                setState(() {});
              },
              child: ColorItem(
                color: colors[index],
                isSelected: selectedIndex == index,
              ),
            ),
          );
        },
      ),
    );
  }
}
