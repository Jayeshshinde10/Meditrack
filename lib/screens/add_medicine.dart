import 'package:flutter/material.dart';
import 'package:meditrack/widgets/app_bar.dart';

class AddMedicineScreen extends StatefulWidget {
  const AddMedicineScreen({super.key});

  @override
  State<AddMedicineScreen> createState() => _AddMedicineScreenState();
}

class _AddMedicineScreenState extends State<AddMedicineScreen> {
  DateTime ? selectedDate;
  final _formKey = GlobalKey<FormState>();


  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      child: Form(
        key:_formKey,
        child: SingleChildScrollView(
          child: Column(

            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomTextField(
                hintText: "Ex.. Paracetamol",
                onSuccess: (value) {},
                label: "Name Of the Medicine",
                validator: (value) {
                  if(value.trim().isEmpty ){
                    return "Empty Fields are not allowed";
                  }
                },
              ),
              SizedBox(height: 20),
              ListTile(
                shape:RoundedRectangleBorder(
                  side: BorderSide(color:Colors.black),
                  borderRadius: BorderRadius.circular(10),
                ),

                title: Text(selectedDate != null ? selectedDate.toString() : "Selectr A Date"),trailing: Icon(Icons.lock_clock),onTap: () async {
                selectedDate = await showDatePicker(context: context, firstDate: DateTime.now(), lastDate: DateTime(2030));
                if(selectedDate == null){
                  ScaffoldMessenger.of(context).clearSnackBars();
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("No Date Selected"),));
                }
                else{
                  setState(() {

                  });
                }


              },),
              SizedBox(height: 20),
              CustomTextField(
                onSuccess: (value) {},
                label: "Note",
                validator: (value) {
                  if(value.trim().isEmpty ){
                    return "Empty Fields are not allowed";
                  }
                },
                isNote: true,
                hintText: "Ex.Brought for Fever.........",
              ),

              SizedBox(height: 30,),
              Align(
                alignment: Alignment.bottomCenter,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    shape:RoundedRectangleBorder(borderRadius: BorderRadius.all(Radius.circular(10))) ,
                    minimumSize: Size(MediaQuery.of(context).size.width, 40),
                    padding: EdgeInsets.all(15),
                  ),
                    onPressed: () {
                  if( _formKey.currentState!.validate() && selectedDate != null){

                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Form is Valid"),));
                  }
                  else{
                    ScaffoldMessenger.of(context).clearSnackBars();
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("InValid Form Data"),));

                  }

                }, child: Text("Save Medicine",style: TextStyle(color: Colors.white,fontSize: 18),)),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  const CustomTextField({
    super.key,
    required this.onSuccess,
    required this.label,
    required this.validator,
    this.isNote = false,
    this.hintText="",
  });

  final String label;
  final String hintText;

  final Function(String value) validator;
  final Function(String value) onSuccess;
  final bool isNote;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label),
        SizedBox(height: 10),
        TextFormField(
          maxLines: isNote ? 10 : 1,
          validator: (value) {
            return validator(value ?? "");
          },
          onSaved: (newValue) {
            onSuccess(newValue ?? "");
          },
          decoration: InputDecoration(
            hintText: hintText,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.all(Radius.circular(10)),
            ),
          ),
        ),
      ],
    );
  }
}
