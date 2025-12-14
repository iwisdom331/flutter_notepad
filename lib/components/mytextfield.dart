import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTextField extends StatefulWidget {
  final String hinttext;
  final TextInputType keyboardType;
  final TextCapitalization? textCapitalization;
  final void Function(String?)? onSubmitted;
  final TextAlign? textAlign;
  final TextEditingController? controller;
  final void Function(String)? onChanged;

  const MyTextField({
    super.key,
    required this.hinttext,
    required this.keyboardType,
    this.textCapitalization,
    this.onSubmitted,
    this.textAlign,
    this.controller,
    this.onChanged,
  });

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            width: 0.3, color: Colors.white, style: BorderStyle.none),
      ),
      width: double.infinity,
      height: 400,
      child: TextField(
        textAlignVertical: TextAlignVertical.bottom,
        keyboardType: widget.keyboardType,
        controller: widget.controller,
        onChanged: widget.onChanged,
        style: GoogleFonts.poppins(
          fontWeight: FontWeight.w400,
          fontSize: 12,
          color: Colors.black,
        ),
        decoration: InputDecoration(
          fillColor: Colors.white,
          filled: true,
          // prefixIcon: const Icon(
          //   Icons.search,
            
          // ),
          hintText: widget.hinttext,
          hintStyle: GoogleFonts.poppins(
            fontSize: 14,
            fontWeight: FontWeight.normal,
            color: const Color(0xffCBCBCB),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30),
            borderSide: BorderSide(color: Colors.blue,width: 1),
          ),
        ),
      ),
    );
  }
}
