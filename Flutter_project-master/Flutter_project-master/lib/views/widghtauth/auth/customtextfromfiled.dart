import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class Customtextfromfiled extends StatelessWidget {
  final String hinttext;
  final String labeltext;
  final IconData iconData;
  final TextEditingController? mycontroller;
  final String? Function(String?) valid;
  final bool isNumber;
  final bool? secure;
  final void Function()? onTapicon;

  const Customtextfromfiled({
    super.key,
    required this.hinttext,
    required this.labeltext,
    required this.iconData,
    required this.mycontroller,
    required this.valid,
    required this.isNumber,
    this.secure,
    this.onTapicon,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: mycontroller,
      keyboardType:
          isNumber
              ? TextInputType.numberWithOptions(decimal: true)
              : TextInputType.text,
      validator: valid,
      obscureText: secure == null || secure== false? false : true,
      decoration: InputDecoration(
        hintText: hinttext,
        hintStyle: Theme.of(context).textTheme.bodyLarge,
        floatingLabelBehavior: FloatingLabelBehavior.always,
        contentPadding: EdgeInsets.symmetric(vertical: 5, horizontal: 30),
        label: Text(
          labeltext,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        suffixIcon:
         InkWell(
          child: Icon(iconData),
           onTap: onTapicon,
           borderRadius: BorderRadius.circular(50),),
       
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(50)
        ),
      ),
    );
  }
}
