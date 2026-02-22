import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this.text,
    this.prefixIcon, 
    required this.isPass,

    
  });
  final String text;
  final Widget? prefixIcon;
  final bool isPass;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool isVisible = false;
  @override
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: widget.isPass ? !isVisible : false,
      validator: (value) {
        if(value == null || value.isEmpty){
          return 'Invalid field !';
        }
      },
      decoration: InputDecoration(
        suffixIcon: widget.isPass
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isVisible = !isVisible;
                  });
                },
                icon: Icon(isVisible? Icons.visibility : Icons.visibility_off),
              )
            : null,
        hintText: widget.text,
        fillColor: const Color.fromARGB(255, 204, 201, 201),
        filled: true,
        prefixIcon: widget.prefixIcon,
        border: OutlineInputBorder(
          borderSide: BorderSide.none,
          borderRadius: BorderRadius.circular(16),
        ),
      ),
    );
  }
}
