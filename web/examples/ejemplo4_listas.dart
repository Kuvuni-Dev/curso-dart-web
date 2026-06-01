import 'dart:math';
void main(){
  //Listas puede ser de longitud fijas o dinámicas
  Random numero = Random();
  var listaFija = List<int>.filled(3,  numero.nextInt(50), growable: true); //Por defecto es false.
  var asientos = List<String>.filled(40, "L");
  print(listaFija);
  print(asientos);
  listaFija[0]=15;
  listaFija[2]=17;
  listaFija.add(45);
  print(listaFija.first); //Primer elemento de la lista
  print(listaFija.last); //Último elemento de la lista

  //Lista dinámicas
  var listaDinamica = <String>["Lunes", "Martes"];
  List<int> listaDinamica2 = [];
  List lista3 = [];
  var lista4 = [4, 7.0, "", null];
  print("lista3 es de tipo ${lista3.runtimeType}");
  print("lista4 es de tipo ${lista4.runtimeType}");
  lista4.add(DateTime.april);

  //Métodos de consulta de listas

  var numeros = [1, 2, 3, 4, 5, 3];

  //isEmpty - Verificar si está vacia o no
  print("¿Esta vacía? ${numeros.isEmpty}");
  print("¿Tiene elementos? ${numeros.isNotEmpty}");

 // contains() Comprueba si existe un elemento
 print("¿Contiene el número 13? ${numeros.contains(13)}");

 // indexOf. Me devuelve el índice del primer elemento que encuntra.
 print("¿Índice del número 3? ${numeros.indexOf(3)}");
 print("¿Índice del último número 3? ${numeros.lastIndexOf(3)}");
 print("¿Índice del último número 3? ${numeros.indexWhere((item)=>item ==3,3 )}");

 //Métodos de modificación

 var lista10 = <int>[10,20,30];
 lista10.add(50);
 //Añadir varios elementos
 lista10.addAll([60,70]); 
 print(lista10);
 //Insertar un elemento en una posición específica
 lista10.insert(2, 15); //Inserta el valor 15 en el índice 2
 print(lista10);
 //Insertar varios elementos en una posicición específica.
 lista10.insertAll(1, [11, 12,10, 13, 30, 40, 50]);
 print(lista10);

 //Eliminar el primera ocurrencia. remove()
 lista10.remove(10); //Elimina por valor

 lista10.removeAt(10); //Elimina por índice
 print(lista10);

 //eliminar el último
var ultimoLista = lista10.removeLast(); //
print("ÚLtimo valor de la lista eliminado: $ultimoLista");
print(lista10);

// Eliminar un rango. Último índice no incluido
lista10.removeRange(1, 3); //Elimina los datos del índici 1 y 2.
print(lista10);


//Métodos de transformación

//map() Devuelve una lista, transformando cada uno de los elementos

var valores = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
print(valores);
var duplicados = valores.map((x) => x*2).toList();
print("Originales: $valores, \nDuplicados: $duplicados");

//where() Devuelve un iterable con un filtro,

var pares = valores.where((x) => x % 2 == 0).toList();
print("Originales: $valores, \nPares: ${pares}");

//forEach() Iterar sobre elementos
List<int> duplicados2 = [];
List<int> pares2 =[];
valores.forEach((item){
 duplicados2.add(item*2);  //map
 if(item %2 == 0) pares2.add(item); //where
});
print("Originales: $valores, \nDuplicados2: $duplicados2");
print("Originales: $valores, \nPares2: ${pares2}");

//join() Convierte a un String con separador
var texto = pares2.join('-'); //2-4-6-8-10
print(texto);

//sort(). Ordenar una lista de form ascendente
var desordenado = [3, 1, 4, 1, 5 , 9, -20];
print(desordenado);
desordenado.sort(); //Ordenamos la lista
print(desordenado);
desordenado.add(-55);

print(desordenado..add(-40)..sort()); //Realizando acciones en cascada con ..

//Invertir el orden.    reversed. Devuelve un iterable con los elementos invertidos.

var invertida = [1, 2, 3];
print(invertida);
invertida = invertida.reversed.toList();
print(invertida);

//sublist() - Obtiene una sublista

valores = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

var sublista = valores.sublist(5); //Desde el índice 5 (valor 6) al final.
print(sublista);

var sublista2 = valores.sublist(1,4); //2, 3, 4  (Ultimo índice no incluido);
print(sublista2);

//Eliminar duplicados en una lista

var conDuplicados = [1, 2, 2, 3, 3, 3, 4, 5];
print("Con duplicados: $conDuplicados");
var sinDuplicados = conDuplicados.toSet().toList();
print("Sin duplicados: $sinDuplicados");

// expand(); //Expande cada elemento

valores = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];
var expandida = valores.expand((x) => [x, x]).toList(); // 1, 1, 2, 2, 3, 3, ...
var expandida2 = valores.expand((x) => [x, x*2]).toList(); // 1, 2, 2, 4, 3, 6, ... 
var expandida3 = valores.expand((x) => [x, '$x']).toList(); // 1, 2, 2, 4, 3, 6, ... 
var expandida4 = valores.expand((x) => [x.toString()]).toList(); // 1, 2, 2, 4, 3, 6, ... 

