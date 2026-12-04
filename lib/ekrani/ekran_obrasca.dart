import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../modeli/stavka.dart';
import '../validatori.dart';

class EkranObrasca extends StatefulWidget {
  const EkranObrasca({super.key, this.stavka});

  final Stavka? stavka;

  @override
  State<EkranObrasca> createState() => _EkranObrascaState();
}

class _EkranObrascaState extends State<EkranObrasca> {
  static const List<String> _zanrovi = [
    'Roman',
    'Znanost',
    'Znanstvena fantastika',
    'Povijest',
    'Poezija',
    'Stručna literatura',
  ];

  final _kljucObrasca = GlobalKey<FormState>();
  final _naslovController = TextEditingController();
  final _autorController = TextEditingController();
  final _stranicaController = TextEditingController();
  final _autorFokus = FocusNode();
  final _stranicaFokus = FocusNode();

  String _zanr = _zanrovi.first;
  FormatKnjige _format = FormatKnjige.tiskana;
  double _prioritet = 3;
  bool _procitano = false;
  bool _favorit = false;

  bool get _uredjivanje => widget.stavka != null;

  @override
  void initState() {
    super.initState();
    final stavka = widget.stavka;
    if (stavka != null) {
      _naslovController.text = stavka.naslov;
      _autorController.text = stavka.autor;
      _stranicaController.text = stavka.brojStranica.toString();
      _zanr = stavka.zanr;
      _format = stavka.format;
      _prioritet = stavka.prioritet.toDouble();
      _procitano = stavka.procitano;
      _favorit = stavka.favorit;
    }
  }

  @override
  void dispose() {
    _naslovController.dispose();
    _autorController.dispose();
    _stranicaController.dispose();
    _autorFokus.dispose();
    _stranicaFokus.dispose();
    super.dispose();
  }

  void _spremi() {
    if (!_kljucObrasca.currentState!.validate()) {
      return;
    }
    final stavka = Stavka(
      id: widget.stavka?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      naslov: _naslovController.text.trim(),
      autor: _autorController.text.trim(),
      brojStranica: int.parse(_stranicaController.text.trim()),
      zanr: _zanr,
      format: _format,
      prioritet: _prioritet.round(),
      procitano: _procitano,
      favorit: _favorit,
    );
    Navigator.pop(context, stavka);
  }

  @override
  Widget build(BuildContext context) {
    final zanrovi = _zanrovi.contains(_zanr) ? _zanrovi : [..._zanrovi, _zanr];

    return Scaffold(
      appBar: AppBar(
        title: Text(_uredjivanje ? 'Uredi knjigu' : 'Nova knjiga'),
      ),
      body: Form(
        key: _kljucObrasca,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              controller: _naslovController,
              textInputAction: TextInputAction.next,
              onFieldSubmitted: (_) => _autorFokus.requestFocus(),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: validirajNaslov,
              decoration: const InputDecoration(
                labelText: 'Naslov',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _autorController,
              focusNode: _autorFokus,
              textInputAction: TextInputAction.next,
              onFieldSubmitted: (_) => _stranicaFokus.requestFocus(),
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: validirajAutora,
              decoration: const InputDecoration(
                labelText: 'Autor',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: _stranicaController,
              focusNode: _stranicaFokus,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              autovalidateMode: AutovalidateMode.onUserInteraction,
              validator: validirajBrojStranica,
              decoration: const InputDecoration(
                labelText: 'Broj stranica ($najmanjeStranica–$najviseStranica)',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            InputDecorator(
              decoration: const InputDecoration(
                labelText: 'Žanr',
                border: OutlineInputBorder(),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: _zanr,
                  isExpanded: true,
                  isDense: true,
                  items: [
                    for (final zanr in zanrovi)
                      DropdownMenuItem(value: zanr, child: Text(zanr)),
                  ],
                  onChanged: (vrijednost) {
                    if (vrijednost != null) {
                      setState(() {
                        _zanr = vrijednost;
                      });
                    }
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Format'),
            RadioGroup<FormatKnjige>(
              groupValue: _format,
              onChanged: (vrijednost) {
                if (vrijednost != null) {
                  setState(() {
                    _format = vrijednost;
                  });
                }
              },
              child: Column(
                children: [
                  for (final format in FormatKnjige.values)
                    RadioListTile<FormatKnjige>(
                      value: format,
                      title: Text(format.naziv),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Text('Prioritet čitanja: ${_prioritet.round()} / 5'),
            Slider(
              value: _prioritet,
              min: 1,
              max: 5,
              divisions: 4,
              label: '${_prioritet.round()}',
              onChanged: (vrijednost) {
                setState(() {
                  _prioritet = vrijednost;
                });
              },
            ),
            CheckboxListTile(
              title: const Text('Pročitano'),
              value: _procitano,
              onChanged: (vrijednost) {
                setState(() {
                  _procitano = vrijednost ?? false;
                });
              },
            ),
            SwitchListTile(
              title: const Text('Favorit'),
              value: _favorit,
              onChanged: (vrijednost) {
                setState(() {
                  _favorit = vrijednost;
                });
              },
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                OutlinedButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('Odustani'),
                ),
                const SizedBox(width: 12),
                FilledButton(
                  onPressed: _spremi,
                  child: Text(_uredjivanje ? 'Spremi promjene' : 'Dodaj'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
