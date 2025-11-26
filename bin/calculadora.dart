import 'dart:io';

void main() {
  double numeroUm = 0;
  double numeroDois = 0;
  String operacao = "";
  String? entrada; // <-- removi a leitura antecipada

  List<String> operacoes = <String>["+", "-", "*", "/"];


  void soma () {
    print(numeroUm + numeroDois);
  }

  void subtracao () {
    print(numeroUm - numeroDois);
  }

  void multiplicacao () {
    print(numeroUm * numeroDois);
  }

  void divisao () {
    print(numeroUm / numeroDois);
  }

  void calcular() {
    switch (operacao) {
      case "+":
        soma();

      case "-":
        subtracao();

      case "*":
        multiplicacao();

      case "/":
        divisao();
        break;
    }
  }

  void getOperacao() {
    print("Digite uma operação ${operacoes.toString()}");
    entrada = stdin.readLineSync();

    if (entrada != null) {
      if (operacoes.contains(entrada!)) {
        operacao = entrada!;
      } else {
        print("Operação inválida");
        getOperacao();
      }
    }
  }

  // -------------------------------
  // CORREÇÃO DA ORDEM DE LEITURA
  // -------------------------------

  print("Digite o primeiro valor");
  entrada = stdin.readLineSync(); // <-- leitura agora acontece DEPOIS da mensagem

  if (entrada != null) {
    if (entrada != " ") {
      numeroUm = double.parse(entrada!);
    }
  }

  getOperacao();

  print("Digite o segundo valor");
  entrada = stdin.readLineSync(); // <-- agora leitura ocorre depois da mensagem

  if (entrada != null) {
    if (entrada != "") {
      numeroDois = double.parse(entrada!);
    }
  }

  print("O resultado da operação:");
  calcular();
}