print("expandida = $expandida, tipo = ${expandida.runtimeType}");
print("expandida2 = $expandida2, tipo = ${expandida2.runtimeType}");
print("expandida3 = $expandida3, tipo = ${expandida3.runtimeType}");
print("expandida4 = $expandida4, tipo = ${expandida3.runtimeType}");

List<List<String>> asientos2 = [
    ['L', 'L', 'O', 'L', 'L', 'L', 'O', 'L'],
    ['L', 'L', 'L', 'L', 'L', 'L', 'L', 'L'],
    ['O', 'O', 'L', 'L', 'L', 'L', 'L', 'L'],
    ['L', 'L', 'L', 'O', 'O', 'L', 'L', 'L'],
    ['L', 'L', 'L', 'L', 'L', 'L', 'L', 'L'],
  ];
print(asientos2);
print(asientos2.expand((item)=> item ).toList()); //Aplana la lista de listas

// reduce(); Nos devuelve un valor recorriendo una lista con una función

valores = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 12, 14];

int sumaTotal = valores.reduce((acumulador, item){

  return acumulador + item;
});


int cantidadPares = [0,...valores].reduce((acumulador, item){
  
  if(item % 2 == 0) acumulador++;
  print(acumulador);
  return acumulador;
});

int numerosPares2 = valores.fold(0,(acumulador, item){
  
  if(item % 2 == 0) acumulador++;
  print(acumulador);
  return acumulador;
});
print("Where + reduce ${valores.where((x) => x%2 == 0).reduce((x,y)=>x+y)}"); //Devuelve la suma de los pares
print("Cantidad pares con where: ${valores.where((x) => x%2 == 0).length}"); //Cantidad de números pares


print("Cantidad de números pares: $cantidadPares");
print("Cantidad de números pares + 5: $numerosPares2");

print("La suma total es $sumaTotal");

//Métodos de búsqueda;

valores = [1, 2, 3, 4, 5, 18, -9, 10, 5, 12, 14];

//Primer elemento que cumple una condición  firstWhere()

int primerMayor5 = valores.firstWhere((x)=> x>5); //8
print(primerMayor5);

//Último elemento que cumple una condición lastWhere()
int ultimoMayor5 = valores.lastWhere((x)=> x>5); //12
print(ultimoMayor5);

//¿Algún elemento cumple la condición:  any() //bool
bool hayMayor15 = valores.any((x) => x > 15);
print("Hay algún elemento mayor a 15: $hayMayor15");

//¿Todos los elementos cumplen la condicion: every() //bool
bool sonPositivos = valores.every((x) => x > 0);
print("Todos los elementos son positivos: $sonPositivos");

//Formas de crear listas

//Lista fija en la cantidad de items.
var list1 = List.filled(10, 1);
print(list1);

//Generar listas con una función.

//Crea una lista de 20 elementos aleatorios del 1 al 100. Por defecto; growable: true;
var list2 = List<int>.generate(20, (i) => i = Random().nextInt(100)+1);
list2.add(88);
print(list2);

//Lista con el operador spread (...)
var lista10a = [1, 2, 3];
var lista10b = [0, ...lista10a, 4, 5];

print("lista10b: $lista10b, tipo: ${lista10b.runtimeType}");

//Lista con spread operador condicional;

bool incluir = true;
var lista11 = [1, 2, if(incluir) 3, 4];

print(lista11);

//Usar extensiones en Listas

List<String> lenguajes = ["Python", "Dart", "go", "C++"];
print("La lista contiene Go? ${lenguajes.contains("Go")}");
print("La lista contiene Go? ${lenguajes.containsIgnoreCase("GO")}"); //true

valores = [1, 12, 3, 4, 5, 18, -9, 10, 5, 12, 14];

print("Numero de pares: ${valores.where((x) => x%2 == 0).reduce((x,y)=>x+1)-1}"); //Nos 


}

extension StringListExtensions on List<String> {
  ///
  ///Información sobre la extensión.
  /// 
  /// [value] Elemento a buscar
  bool containsIgnoreCase(String value){
    return any((e) => e.toLowerCase() == value.toLowerCase());
  }
}