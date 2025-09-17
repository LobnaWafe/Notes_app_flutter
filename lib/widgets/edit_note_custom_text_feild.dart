import 'package:flutter/material.dart';
import 'package:note_app/constants.dart';


class EditNoteCustomTextFeild extends StatelessWidget {
  const EditNoteCustomTextFeild ({super.key,required this.hint,this.maxLine=1, this.onSaved, this.onChanged});

 final String hint;
 final int maxLine;
 final Function(String?)?onSaved;
 final Function(String?)?onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onChanged:onChanged ,
      onSaved:onSaved,

      validator: (value) {
        if(value==null||value.isEmpty){
          return "field is required";
        }else{
          return null;
        }
      },
      maxLines: maxLine,
            cursorColor: kPrimaryColor ,
           decoration: InputDecoration(
            hintText: hint,
            border: buildBorder(),
            enabledBorder: buildBorder(),
            focusedBorder: buildBorder(),
           ),
          );
  }
    OutlineInputBorder buildBorder() {
    return OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide(color: Colors.white)
      );
  }
}