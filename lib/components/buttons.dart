import 'package:material_ui/material_ui.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key, 
    this.color, 
    this.textColor, 
    required this.butttonText,
    required this.buttonTapped,
  });

  final color;
  final textColor;
  final String butttonText;
  final buttonTapped;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: GestureDetector(
          onTap: buttonTapped,
          child: Container(
            color: color,
            child: Center(
              child: Text(
                butttonText,
                style: TextStyle(
                  color: textColor,
                  fontSize: 20,
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}