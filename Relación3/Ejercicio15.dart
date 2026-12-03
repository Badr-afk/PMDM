void main() {
  String urlCodificada = 'https://ejemplo.com:8080/ruta/recurso?usuario=Badr%20Dev&curso=DAM#seccion2';
  
  // Decodificar y parsear
  String urlDecodificada = Uri.decodeFull(urlCodificada);
  Uri uri = Uri.parse(urlCodificada);

  print('URI Decodificada: $urlDecodificada');
  print('Scheme: ${uri.scheme}');
  print('Host: ${uri.host}');
  print('Port: ${uri.port}');
  print('Path: ${uri.path}');
  print('Origin: ${uri.origin}');
  print('Fragment: ${uri.fragment}');
  print('Query Parameters: ${uri.queryParameters}');

  // Construir una URI desde sus partes
  Uri uriConstruida = Uri(
    scheme: 'https',
    host: 'iesplayamar.es',
    path: '/ciclos/dam',
    queryParameters: {'modulo': 'PMDM', 'curso': '2'},
    fragment: 'temario',
  );

  print('\nURI construida: $uriConstruida');
}