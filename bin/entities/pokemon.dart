import 'dart:convert';

import 'package:http/http.dart' as http;

class Pokemon {
  int? idpokemon;
  String? nombre;
  String? tipo1;
  String? tipo2;
  int? ataque;
  int? defensa;
  int? hp;
  int? velocidad;
  int? ataqueesp;
  int? defensaesp;

  Pokemon({
    required this.idpokemon,
    required this.nombre,
    required this.tipo1,
    this.tipo2,
    required this.ataque,
    required this.defensa,
    required this.hp,
    required this.velocidad,
    required this.ataqueesp,
    required this.defensaesp,
  });

  Pokemon.fromApi(Map<String, dynamic> data) {
    idpokemon = data['id']?? -1;
    nombre = data['name'] ?? "";
    tipo1 = data['types'][0]['type']['name'] ?? "";
    if (data['types'].length > 1) {
      tipo2 = data['types'][1]['type']['name'] ?? "";
    }
    hp = data['stats'][0]['basestat'] ?? 0;
    ataque = data['stats'][1]['basestat'] ?? 0;
    defensa = data['stats'][2]['basestat'] ?? 0;
    ataqueesp = data['stats'][3]['basestat'] ?? 0;
    defensaesp = data['stats'][4]['basestat'] ?? 0;
    velocidad = data['stats'][5]['basestat'] ?? 0;
  }

  static Future<Pokemon> obtenerPokemon(String identificador) async {
    var url = Uri.parse("https://pokeapi.co/api/v2/pokemon/$identificador");
    var response = await http.get(url);
    if (response.statusCode == 200) {
      var data = jsonDecode(response.body);
      Pokemon pokemon = Pokemon.fromApi(data);
      return pokemon;
    } else {
      print("Error: algo ha ido mal al obtener el pokemon");
    }
  }
}
