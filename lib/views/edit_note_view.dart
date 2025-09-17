import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:note_app/constants.dart';
import 'package:note_app/cubits/read_notes/read_notes_cubit.dart';
import 'package:note_app/models/notes_model.dart';
import 'package:note_app/widgets/colors_list_view.dart';
import 'package:note_app/widgets/custom_icon.dart';
import 'package:note_app/widgets/edit_note_custom_text_feild.dart';

class EditNoteView extends StatefulWidget {
  const EditNoteView({super.key, required this.note });

  static const String id="EditPage";
  final NotesModel note;

  @override
  State<EditNoteView> createState() => _EditNotePageState();
}

class _EditNotePageState extends State<EditNoteView> {

  String? title,subTitle;
  @override
  Widget build(BuildContext context) {

  
    
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Column(
          children: [SizedBox(height: 10,),
            EditCustomAppBar(name: "Edit Note",icon: Icons.done,onPressed: ()async{
            widget.note.title = title ?? widget.note.title;
            widget.note.subTitle= subTitle ?? widget.note.subTitle;
          await widget.note.save();
            BlocProvider.of<ReadNotesCubit>(context).fetchAllNotes();
            Navigator.pop(context);
            

            },),
            SizedBox(height: 30,),

              EditNoteCustomTextFeild(hint: widget.note.title,onChanged: (value){
                title = value;
              },),

        SizedBox(height: 16,),

        EditNoteCustomTextFeild (hint: widget.note.subTitle
        ,maxLine: 5,onChanged: (value){
          subTitle=value;
        },),

 SizedBox(height: 16,),

 EditColorListView(note: widget.note),
        

          ],
        ),
      )
      ,
    );
  }
}


class EditColorListView extends StatefulWidget {
  const EditColorListView({super.key, required this.note});
  final NotesModel note;
  @override
  State<EditColorListView> createState() => _EditColorListViewState();
}

class _EditColorListViewState extends State<EditColorListView> {
late int currentIndex;
@override
  void initState() {
    currentIndex = kColor_list.indexOf(Color(widget.note.color));
    super.initState();
  }

  @override
 Widget build(BuildContext context) {
    return SizedBox(
      height: 2 * 38,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: kColor_list.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              currentIndex = index;
             widget.note.color=kColor_list[index].value;
              setState(() {});
            },
            child: ColorsItem(
              color:kColor_list[index],
              isActive: currentIndex == index,
            ),
          );
        },
      ),
    );
  }
}



class EditCustomAppBar extends StatelessWidget {
  const EditCustomAppBar({super.key , required this.name, required this.icon, this.onPressed});
  final String name;
  final IconData icon;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top:20),
      child: Row(
        children: [
          Text(name,style: TextStyle(fontSize: 20),),
          Spacer(),
          Custom_Icon(icon:icon , onPressed: onPressed,),
        ],
      ),
    );
  }
}


