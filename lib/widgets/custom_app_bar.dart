import 'package:flutter/material.dart';

class CustomAppBar extends StatelessWidget {
  const CustomAppBar({super.key,required this.name, this.onChanged});
  final String name;
  final void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 5,bottom: 5),
          child: Text(name,style: TextStyle(color: Colors.white,fontSize: 20),),
        ),
        TextField(
          cursorColor: Colors.white,
          onChanged: onChanged,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.only(top: 10,bottom: 10,left: 15),
            hintText: "Search",
            border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(32)
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(32),
              borderSide: BorderSide(color: Colors.white)
            )
          ),
        )
      ],
    );
  }
}

class EditCustomAppBar extends StatelessWidget {

  const EditCustomAppBar({super.key , required this.name, this.onPressed});
  final String name;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top:20),
      child: Row(
        children: [
          Text(name,style: TextStyle(fontSize: 20),),
          Spacer(),
          Icon(Icons.done)
        ],
      ),
    );
  }
}