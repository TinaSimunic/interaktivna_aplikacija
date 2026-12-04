enum FormatKnjige { tiskana, ebook, audio }

extension FormatKnjigeNaziv on FormatKnjige {
  String get naziv {
    switch (this) {
      case FormatKnjige.tiskana:
        return 'Tiskana';
      case FormatKnjige.ebook:
        return 'E-knjiga';
      case FormatKnjige.audio:
        return 'Audioknjiga';
    }
  }
}

class Stavka {
  const Stavka({
    required this.id,
    required this.naslov,
    required this.autor,
    required this.brojStranica,
    required this.zanr,
    required this.format,
    required this.prioritet,
    this.procitano = false,
    this.favorit = false,
  });

  final String id;
  final String naslov;
  final String autor;
  final int brojStranica;
  final String zanr;
  final FormatKnjige format;

  final int prioritet;
  final bool procitano;
  final bool favorit;

  Stavka copyWith({
    String? naslov,
    String? autor,
    int? brojStranica,
    String? zanr,
    FormatKnjige? format,
    int? prioritet,
    bool? procitano,
    bool? favorit,
  }) {
    return Stavka(
      id: id,
      naslov: naslov ?? this.naslov,
      autor: autor ?? this.autor,
      brojStranica: brojStranica ?? this.brojStranica,
      zanr: zanr ?? this.zanr,
      format: format ?? this.format,
      prioritet: prioritet ?? this.prioritet,
      procitano: procitano ?? this.procitano,
      favorit: favorit ?? this.favorit,
    );
  }
}
