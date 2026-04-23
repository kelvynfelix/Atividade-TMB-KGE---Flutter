import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(debugShowCheckedModeBanner: false, home: CalculadoraTMB()),
  );
}

class CalculadoraTMB extends StatefulWidget {
  @override
  _CalculadoraTMBState createState() => _CalculadoraTMBState();
}

class _CalculadoraTMBState extends State<CalculadoraTMB> {
  final _pesoCtrl = TextEditingController();
  final _alturaCtrl = TextEditingController();
  final _idadeCtrl = TextEditingController();

  String genero = "Masculino";
  double fta = 1.2;
  double resultado = 0;

  void calcularTMB() {
    final peso = double.tryParse(_pesoCtrl.text) ?? 0;
    final altura = double.tryParse(_alturaCtrl.text) ?? 0;
    final idade = int.tryParse(_idadeCtrl.text) ?? 0;

    // Valida se todos os campos foram preenchidos
    if (peso <= 0 || altura <= 0 || idade <= 0) {
      setState(() => resultado = 0);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Preencha todos os campos corretamente.")),
      );
      return;
    }

    // Fórmula de Harris-Benedict (conforme especificado na atividade)
    // Homem:  TMB = FTA * { 66 + [(13.7 x Peso) + (5 x Altura(cm)) - (6.8 * Idade)] }
    // Mulher: TMB = FTA * { 655 + [(9.6 x Peso) + (1.8 x Altura(cm)) - (4.7 * Idade)] }
    setState(() {
      double tmb;
      if (genero == "Masculino") {
        tmb = 66 + (13.7 * peso) + (5 * altura) - (6.8 * idade);
      } else {
        tmb = 655 + (9.6 * peso) + (1.8 * altura) - (4.7 * idade);
      }
      resultado = tmb * fta;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Calculadora de TMB"), centerTitle: true),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Idade ──────────────────────────────────────────
            Text("Idade (anos)"),
            SizedBox(height: 6),
            TextField(
              controller: _idadeCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Ex: 30",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            // ── Peso ───────────────────────────────────────────
            Text("Peso (kg)"),
            SizedBox(height: 6),
            TextField(
              controller: _pesoCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Ex: 75",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),

            // ── Altura ─────────────────────────────────────────
            Text("Altura (cm)"),
            SizedBox(height: 6),
            TextField(
              controller: _alturaCtrl,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                hintText: "Ex: 170",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),

            // ── Gênero ─────────────────────────────────────────
            Text("Selecione o Gênero:"),
            RadioListTile<String>(
              title: Text("Masculino"),
              value: "Masculino",
              groupValue: genero,
              onChanged: (v) => setState(() => genero = v!),
            ),
            RadioListTile<String>(
              title: Text("Feminino"),
              value: "Feminino",
              groupValue: genero,
              onChanged: (v) => setState(() => genero = v!),
            ),
            SizedBox(height: 8),

            // ── Nível de atividade ─────────────────────────────
            Text("Nível de Atividade Física:"),
            SizedBox(height: 8),
            DropdownButtonFormField<double>(
              value: fta,
              decoration: InputDecoration(border: OutlineInputBorder()),
              items: [
                DropdownMenuItem(value: 1.2, child: Text("Sedentário")),
                DropdownMenuItem(value: 1.375, child: Text("Levemente ativo")),
                DropdownMenuItem(
                  value: 1.55,
                  child: Text("Moderadamente ativo"),
                ),
                DropdownMenuItem(value: 1.725, child: Text("Altamente ativo")),
                DropdownMenuItem(value: 1.9, child: Text("Extremamente ativo")),
              ],
              onChanged: (v) => setState(() => fta = v!),
            ),
            SizedBox(height: 24),

            // ── Botão ──────────────────────────────────────────
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: calcularTMB,
                child: Text("CALCULAR"),
              ),
            ),
            SizedBox(height: 24),

            // ── Resultado ──────────────────────────────────────
            Text("Resultado da TMB:"),
            SizedBox(height: 8),
            Center(
              child: Text(
                resultado > 0
                    ? "${resultado.toStringAsFixed(0)} kcal/dia"
                    : "__ kcal/dia",
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
