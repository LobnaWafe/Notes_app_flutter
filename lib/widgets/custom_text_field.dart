
import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const CustomTextField({super.key, required this.hint, required this.maxLines, this.onChanged});
  final String hint;
  final int maxLines;
  final void Function(String)? onChanged;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16,right: 16,top:10),
      child: TextField(
        onChanged:onChanged ,
        maxLines:maxLines ,
        cursorColor: Colors.white,
            decoration: InputDecoration(
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color:Colors.blueGrey )
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.white)
              ),
              hintText: hint,
              hintStyle: TextStyle(color: Colors.blueGrey)
            ),
          ),
    );
  }
}