import 'ejercicio17.dart';

void main() {
  List<int> principal = [1, 2, 3, 4, 5, 6];

  print('Sublista [3, 4, 5]: ${esSublista(principal, [3, 4, 5])}'); // true
  print('Sublista [2, 4, 5]: ${esSublista(principal, [2, 4, 5])}'); // false (no contigua)
  print('Sublista [5, 4]: ${esSublista(principal, [5, 4])}');       // false (orden distinto)
  print('Sublista mayor: ${esSublista(principal, [1, 2, 3, 4, 5, 6, 7])}'); // false
}