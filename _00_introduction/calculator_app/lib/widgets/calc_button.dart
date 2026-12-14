// Botón  reutilizable

import 'package:material_ui/material_ui.dart';

class CalcButton extends StatelessWidget {
  const CalcButton({super.key, required this.label, required this.onPressed});

  final String label;
  final void Function(String) onPressed;

  @override
  Widget build(BuildContext context) {
    if (label.isEmpty) {
      return Expanded(
        // SizedBox: widget que ocupa espacio sin dibujar nada
        child: const SizedBox(),
      );
    }
    // Lo guardo como variable de la funcion, solo para acortar su llamada
    final colors = Theme.of(context).colorScheme;

    // Flag para identificar las teclas de borrar
    final bool isClearKey = label == 'C' || label == 'AC';

    return Expanded(
      child: Padding(
        padding: const EdgeInsets.all(2),
        child: TextButton(
          // Recibe: funcion->que hacer, child->que se ve dentro del boton
          onPressed: () => onPressed(label),
          style: TextButton.styleFrom(
            minimumSize: Size.zero, // sin tamaño mínimo
            padding: EdgeInsets.zero, // sin espacio interno
            tapTargetSize:
                MaterialTapTargetSize.shrinkWrap, // sin la zona extra de toque
            backgroundColor: colors.primary,
            foregroundColor: isClearKey ? colors.error : colors.onPrimary,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
          ),
          child: Text(label),
        ),
      ),
    );
  }
}
