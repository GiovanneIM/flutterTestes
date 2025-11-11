import 'package:flutter/material.dart';

// Função principal
// Renderiza uma instância da classe MyApp
void main() {
  runApp(const MyApp());
}

// CLASSE MyApp
// Classe principal, é o aplicativo
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // Função de build do aplicativo
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',

      // Tema do aplicativo
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrangeAccent),
      ),

      // Definindo a página Home
      home: const MyHomePage(title: 'Contador'),
    );
  }
}

// PÁGINA HOME
// Página inicial do aplicativo
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

// ESTADO (layout) DA HOME PAGE
class _MyHomePageState extends State<MyHomePage> {
  // Iniciando o contador
  int _counter = 0;

  // Função para incrementar o contador
  void _incrementCounter() {
    setState(() {
      _counter++;
    });
  }

  void _decrementCounter() {
    setState(() {
      _counter--;
    });
  }

  // Função de build da Página
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /* "HEADER" DA PÁGINA*/
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),

      /* CORPO DA PÁGINA */
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text('Contador:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),

      /* BOTÕES FLUTUANTES - Botão exibido sobre o corpo, no canto inferior direito */
      floatingActionButton: Row(
				// Posiciona os filhos da Row, no fim do eixo
        mainAxisAlignment: MainAxisAlignment.end, 

				// Array com os filhos da Row
        children: [
          // BOTÃO QUE DECREMENTA O CONTADOR
          FloatingActionButton(
            onPressed: _decrementCounter,
            tooltip: 'Decrement',
            child: const Icon(Icons.remove),
          ),
          
					const SizedBox(width: 12), // Espaço entre os botões

          // BOTÃO QUE INCREMENTA O CONTADOR
          FloatingActionButton(
            onPressed: _incrementCounter,
            tooltip: 'Increment',
            child: const Icon(Icons.add),
          ),
        ],
      ),

      /* BOTÃO QUE INCREMENTA O CONTADOR */
      // floatingActionButton: FloatingActionButton(
      //   onPressed: _incrementCounter,
      //   tooltip: 'Increment',
      //   child: const Icon(Icons.add),
      // ),
    );
  }
}
