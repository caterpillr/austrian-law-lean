# LiegTeilG, Paket 1: Liegenschaftsteilungsgesetz (BGBl. Nr. 3/1930)

Stand: 22. Dezember 2026, Zweig `liegteilg-1`. Keine Rechtsauskunft.

## Umfang

43 Dokumente im Rechtsstand (`stand/LiegTeilG-10001787.json`), darunter die §§ 7 und 8 zweimal (Stammgesetz und dRGBl. I S 216/1944) und die Artikel. `tools/stellen.py --streng`: alle Absätze und Sätze zugeordnet,
0 Fehler, 0 Warnungen.

| Modul | Bestimmungen |
| --- | --- |
| `LiegTeilG/Uebergangsrecht` | §§ 34, 36 bis 39, §§ 7 und 8 (1944), Art 2, 17 § 6, 31, 32, 32 § 8 |
| `LiegTeilG/Teilungsplan` | §§ 1, 2, 3a |
| `LiegTeilG/Abschreibungsverfahren` | §§ 3 bis 6, 13 Abs 1 und 2, 16 Satz 3 (Rang) |
| `LiegTeilG/Einspruchsverfahren` | §§ 7 bis 12, 14, 20 |
| `LiegTeilG/Anlagenverfahren` | §§ 15, 16, 18, 19, 21, 22 |
| `LiegTeilG/ZweiGerichte` | §§ 23 bis 25 |
| `LiegTeilG/Grundkataster` | §§ 26, 28, 31 bis 33 |
| `LiegTeilG/Gesetzeskopf` | § 0 |

In `LiegTeilG/Abschreibung` und `LiegTeilG/Aufforderung` sind nur `@key`-Verweise ergänzt. `Fragen/Grundstuecksteilung` hat zwei neue Fragen (Straße ohne Zustimmung; Plan vom Geometer).

## Lesarten und Annahmen

* Ohne ‚nur‘ kein Umkehrschluss: die Funktionen geben außerhalb des geregelten Falls ‚offen‘.
* § 3 Abs 1 nach OGH RS0131185 und RS0132926 für Miteigentümer und Nacherben teleologisch reduziert; RS0066239 (1965) spricht für Miteigentümer anders (Spannung im Modul).
* § 20 Abs 2 Satz 1: das Verschulden trägt die Haftung (RS0066358, 1977, zur alten Fassung). Der Wortlaut der geltenden Fassung nennt es nicht.
* § 28 Abs 3: Überschreitung der Frist nach der Freie-Tage-Regel des Grundbuchsverfahrens (`GBG.Grundbuchsfristen.fristGB`), obwohl § 28 Abs 4 auf das Außerstreitverfahren verweist. Nicht geprüft.
* § 1 Abs 1 Z 3: ‚mindestens zwei Jahre‘ als 24 Monate.
* § 2: der Tag des Antrags bestimmt die Fassung, § 39 Abs 3 und 4 knüpfen an Bescheinigung und Speicherung an.
* § 11: fehlt eine Voraussetzung, sagt die Funktion, dass der Einspruch nicht unter § 11 fällt.

## Übergangsrecht

Eine Funktion entscheidet die Fassung: `Uebergangsrecht.fassungGilt` (Vergleich nur in `neuesRecht`).

| Ereignis | Stichtag | davor | ab |
| --- | --- | --- | --- |
| Antrag (§ 2) | 1. 1. 2009 / 1. 5. 2012 | alte Fassung | Fassung 2008 / 2012 |
| Abschreibung (§§ 3 Abs 3, 4 Abs 4) | 1. 5. 2012 | nur Ausfertigung | auch Zustimmung, Treuhänder |
| Antrag (§ 3a) | 1. 11. 2012 | offen | Eintragung unterbleibt ohne Angabe |
| Beschluss (§§ 13, 16) | 1. 1. 2009 / 1. 7. 2013 | offen | Fassung 2008 / 2013 (Rang) |
| §§ 14, 15, 19, 22 | 1. 1. 2009 | alte Fassung | Fassung 2008 |
| §§ 18, 20, 32 | 1. 1. 2009 / 1. 5. 2012 | alt | 2008 / 2012 |
| Aufhebung §§ 17, 22a, 28a, 30 | 1. 1. 2009 | in Kraft | außer Kraft |
| Sonderverfahren (§ 39 Abs 5): Entscheidung | 1. 1. 2009 | alt, auch bei Einlangen davor | neu, auch bei Einlangen davor (RS0127788) |
| Plan (§ 39 Abs 3): Bescheinigung | 1. 1. 2009 | keine Ganzheit | nur zur Gänze |
| Frühere lastenfreie Abschreibung (Art 2) | 6. 7. 1961 | zählt für die Fünfjahressperre | offen |
| Verhalten (Art 32 Z 16, Strafe § 28) | 1. 1. 1998 | 5 000 S | 6 500 S, ab 2002 500 Euro |
| Abhandlung (Art 32 § 8) | 1. 1. 2005 | alt | neu |
| Ausdehnung §§ 15 bis 22a (1944) | 1. 10. 1944 | nur, wo schon geltend | überall |

