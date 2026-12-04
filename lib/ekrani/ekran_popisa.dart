import 'package:flutter/material.dart';

import '../modeli/stavka.dart';
import '../widgeti/prikaz_stavke.dart';
import 'ekran_obrasca.dart';

class EkranPopisa extends StatefulWidget {
  const EkranPopisa({super.key});

  @override
  State<EkranPopisa> createState() => _EkranPopisaState();
}

class _EkranPopisaState extends State<EkranPopisa> {
  final List<Stavka> _stavke = [
    const Stavka(
      id: 'pocetna-1',
      naslov: 'Zločin i kazna',
      autor: 'Fjodor Dostojevski',
      brojStranica: 576,
      zanr: 'Roman',
      format: FormatKnjige.tiskana,
      prioritet: 4,
      procitano: true,
    ),
    const Stavka(
      id: 'pocetna-2',
      naslov: 'Kratka povijest vremena',
      autor: 'Stephen Hawking',
      brojStranica: 256,
      zanr: 'Znanost',
      format: FormatKnjige.ebook,
      prioritet: 3,
      favorit: true,
    ),
    const Stavka(
      id: 'pocetna-3',
      naslov: 'Dune',
      autor: 'Frank Herbert',
      brojStranica: 688,
      zanr: 'Znanstvena fantastika',
      format: FormatKnjige.audio,
      prioritet: 5,
    ),
  ];

  int get _brojProcitanih => _stavke.where((s) => s.procitano).length;

  Future<void> _otvoriObrazac({Stavka? stavka}) async {
    final rezultat = await Navigator.push<Stavka>(
      context,
      MaterialPageRoute(builder: (context) => EkranObrasca(stavka: stavka)),
    );
    if (!mounted || rezultat == null) {
      return;
    }
    final poruka = stavka == null ? 'Knjiga je dodana.' : 'Knjiga je ažurirana.';
    setState(() {
      final indeks = _stavke.indexWhere((s) => s.id == rezultat.id);
      if (indeks == -1) {
        _stavke.add(rezultat);
      } else {
        _stavke[indeks] = rezultat;
      }
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(poruka)));
  }

  void _promijeniProcitano(Stavka stavka, bool vrijednost) {
    setState(() {
      final indeks = _stavke.indexWhere((s) => s.id == stavka.id);
      if (indeks != -1) {
        _stavke[indeks] = stavka.copyWith(procitano: vrijednost);
      }
    });
  }

  void _promijeniFavorit(Stavka stavka) {
    setState(() {
      final indeks = _stavke.indexWhere((s) => s.id == stavka.id);
      if (indeks != -1) {
        _stavke[indeks] = stavka.copyWith(favorit: !stavka.favorit);
      }
    });
  }

  void _obrisi(Stavka stavka) {
    final indeks = _stavke.indexWhere((s) => s.id == stavka.id);
    if (indeks == -1) {
      return;
    }
    setState(() {
      _stavke.removeAt(indeks);
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('Obrisano: ${stavka.naslov}'),
          action: SnackBarAction(
            label: 'Poništi',
            onPressed: () {
              setState(() {
                _stavke.insert(
                  indeks > _stavke.length ? _stavke.length : indeks,
                  stavka,
                );
              });
            },
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Čitaonica')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _otvoriObrazac(),
        tooltip: 'Nova knjiga',
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Pročitano: $_brojProcitanih / ${_stavke.length}',
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          Expanded(
            child: _stavke.isEmpty
                ? const Center(
                    child: Text('Popis je prazan. Dodajte prvu knjigu.'),
                  )
                : ListView(
                    children: [
                      for (final stavka in _stavke)
                        Dismissible(
                          key: ValueKey(stavka.id),
                          background: const _PozadinaBrisanja(
                            poravnanje: Alignment.centerLeft,
                          ),
                          secondaryBackground: const _PozadinaBrisanja(
                            poravnanje: Alignment.centerRight,
                          ),
                          onDismissed: (_) => _obrisi(stavka),
                          child: PrikazStavke(
                            stavka: stavka,
                            onProcitanoPromijenjeno: (vrijednost) =>
                                _promijeniProcitano(stavka, vrijednost),
                            onFavoritPromijenjen: () => _promijeniFavorit(stavka),
                            onUredi: () => _otvoriObrazac(stavka: stavka),
                          ),
                        ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _PozadinaBrisanja extends StatelessWidget {
  const _PozadinaBrisanja({required this.poravnanje});

  final Alignment poravnanje;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.red,
      alignment: poravnanje,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: const Icon(Icons.delete, color: Colors.white),
    );
  }
}
