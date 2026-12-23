#!/bin/bash
# Arranca la app con `flutter run` y esconde el ruido de Android en la consola.
#
# Va en la raíz de mobile-piscine. Uso:
#   ./run.sh                  arranca el proyecto de PROJECT
#   ./run.sh -d <id>          lo que añadas se lo pasa a `flutter run`

# Proyecto actual, visto desde mobile-piscine. Cámbialo al empezar otro módulo.
PROJECT="_02_api_and_data_management/medium_weather_app"

# Carpeta donde está este script (así funciona desde cualquier sitio).
ROOT="$(cd "$(dirname "$0")" && pwd)"

if [ ! -f "$ROOT/$PROJECT/pubspec.yaml" ]; then
  echo "No hay ningún proyecto de Flutter en: $ROOT/$PROJECT"
  echo "Revisa la variable PROJECT de run.sh"
  exit 1
fi

cd "$ROOT/$PROJECT" || exit 1
clear

# Las líneas de Android empiezan por "letra/etiqueta" (D/ImeTracker, I/flutter...).
# Deja pasar:
#   ^./flutter          los debugPrint y los errores de la app
#   ^E/AndroidRuntime   los cierres de la app por un fallo nativo
#   ^.[^/]              lo que no es de Android: los mensajes de `flutter run`
flutter run "$@" | grep --line-buffered -E '^./flutter|^E/AndroidRuntime|^.[^/]'