Wertgrenzen: § 13: 12 500 S (ab 1. 8. 1989), 16 900 S (1998), 1 300 Euro (2002), 2 000 Euro (2009). §§ 17, 18 alt: 50 000 S, 67 600 S, 5 200 Euro, seit 2009 aufgehoben. § 28: 5 000 S, 6 500 S, 500 Euro.
Vor dem 1. 8. 1989: `none` (keine Fassung im RIS abgerufen).

## Geänderte veröffentlichte Ergebnisse

Keine. Kein bestehendes Modul rechnet anders, keine Signatur ist geändert.

## Rechtsprechung

Abgefragt am 22. Dezember 2026 (OGH je Paragraph, VwGH zu §§ 1, 2, 3a, 13, 15, 16, 18, 20, 28, 32, 39, VfGH je Norm und Volltext). Zu §§ 3, 4, 5, 15, 18, 20, 32 alle Treffer abgerufen. Die im Kopf der Module genannten
Rechtssätze sind eingeordnet, die übrigen nur summarisch nach Thema oder gar nicht; lange Rechtssätze wurden beim Sichten teils nur am Anfang gelesen.
VfGH: zu den Normen null Rechtssätze; Volltext neun Entscheidungen, darunter V12/87 (§ 28: keine Ausnahme wegen Kosten) und V86/06 (§§ 15 ff nicht geprüft, Antrag zurückgewiesen).
Zu den Übergangsbestimmungen der Artikel: Suchworte in den Entscheidungstexten ohne Ertrag bis auf 5Ob20/76 (nicht gelesen).

## Nicht modelliert

`@nicht-modelliert`: § 3 Abs 4 und § 13 Abs 2 Satz 3 (Verständigung), § 6 Abs 1 (Zustellvorschriften), § 6 Abs 2 Satz 1 und 3 (keine Erstreckung, keine Wiedereinsetzung), § 7 Abs 1 Satz 2 (Verständigung),
Art 17 § 6 (Sprachklausel), Art 32 Z 1 Satz 1 und lit a bis c (andere Gesetze), Art 32 Z 16 Satz 2.
Außerdem: Planbescheinigung nach § 39 VermG, Teilung ohne wirtschaftliches Interesse (RS0066232), Rekursfristen, Einbücherung nach § 18 Abs 2 alt.

## Mutation

`tools/mutiere.py` über die acht neuen Module, `-j 1`: 546 Mutanten, 510 gültig, 508 getötet, 2 überlebt, 36 ungültig. Keine Definition ohne Killer oder ohne gültigen Mutanten, kein Satz ohne brechenden Mutanten.
(Der erste Lauf hatte 26 Überlebende, vor allem Grenztage und die Daten des § 0; sie sind durch zusätzliche Sätze und Beispiele gebunden.)

Die zwei Überlebenden sind gleichwertig: in `zulaessigMitAnderenGesetzen` und `faelltUnter11` werden nur die beiden Argumente von `Wertung.und` vertauscht.

Die Änderungen an `Abschreibung`, `Aufforderung` (nur Docstrings) und die zwei neuen Fragen sind nicht mutiert.

## Nicht geprüft

* Kein Gate, kein Vollbau, keine Linkprüfung der Webseite (`verify/ApiIndex.lean` braucht den Vollbau).
* **`verify/test_ris.py` schlägt in diesem Stand fehl** (`Doppelter Eintrag in stand.json`, LiegTeilG §§ 7 und 8). Die §§ 7 und 8 aus dRGBl. I S 216/1944 stehen im RIS unter derselben Bezeichnung wie die §§ 7 und 8
  des Stammgesetzes. Nötig sind zwei Zeilen in `UEBERGANGSPARAGRAPHEN` (wie für das WGG, Commit fba0f030). `verify/` lag außerhalb des Auftrags; mit dem Zusatz liefen alle 89 Tests durch.
* Vorfassungen vor dem 1. 8. 1989 (außer § 2 ab 1969 und dem Stammwortlaut von 1930).
* Die Kundmachungstage der Novellen.
