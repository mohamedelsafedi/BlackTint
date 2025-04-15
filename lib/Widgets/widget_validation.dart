import 'package:flutter/material.dart';
class WidgetValidation extends StatelessWidget {
  WidgetValidation({
    Key? key,
    required this.validator,
    required this.child,
  }) : super(key: key);
  final String? Function(dynamic) validator;
  Widget child;

  @override
  Widget build(BuildContext context) {
    return FormField(
        validator: validator,
        builder: (formFieldState) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              child,
              if (formFieldState.hasError)
                Padding(
                  padding: const EdgeInsets.only(top: 10),
                  child: Text(
                    formFieldState.errorText!,
                    style: TextStyle(
                      fontStyle: FontStyle.normal,
                      fontSize: 12,
                      color: Colors.red[700],
                      height: 0.5
                    ),
                  ),
                )
            ],
          );
        }
      );
   }
}