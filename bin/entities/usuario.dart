import 'package:mysql1/mysql1.dart';
import '../utils/utils.dart';

class Usuario {
  int? idusuario;
  String? nombre;
  String? nick;
  String? password;
  int monedas = 0;

  //Necesitamos añadir argumentos al método pq necesitamos información del exterior
  //El primer "this.usuario" se refiere al usuario de la clase y "usuario" al de main.

  Usuario(this.idusuario, this.nombre, this.nick, this.password, this.monedas);

  static Future<bool> registro(Map<String, String> datos) async {
    MySqlConnection conn = await DataBase.obtenerConexion();

    var respuesta = await conn.query('SELECT * FROM users WHERE nick = ?', [
      datos['nick'],
    ]);
    bool existe = respuesta.isNotEmpty;
    if (existe) {
      //Como el usuario ya existe, no lo registramos
      await conn.close();
      return false;
    }
    //Como el usuario no existe, lo registramos
    await conn.query(
      "INSERT INTO users (nombre, nick, password, monedas) VALUES(?,?,?,?)",
      [datos['nombre'], datos['nick'], datos['password'], 100],
    );
    await conn.close();
    return true;
  }
}
