import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const CalculadoraIMC());
}

class CalculadoraIMC extends StatelessWidget {
  const CalculadoraIMC({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculadora de IMC',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const TelaCalculadora(),
    );
  }
}

class TelaCalculadora extends StatefulWidget {
  const TelaCalculadora({Key? key}) : super(key: key);

  @override
  State<TelaCalculadora> createState() => _TelaCalculadoraState();
}

class _TelaCalculadoraState extends State<TelaCalculadora> {
  // Controllers para os campos de texto
  final TextEditingController _pesoController = TextEditingController();
  final TextEditingController _alturaController = TextEditingController();
  
  // Variáveis para armazenar o resultado
  String _resultadoIMC = '';
  String _classificacao = '';
  Color _corResultado = Colors.black;

  // Função para calcular o IMC
  void _calcularIMC() {
    // Validar se os campos estão preenchidos
    if (_pesoController.text.isEmpty || _alturaController.text.isEmpty) {
      setState(() {
        _resultadoIMC = 'Preencha todos os campos!';
        _classificacao = '';
        _corResultado = Colors.red;
      });
      return;
    }

    // Converter os valores para double
    double peso = double.tryParse(_pesoController.text) ?? 0;
    double altura = double.tryParse(_alturaController.text) ?? 0;

    // Validar se os valores são válidos
    if (peso <= 0 || altura <= 0) {
      setState(() {
        _resultadoIMC = 'Valores inválidos!';
        _classificacao = '';
        _corResultado = Colors.red;
      });
      return;
    }

    // Calcular o IMC: peso / altura²
    double imc = peso / pow(altura, 2);

    // Obter a classificação
    String classificacao = _obterClassificacao(imc);
    Color cor = _obterCor(imc);

    // Atualizar o estado da tela
    setState(() {
      _resultadoIMC = 'IMC: ${imc.toStringAsFixed(2)}';
      _classificacao = classificacao;
      _corResultado = cor;
    });
  }

  // Função para determinar a classificação do IMC
  String _obterClassificacao(double imc) {
    if (imc < 18.5) {
      return 'Abaixo do peso';
    } else if (imc >= 18.5 && imc < 25) {
      return 'Peso ideal';
    } else if (imc >= 25 && imc < 30) {
      return 'Sobrepeso';
    } else if (imc >= 30 && imc < 35) {
      return 'Obesidade grau I';
    } else if (imc >= 35 && imc < 40) {
      return 'Obesidade grau II';
    } else {
      return 'Obesidade grau III';
    }
  }

  // Função para determinar a cor baseada no IMC
  Color _obterCor(double imc) {
    if (imc < 18.5) {
      return Colors.orange;
    } else if (imc >= 18.5 && imc < 25) {
      return Colors.green;
    } else if (imc >= 25 && imc < 30) {
      return Colors.yellow.shade700;
    } else {
      return Colors.red;
    }
  }

  // Função para limpar os campos
  void _limparCampos() {
    setState(() {
      _pesoController.clear();
      _alturaController.clear();
      _resultadoIMC = '';
      _classificacao = '';
      _corResultado = Colors.black;
    });
  }

  @override
  void dispose() {
    _pesoController.dispose();
    _alturaController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Calculadora de IMC'),
        centerTitle: true,
        elevation: 0,
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Colors.blue.shade400,
              Colors.blue.shade700,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: 40),
                
                // Ícone decorativo
                const Icon(
                  Icons.fitness_center,
                  size: 80,
                  color: Colors.white,
                ),
                
                const SizedBox(height: 40),
                
                // Card para os campos de entrada
                Card(
                  elevation: 8,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      children: [
                        // Campo de Peso
                        TextField(
                          controller: _pesoController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Peso (kg)',
                            hintText: 'Ex: 70.5',
                            prefixIcon: const Icon(Icons.monitor_weight),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: Colors.grey.shade50,
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        // Campo de Altura
                        TextField(
                          controller: _alturaController,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: 'Altura (m)',
                            hintText: 'Ex: 1.75',
                            prefixIcon: const Icon(Icons.height),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            filled: true,
                            fillColor: Colors.grey.shade50,
                          ),
                        ),
                        
                        const SizedBox(height: 30),
                        
                        // Botões
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _calcularIMC,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.blue.shade700,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 4,
                                ),
                                child: const Text(
                                  'CALCULAR',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                            
                            const SizedBox(width: 12),
                            
                            Expanded(
                              child: ElevatedButton(
                                onPressed: _limparCampos,
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.grey.shade600,
                                  padding: const EdgeInsets.symmetric(vertical: 16),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  elevation: 4,
                                ),
                                child: const Text(
                                  'LIMPAR',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                
                const SizedBox(height: 30),
                
                // Card para exibir o resultado
                if (_resultadoIMC.isNotEmpty)
                  Card(
                    elevation: 8,
                    color: _corResultado.withOpacity(0.1),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                      side: BorderSide(color: _corResultado, width: 2),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        children: [
                          Text(
                            _resultadoIMC,
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: _corResultado,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          
                          if (_classificacao.isNotEmpty) ...[
                            const SizedBox(height: 12),
                            Text(
                              _classificacao,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w500,
                                color: _corResultado,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                
                const SizedBox(height: 30),
                
                // Tabela de referência
                Card(
                  elevation: 4,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Tabela de Referência:',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        _itemReferencia('Abaixo do peso', '< 18.5', Colors.orange),
                        _itemReferencia('Peso ideal', '18.5 - 24.9', Colors.green),
                        _itemReferencia('Sobrepeso', '25.0 - 29.9', Colors.yellow.shade700),
                        _itemReferencia('Obesidade grau I', '30.0 - 34.9', Colors.red.shade400),
                        _itemReferencia('Obesidade grau II', '35.0 - 39.9', Colors.red.shade600),
                        _itemReferencia('Obesidade grau III', '≥ 40.0', Colors.red.shade800),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _itemReferencia(String titulo, String valor, Color cor) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        children: [
          Container(
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: cor,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              titulo,
              style: const TextStyle(fontSize: 14),
            ),
          ),
          Text(
            valor,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.bold,
              color: cor,
            ),
          ),
        ],
      ),
    );
  }
}