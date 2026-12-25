import 'package:material_ui/material_ui.dart';

/// Buscador de ciudades. Solo lo dibuja: la lógica está en home_page.dart.
class CitySearchField extends StatelessWidget {
  final TextEditingController controller;
  final ValueChanged<String> onChanged; // función que recibe un String
  final ValueChanged<String> onSubmitted;

  const CitySearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    final color = Theme.of(context).colorScheme.onPrimary;
    return TextField(
      cursorColor: color,
      style: TextStyle(color: color),
      decoration: InputDecoration(
        // Hace un poco mas bajo el TextField para que se vean sus bordes en el appBar
        isDense: true,
        hintText: "Search a city",
        hintStyle: TextStyle(color: color),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(30)),
          borderSide: BorderSide(color: color, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(30)),
          borderSide: BorderSide(color: color, width: 1.5),
        ),
        prefixIcon: Icon(Icons.search),
        prefixIconColor: color,
      ),
      // Objeto que conecto al TextField y que me deja leer o cambiar su texto
      controller: controller,
      //La función (_onSubmitted) ha de tener la forma que espera el TextField, con parametro string
      onSubmitted: onSubmitted,
      onChanged: onChanged,
    );
  }
}
