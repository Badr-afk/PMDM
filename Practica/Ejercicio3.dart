saludarUsuario(String nombre,[String saludo='Hola']){
  return print('$saludo $nombre!');
}

void main(){
  saludarUsuario('Badr');
  saludarUsuario('Badr','Bienvenido');
}