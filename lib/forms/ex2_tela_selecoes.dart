import 'package:flutter/material.dart';

class TelaSelecoes extends StatefulWidget {
  const TelaSelecoes({super.key});

  @override
  State<TelaSelecoes> createState() => _TelaSelecoesState();
}

class _TelaSelecoesState extends State<TelaSelecoes> {
  String? _cidadeSelecionada;
  String? _paisSelecionado;
  bool _aceitoTermos = false;
  String? _pronomeSelecionado;

  final List<String> _cidades = ['Carnauba dos Dantas', 'Picui', 'Acari', 'Parelhas'];
  final List<String> _paises = ['Brasil', 'Japao', 'Angola', 'Iraque'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Formulário com Seleções'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 10),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'Cidade'),
              value: _cidadeSelecionada,
              items: _cidades.map((cidade) {
                return DropdownMenuItem(value: cidade, child: Text(cidade));
              }).toList(),
              onChanged: (value) => setState(() => _cidadeSelecionada = value),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration: const InputDecoration(labelText: 'País'),
              value: _paisSelecionado,
              items: _paises.map((pais) {
                return DropdownMenuItem(value: pais, child: Text(pais));
              }).toList(),
              onChanged: (value) => setState(() => _paisSelecionado = value),
            ),
            const SizedBox(height: 24),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Checkbox(
                  value: _aceitoTermos,
                  onChanged: (value) => setState(() => _aceitoTermos = value ?? false),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 12),
                      const Text(
                        'Aceito os termos de uso',
                        style: TextStyle(fontSize: 16, color: Colors.black87),
                      ),
                      if (!_aceitoTermos)
                        const Padding(
                          padding: EdgeInsets.only(top: 4.0),
                          child: Text(
                            'Obrigatório aceitar os termos',
                            style: TextStyle(color: Colors.red, fontSize: 13),
                          ),
                        ),
                    ],
                  ),
                )
              ],
            ),
            const SizedBox(height: 24),
            const Text(
              'Como você prefere ser chamado?',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w500, color: Colors.black87),
            ),
            const SizedBox(height: 8),
            Column(
              children: [
                RadioListTile<String>(
                  title: const Text('Sr.'),
                  value: 'Sr.',
                  groupValue: _pronomeSelecionado,
                  onChanged: (value) => setState(() => _pronomeSelecionado = value),
                  contentPadding: EdgeInsets.zero,
                ),
                RadioListTile<String>(
                  title: const Text('Sra.'),
                  value: 'Sra.',
                  groupValue: _pronomeSelecionado,
                  onChanged: (value) => setState(() => _pronomeSelecionado = value),
                  contentPadding: EdgeInsets.zero,
                ),
                RadioListTile<String>(
                  title: const Text('Pokemon'),
                  value: 'Pokemon',
                  groupValue: _pronomeSelecionado,
                  onChanged: (value) => setState(() => _pronomeSelecionado = value),
                  contentPadding: EdgeInsets.zero,
                ),
              ],
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFE8EEF5),
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                    side: const BorderSide(color: Color(0xFFD0D9E5)),
                  ),
                ),
                onPressed: () {},
                child: const Text('Enviar', style: TextStyle(color: Color(0xFF4A709C), fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}