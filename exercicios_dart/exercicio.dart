main() {
  // DART É UMA LINGUAGEM TIPADA
  int a = 3;
  // a = 3.1; X
  double b = 3.1;

  var c = 'Dart';
  c = 'Vader';
  // c = 1; X

  // O valor do tipo final não pode ser alterado
  final d = 3;
  // d = 4; (otimizado para runtime)

  const e  = 5;
  // e = 5; (otimizado para compilação)
 
  // MAS EXISTE UM TIPO DINÂMICO
  dynamic x = 'teste';
  x = 3;
  x = true;

  // LISTA
  print('LISTA');
  // var nomes = ['Ana', 'Bia', 'Carlos'];
  // List nomes = ['Ana', 'Bia', 'Carlos', 1];
  List<String> nomes = ['Ana', 'Bia', 'Carlos'];

  // nomes.add(1);
  nomes.add('Daniel');

  print(nomes);
  print(nomes.length);
  print(nomes[0]);
  print(nomes.elementAt(0));

  // CONJUNTO
  print('CONJUNTO');
  // Conjuntos não aceitam repetições
  // var conjunto = {1, 2, 2, 3, 3, 3, 4, 4, 4, 4};
  // Set conjunto = {1, 2, 2, 3, 3, 3, 4, 4, 4, 4, 'teste'};
  Set<int> conjunto = {1, 2, 2, 3, 3, 3, 4, 4, 4, 4};

  // conjunto.add('teste');
  print(conjunto.length);


  // MAP (Obeject)
  print('MAP');
  // Map notasDosAlunos = {
  Map<String, double> notasDosAlunos = {
    'Ana': 9.7,
    'Bia': 9.2,
    'Carlos': 7.8
  };

  // Key -> Dá as chaves do objeto
  for (var chave in notasDosAlunos.keys) {
    print('chave = $chave');
  }

  // Key -> Dá os valores do objeto
  for (var valor in notasDosAlunos.values) {
    print('nota = $valor');
  }

  // Key -> Dá os conjuntos de chaves e valores
  for (var registro in notasDosAlunos.entries) {
    print(registro);
    print('${registro.key} = ${registro.value}');
  }
}