import 'utils/utils.dart';
import 'utils/casa.dart';


void main() async {
  await DataBase.instalacion();
  await HouseService.cargar();
  String menu = Navegacion.inicio;
  while (true) {
    switch (menu) {


      case "principal":
        menu = Navegacion.principal();
        break;

      case "registro":
        menu = await Navegacion.registro();
        break;
        
      case "login":
        menu = await Navegacion.login();
        break;

      case "home":
      menu = Navegacion.home();
      break;

      case "buscar":
      menu = await Navegacion.buscar();
      break;

      case "juego":
      menu = await Navegacion.juego();
      break;

      case "datos":
      menu = await Navegacion.datos();
      break;
    }
    if (menu == "salir") {
      print("Has elegido salir");
      break;
    }
  }
}
