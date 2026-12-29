# Exercice pratique : interface de profil Flutter

Reproduction de la maquette de la **diapositive 196** du cours `flutter V6.pptx`, dans `lib/main.dart`.

**Auteur :** Asma Klida · Module Mobile · Flutter

## Démo en ligne

👉 **https://asmaklida.github.io/tp-profil-flutter/**

## Contenu du dépôt

- `lib/main.dart` : interface de profil complète
- `test/widget_test.dart` : tests des tags et des bascules Like / Follow
- `rapport_profil_flutter.pdf` : rapport de réalisation (3 pages)
- `capture_profil.png` / `capture_active.png` : captures de l'état initial et après interaction

## Lancer le projet

```bash
flutter pub get
flutter run
```

## Correspondance avec l'énoncé (slide 196)

| Élément demandé | Où le trouver dans `lib/main.dart` |
| --- | --- |
| **Stack** | Bandeau violet dégradé + cercles/avatar superposés dans une carte bleu nuit `#1F3048` |
| **Positioned** | `Positioned(left: 0, right: 0, bottom: -48)` centre l'avatar orange `#F5A541` à cheval sur le bandeau ; `Positioned.fill` remplit le fond ; `clipBehavior: Clip.none` autorise le débordement |
| **Wrap** | Organisation automatique des tags `Flutter` (`#4182E6`), `Dart` (`#37BE91`) et `UI/UX` (`#F5A541`) avec `spacing` / `runSpacing` |
| **StatefulWidget + setState()** | `ProfilePage` / `_ProfilePageState` : `_toggleLike()` et `_toggleFollow()` mettent à jour `_isLiked` et `_isFollowing` au clic sur **Like** et **+ Follow** |

## Vérification

```bash
flutter analyze
flutter test
```
