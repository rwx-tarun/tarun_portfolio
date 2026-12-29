# Tarun Singh Portfolio

A Flutter portfolio site using the look of the
[Flutter Minimal Website](https://github.com/Codelessly/FlutterMinimalWebsite)
template (colours, typography, layout and photos).

The showcase page (`lib/showcase/`) opens first. The classic site is at
`/#/classic`.

- **Edit content:** `lib/data/portfolio.dart`; showcase text is in
  `lib/showcase/showcase_data.dart` and `showcase_page.dart`
- **Edit theme:** `lib/components/color.dart` and `lib/components/typography.dart`
- **Run:** `flutter run -d chrome`
- **Build:** `flutter build web` (output in `build/web`)

URLs use the `#` style (`/#/experience`), so the build works on any static host.
When hosting under a sub-path, build with `--base-href "/sub-path/"`.
