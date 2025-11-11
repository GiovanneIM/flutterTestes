void main() {
  // final r = exec(2, 3, (a, b) {
  //   return a - b;
  // });

  final r = exec(2, 3, (a, b) => a - b);
  print('O resultado é: $r');

  // var p1 = new Produto();
  // p1.nome = 'Lapis';
  // p1.preco = 4.59;
  // print('O produto ${p1.nome} custa R\$${p1.preco}');

  // var p2 = new Produto ('Caderno', 10.50);
  // print('O produto ${p2.nome} custa R\$${p2.preco}');

  // var p3 = new Produto (nome: 'Caneta', preco:  6.35);
  // print('O produto ${p3.nome} custa R\$${p3.preco}');

  var p4 = new Produto(nome: 'Caneta');
  imprimirProduto(2, preco: p4.preco, nome: p4.nome);
}

// Funções
int soma(int a, int b) {
  return a + b;
}

int exec(int a, int b, int Function(int, int) fn) {
  return (a + b);
}

imprimirProduto(int qtd, {String? nome, double? preco}) {
  for (var i = 0; i < qtd; i++) {
    print('O produto $nome custa R\$$preco');
  }
}

// CLASSE
class Produto {
  String? nome;
  double? preco;

  // Parâmetros posicionais
  // Produto (String nome, double preco) {
  //   this.nome = nome;
  //   this.preco = preco;
  // }

  // Produto (this.nome, this.preco);

  // Parâmetros nomeados
  // Produto ({this.nome, this.preco});

  // Valor padrão
  Produto({this.nome, this.preco = 9.99});
}
