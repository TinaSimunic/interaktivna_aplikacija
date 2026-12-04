# Čitaonica

Mobilna aplikacija (Flutter) za vođenje popisa knjiga koje korisnik želi pročitati.
Knjige se dodaju kroz obrazac, uređuju, označavaju kao pročitane i brišu.
Na vrhu glavnog ekrana prikazuje se brojač, npr. **Pročitano: 3 / 7**.

## Podržane geste i interakcije

| Gesta / kontrola | Učinak |
|---|---|
| Dodir na gumb **+** | Otvara obrazac za novu knjigu |
| Dodir na kvačicu uz knjigu | Označava knjigu kao pročitanu / nepročitanu |
| **Dugi dodir** na knjigu | Otvara obrazac za uređivanje |
| **Dvostruki dodir** na knjigu | Mijenja oznaku favorita (srce) |
| **Povlačenje** ulijevo ili udesno | Briše knjigu; SnackBar nudi radnju **Poništi** |

## Obrazac

Naslov, autor i broj stranica (1–5000) s validacijom i porukama pogrešaka uz polje,
zatim padajući izbornik za žanr, radio-gumbi za format, klizač za prioritet,
checkbox „Pročitano” i prekidač „Favorit”.

## Struktura

```
lib/
├── main.dart                 ulazna točka i MaterialApp
├── modeli/stavka.dart        klasa Stavka
├── ekrani/ekran_popisa.dart  glavni ekran, stanje popisa (setState)
├── ekrani/ekran_obrasca.dart obrazac za novu / uređivanje stavke
├── widgeti/prikaz_stavke.dart prikaz jedne stavke (StatelessWidget)
└── validatori.dart           funkcije za provjeru unosa
```

## Pokretanje

```
flutter pub get
flutter analyze
flutter run
```

## Snimke zaslona

| Popis stavki | Obrazac s pogreškama | SnackBar nakon brisanja |
|---|---|---|
| ![Popis](screenshots/popis.png) | ![Obrazac](screenshots/obrazac.png) | ![SnackBar](screenshots/snackbar.png) |
