import 'package:flutter/material.dart';
import '../../config/app_dimensions.dart';
import '../../config/colors.dart';
import 'package:glowgum_flutter/utils/common_themes.dart';

class CustomInputWidget extends StatelessWidget {
  final String? hintText;
  final String? errorText;
  final Widget? prefixIcon;
  final Widget? endIcon;
  final double? height;
  final String? topLabel;
  final double? textSize;
  final FormFieldSetter<String>? onSaved;
  final VoidCallback? onComplete;
  final ValueChanged<String>? onChanged;
  final FormFieldValidator<String>? validator;
  final TextInputType? keyboardType;
  final TextInputAction? action;
  final Key? kKey;
  final TextEditingController? kController;
  final String? kInitialValue;
  final int maxLines;
  final bool isEditable;
  final bool obscureText;

  CustomInputWidget({
    super.key,
    this.hintText,
    this.prefixIcon,
    this.endIcon,
    this.height,
    this.topLabel = "",
    this.textSize = 14,
    this.onSaved,
    this.keyboardType,
    this.action = TextInputAction.done,
    this.onComplete,
    this.errorText,
    this.onChanged,
    this.validator,
    this.kKey,
    this.kController,
    this.kInitialValue,
    this.maxLines = 1,
    this.isEditable = true,
    this.obscureText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (topLabel != null && topLabel!.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(left: 4, bottom: 6),
            child: Text(
              topLabel!,
              style: TextStyle(
                fontSize: (textSize ?? 14) - 2,
                color: colorPrimaryDark.withOpacity(0.85),
                fontFamily: 'Cairo',
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        SizedBox(height: AppDimensions.getHeight(context, 0.6)),
        Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            boxShadow: getSoftShadow(),
          ),
          child: TextFormField(
            readOnly: !isEditable,
            initialValue: kInitialValue,
            controller: kController,
            key: kKey,
            textAlign: TextAlign.start,
            keyboardType: keyboardType,
            textInputAction: action,
            onSaved: onSaved,
            onEditingComplete: onComplete,
            onChanged: onChanged,
            validator: validator,
            obscureText: obscureText,
            style: TextStyle(
              fontSize: textSize,
              color: isEditable ? Colors.black87 : Colors.black54,
              fontFamily: 'Cairo',
            ),
            minLines: maxLines > 1 ? maxLines : 1,
            maxLines: maxLines,
            decoration: InputDecoration(
              prefixIcon: prefixIcon != null
                  ? Padding(
                      padding: const EdgeInsets.only(left: 14, right: 10),
                      child: IconTheme.merge(
                        data: IconThemeData(color: colorGrey, size: 22),
                        child: prefixIcon!,
                      ),
                    )
                  : null,
              suffixIcon: endIcon,
              isDense: true,
              filled: true,
              fillColor: Colors.white,
              contentPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
              border: OutlineInputBorder(
                borderSide: BorderSide.none,
                borderRadius: BorderRadius.circular(14),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: colorGreyLight.withOpacity(0.6)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: const BorderSide(color: colorPrimary, width: 1.5),
              ),
              errorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: Colors.red.shade400, width: 1),
              ),
              focusedErrorBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: Colors.red.shade400, width: 1.5),
              ),
              hintText: hintText,
              hintStyle: TextStyle(
                color: colorGrey.withOpacity(0.9),
                fontSize: textSize,
                fontFamily: 'Cairo',
              ),
              errorText: errorText,
            ),
          ),
        ),
      ],
    );
  }
}
