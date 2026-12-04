import 'package:flutter/material.dart';

import '../modeli/stavka.dart';

/// Prikaz jedne knjige. Podatke prima kroz konstruktor, a promjene
/// javlja roditelju povratnim pozivima.
class PrikazStavke extends StatelessWidget {
  const PrikazStavke({
    super.key,
    required this.stavka,
    required this.onProcitanoPromijenjeno,
    required this.onFavoritPromijenjen,
    required this.onUredi,
  });

  final Stavka stavka;
  final ValueChanged<bool> onProcitanoPromijenjeno;
  final VoidCallback onFavoritPromijenjen;
  final VoidCallback onUredi;

  @override
  Widget build(BuildContext context) {
    final tema = Theme.of(context);
    final stil = tema.textTheme.titleMedium?.copyWith(
      decoration: stavka.procitano ? TextDecoration.lineThrough : null,
      color: stavka.procitano ? tema.disabledColor : null,
    );

    // Dvostruki dodir mijenja favorit, dugi dodir otvara uređivanje.
    return InkWell(
      onDoubleTap: onFavoritPromijenjen,
      onLongPress: onUredi,
      child: ListTile(
        leading: Checkbox(
          value: stavka.procitano,
          onChanged: (vrijednost) => onProcitanoPromijenjeno(vrijednost ?? false),
        ),
        title: Text(stavka.naslov, style: stil),
        subtitle: Text(
          '${stavka.autor}\n'
          '${stavka.zanr} · ${stavka.format.naziv} · '
          '${stavka.brojStranica} str. · prioritet ${stavka.prioritet}/5',
        ),
        isThreeLine: true,
        trailing: Icon(
          stavka.favorit ? Icons.favorite : Icons.favorite_border,
          color: Colors.red,
        ),
      ),
    );
  }
}
