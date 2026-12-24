# Feiertage nach Bundes- und Landesrecht (24. 12. 2026)

Neu: Seite „Feiertage: Welches Gesetz sagt was?“, zwei Module (Feiertagsruhegesetz mit persönlichem Feiertag; Vergleich der
Feiertagsbegriffe samt schulfreien Landestagen), vier Fragen. Kein Gate, kein Vollbau.

## Fundstellen der Module

| Bestimmung | Stelle | tragende Worte |
|---|---|---|
| Art 1 § 1 Abs 1 FRG (`NOR40213432`) | `feiertage` | „Als Feiertage im Sinne dieses Bundesgesetzes gelten folgende Tage“ |
| Art 1 § 1 Abs 2, 3 FRG | `giltFuer` | „sind § 7a und § 33a Abs. 29 … sinngemäß anzuwenden“ |
| § 7a Abs 1 ARG (`NOR40213425`) | `bestimmbar`, `spaetestens`, `bekanntgabe` | „einmal pro Urlaubsjahr“, „spätestens drei Monate im Vorhinein schriftlich“ |
| § 7a Abs 2 ARG | `folge` | „insgesamt daher das doppelte Entgelt“ |
| § 7a Abs 3 ARG | `giltFuer` | „Abweichend von § 1 Abs. 2 Z 2 bis 9“ |
| § 25 Abs 3 Geo (`NOR40159490`) | `zaehlt .gericht` | „die im Feiertagsruhegesetz … genannten Feiertage“ |
| Art 72 Abs 3 WechselG, Art 55 Abs 3 ScheckG | `zaehlt .wechselScheck` | „Samstage, der Karfreitag und der 24. Dezember werden den Feiertagen gleichgestellt“ |
| § 2 Abs 4 SchZG | `zaehlt .schule` | „der Festtag des Landespatrons sowie der Landesfeiertag“ |
| Schulzeitgesetze der neun Länder | `landesSchultage` | Wortlaut im Modulkopf |

## Auslegungen

- „Drei Monate im Vorhinein“: gleicher Monatstag drei Monate davor, sonst Monatsende (wie § 902 Abs 2 ABGB). Fällt er auf
  einen Sonn- oder Feiertag, ist die Grenze offen (zurückberechnete Frist).
- Arbeit am selbst gewählten Tag ohne Ersuchen: nicht geregelt. Länder- und Gemeindebedienstete außerhalb der Betriebe:
  die beiden Bestimmungen sagen nichts.
- Landespatron im Verwaltungs- und Abgabenverfahren: nicht genannt. Bei Zivil-, Strafprozess, Wechsel und Scheck „nein“,
  weil dort die Feiertage des Feiertagsruhegesetzes bzw. die ausdrücklich genannten Tage zählen.
- Spalte „Arbeit frei“ der Tagestabelle meint den Feiertag nach ARG, nicht Kollektivverträge.

## Gesucht je Bundesland

| Land | Schulzeit | Dienstrecht | Veranstaltungsverbot (Karfreitag, Karsamstag, 24. 12.) | Jagd |
|---|---|---|---|---|
| Burgenland | 11. 11. | Karfreitag, 11. 11.; Gemeinden auch 24., 31. 12. | ja | kein Treffer |
| Kärnten | 19. 3., 10. 10. | kein Treffer | ja | kein Treffer |
| Niederösterreich | 15. 11. | 15. 11., 24./31. 12., Karfreitag 4 Stunden | ja | kein Treffer |
| Oberösterreich | 4. 5. | kein Treffer | kein Treffer | kein Treffer |
| Salzburg | 24. 9. | Kinderbetreuung der Gemeinden | ja | kein Treffer |
| Steiermark | 19. 3. | kein Treffer | kein Treffer | kein Treffer |
| Tirol | 19. 3. | kein Treffer | kein Treffer | kein Treffer |
| Vorarlberg | 19. 3. | Betreuungspersonal der Gemeinden | kein Treffer | kein Treffer |
| Wien | 15. 11. | kein Treffer | kein Treffer | kein Treffer |

Landarbeit: aus dem vorhandenen Modul. „Kein Treffer“ heißt: mit den Volltextsuchen im RIS nichts gefunden, nicht, dass es
nichts gibt. Titelsuchen nach Feiertagsruhe im Landesrecht brachten nur Apotheken- und Öffnungsregeln.

## Offenes

- Protestantengesetz und Orientalisch-orthodoxes Kirchengesetz: keine Feiertagsbestimmung gefunden. Universitätsgesetz:
  keine Feiertage (§ 52 überlässt freie Zeiten dem Senat). Verordnung 1182/71 nicht aufgenommen (im Projekt nicht belegt).
- Öffnungszeiten am Samstag und Verordnungen der Länder sind auf der Seite nicht behandelt.
- Die Dienstrechtszeilen der Länder stehen nur auf der Seite (mit RIS-Link), nicht im Modell.
- Die neuen Landesschulgesetze haben noch keine eigene Gesetzesseite (Hinweis von `verify/test_gesetze.py`).
- Seite nicht im Browser angesehen; nur der Seitenbau wurde geprüft.

## Prüfungen

Eigene Module samt Fragen mit `--wfail` gebaut. Mutationstest: Feiertagsmodul 101 Mutanten, 96 getötet, 3 überlebt
(gleichwertig: Monat 0 statt 1 ergibt dieselbe Tageszahl; die Karfreitagswertung wirkt rückwärts nicht), 2 ungültig;
Vergleichsmodul 88 Mutanten, alle getötet.
