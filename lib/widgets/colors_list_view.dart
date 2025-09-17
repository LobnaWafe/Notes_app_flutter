import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:note_app/constants.dart';
import 'package:note_app/cubits/add_note/add_note_cubit.dart';


class ColorsListView extends StatefulWidget {
  const ColorsListView({super.key});

  @override
  State<ColorsListView> createState() => _ColorsListViewState();
}

class _ColorsListViewState extends State<ColorsListView> {
  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 2 * 35,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: kColor_list.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              currentIndex = index;
              BlocProvider.of<AddNoteCubit>(context).color=kColor_list[currentIndex];
              setState(() {});
              // currentIndex=0;
            },
            child: ColorsItem(
              color: kColor_list[index],
              isActive: currentIndex == index,
            ),
          );
        },
      ),
    );
  }
}

class ColorsItem extends StatelessWidget {
  const ColorsItem({super.key, required this.isActive, required this.color});
  final bool isActive;
  final Color color;
  @override
  Widget build(BuildContext context) {
    return isActive
        ? Padding(
            padding: const EdgeInsets.only(left: 5, bottom: 12),
            child: CircleAvatar(
              radius: 35,
              backgroundColor: Colors.white,
              child: CircleAvatar(radius: 25, backgroundColor: color),
            ),
          )
        : Padding(
            padding: const EdgeInsets.only(left: 5, bottom: 12),
            child: CircleAvatar(radius: 25, backgroundColor: color),
          );
  }
}
