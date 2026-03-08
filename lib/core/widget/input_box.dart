import 'package:flutter/material.dart';
import 'package:green_mart/core/Styles/text_style.dart';
import 'package:green_mart/core/functions/colors.dart';

class InputBox extends StatefulWidget {
  const InputBox({
    super.key,
    required this.hint,
    this.action,
    this.prefix,
    this.scure,
    this.validator,
    this.keyboardtype,
    this.ontap,
    this.enable = true,
  });
  final String hint;
  final Widget? action;
  final Widget? prefix;
  final bool? scure;
  final String? Function(String?)? validator;
  final TextInputType? keyboardtype;
  final bool enable;
  final Function()? ontap;
  @override
  State<InputBox> createState() => _InputBoxState();
}

class _InputBoxState extends State<InputBox> {
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      enabled: widget.enable,
      onTap: widget.ontap,
      obscureText: widget.scure ?? false,
      validator: widget.validator,
      keyboardType: widget.keyboardtype,
      decoration: InputDecoration(
        hintText: widget.hint,
        hintStyle: AppText.hint,  
        fillColor: appcolors.inputbox,
        filled: true,
        prefixIcon: widget.prefix,
        suffixIcon: widget.action,
        
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
