
const int najmanjeStranica = 1;
const int najviseStranica = 5000;

String? validirajNaslov(String? vrijednost) {
  final tekst = vrijednost?.trim() ?? '';
  if (tekst.isEmpty) {
    return 'Naslov je obavezan.';
  }
  if (tekst.length < 2) {
    return 'Naslov mora imati barem 2 znaka.';
  }
  if (tekst.length > 80) {
    return 'Naslov može imati najviše 80 znakova.';
  }
  return null;
}

String? validirajAutora(String? vrijednost) {
  final tekst = vrijednost?.trim() ?? '';
  if (tekst.isEmpty) {
    return 'Autor je obavezan.';
  }
  if (tekst.length < 3) {
    return 'Ime autora mora imati barem 3 znaka.';
  }
  if (tekst.length > 60) {
    return 'Ime autora može imati najviše 60 znakova.';
  }
  if (RegExp(r'^[0-9\s]+$').hasMatch(tekst)) {
    return 'Ime autora ne može sadržavati samo brojke.';
  }
  return null;
}

String? validirajBrojStranica(String? vrijednost) {
  final tekst = vrijednost?.trim() ?? '';
  if (tekst.isEmpty) {
    return 'Broj stranica je obavezan.';
  }
  final broj = int.tryParse(tekst);
  if (broj == null) {
    return 'Unesite cijeli broj, npr. 320.';
  }
  if (broj < najmanjeStranica || broj > najviseStranica) {
    return 'Broj stranica mora biti od $najmanjeStranica do $najviseStranica.';
  }
  return null;
}
