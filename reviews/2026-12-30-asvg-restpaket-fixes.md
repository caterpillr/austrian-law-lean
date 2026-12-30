# Nacharbeit zum Review des ASVG-Restpakets (AP ASVG-28)

Stand 30. Dezember 2026. Alle 10 Funde am Normtext nachgelesen; keiner abgelehnt. Inoffiziell, keine Rechtsauskunft.

## Funde

| Fund | Erledigung |
| --- | --- |
| K1-1 Z 5/Z 13 | `leistungen` gibt bei jeder in Z 13 genannten Prüfung auch ohne Versicherung dasselbe wie mit, gleich ob Ziffer 5 oder 13 gewählt wird (`asvg_pruefung_ohne_versicherung`). Die Eingabe `unterZ5OderZ8` ist entfallen. **Lesart** (im Modulkopf unter Spannungen): Z 5 erfasst die Versicherten („des Versicherten“), Z 13 fängt die übrigen auf; die Gegenlesart ist dort genannt. |
| K1-2 Kammer | Eigene Eingabe `begruendetWkMitgliedschaft` bei Meister-, Befähigungs- und Konzessionsprüfung, für Z 5 und Z 13 gemeinsam (`Pruefung`). Lesart: Die Klausel gilt nicht für Lehrabschluss- und Ausbilderprüfungen. |
| K2-1 Kinderzuschuss | Antwort: unter 18 ja; Stiefkinder und Enkel nur im Haushalt; ab 18 nur bei weiter bestehender Kindeseigenschaft und auf Antrag (§ 252 gelesen). Der Satz prüft `anspruchFuerKind` mit. |
| K2-2 zwei Funktionen | `Arbeitsunfall.gleichgestellt` und `Taetigkeit` entfernt; der Baum verlinkt `Gleichgestellt176.gleichstellung`. |
| K2-3 nur Eingabe zurück | § 333 Abs 1 Satz 2 rechnet `ergebnis` (`Fall.anspruch`: versichert oder hinterblieben, mit Tod infolge; ohne Tod infolge `nichtGeregelt`). `grundlageMit180` entfernt: § 181b Schlussteil Satz 2 ist `schuelerJahr`, das keine Angabe nach § 180 annimmt. `angerechneteSonderzahlung` speist jetzt `jahrMitSonderzahlungen` für `grundlage179`. |
| K3-1 Baum | Vorbehalt zu Alkohol und privater Pause im Kasten ‚Meist Arbeitsunfall‘ (`au_ja_vorbehalte`), zwei Punkte auf der Seite, Bilder neu. Keine eigene Frage, damit der Baum klein bleibt. |
| K3-2 Z 4 | Eigene Eingabe `oeffentlichRechtlich` für alle drei Grundlagen (RS0114484); ohne sie `nein`. |
| K3-3 §§ 644, 653 | `Fortwirkend617.nachentrichtbareMonate644` (höchstens 180) und `alteBemessungsregeln653` (geboren vor 1955). Die Bemessung nach §§ 238, 243 alter Fassung selbst bleibt ungerechnet; Folge im Modulkopf. |
| K4-1 Unmittelbarkeit | In Frage und Befund als Rechtsprechung ausgewiesen. |
| K4-2 nächster Schritt | Jede der vier Fragen nennt ihn; Meldung nach § 363 Abs 1 (Arbeitgeber, fünf Tage, mehr als drei Tage arbeitsunfähig). |

## Durchgang durch § 176 Abs 1 auf dieselbe Fehlerart

Zusätzlich gefunden und behoben:

- Abs 3 Satz 2: Die Karenz öffnete Leistungen auch für Prüfungen und Wettbewerbe; der Satz nennt nur Kurse (`asvg_karenzkurs_nur_kurs`).
- Z 2: Organspende nur „nach dem OTPG“ (eigene Eingabe).
- Z 5: „berufliche“ Wettbewerbsveranstaltungen (eigene Eingabe neben der Interessenvertretung).
- Z 4: siehe K3-2.

Ohne Änderung: Z 1, 3, 6, 7, 8 bis 12, Abs 2 und Abs 5. Z 8 neben Z 13 ändert kein Ergebnis, beide Ziffern stehen in Abs 3.

## Prüfungen

Geänderte Module und Importeure mit `--wfail` gebaut. `stellen.py` 0 Fehler; `--streng` über die geänderten ASVG-Module 421/421 Absätze,
937/937 Sätze, 0 Warnungen. `check_sources.sh`, `kernlogik`, `zitate_gate`, `hash_gate`, `test_ris`, `test_gesetze`, `test_rechtsprechung`,
Übersichtstests, `dot_export.sh --pruefen` grün; `hinweise.py` 0/0.

Mutation (`-j 1`), auch der früheren Ergänzungen in den alten Modulen (nur die neuen oder geänderten Definitionen):

| Modul | gültig | getötet | überlebt |
| --- | --- | --- | --- |
| `Gleichgestellt176` | 112 | 102 | 10 |
| `Kinderzuschuss207` | 30 | 29 | 1 |
| `Arbeitsunfall` | 31 | 31 | 0 |
| `BemessungUnfall` | 49 | 49 | 0 |
| `Dienstgeberhaftung` (`ergebnis`) | 13 | 13 | 0 |
| `Fortwirkend617` | 10 | 10 | 0 |

Überlebende: Vertauschungen gleichwertiger Argumente oder Regeln (‚oder‘, ‚und‘), die Träger-Angaben der Berufskrankheit (bei einer
Anlagen-Krankheit ohne Wirkung) und die Summanden in `Kinderzuschuss207.gesamt`. `z13` hat keinen gültigen Mutanten (reiner Verweis).

## Offen

- Lesart Z 5/Z 13 ohne eigene Rechtsprechung oder Materialien.
- § 178 Abs 2 trägt weiter zweimal `@key` (bestand schon).
- Der Entscheidungsbaum fragt Alkohol und Unterbrechung nicht ab.

## Nicht geprüft

Kein Gate, kein Vollbau, keine Link-Prüfung mit API-Index. VwGH und VfGH nicht abgefragt. Keine neue Rechtsprechungssuche zu Z 5/Z 13.
Die Zuständigkeit der AUVA für Rettungsunfälle ist nicht am Text geprüft (Frage sagt ‚meist‘).

## Endkontrolle

Die Nacharbeit ganz gelesen, verglichen mit § 176 (alle Absätze), § 363 Abs 1, § 644 Abs 4 und § 653 Abs 3 ASVG; kein Widerspruch, nichts geändert.
Die Lesart, dass Z 13 die nicht Versicherten auffängt, ist im Modul ausgewiesen und bleibt ohne Rechtsprechung.
Nicht nachgelesen: §§ 179, 181, 181b, 207, 252, 333 und die Rechtssätze (dazu das Review); die ersten Teile des Pakets nur über das Review.

## Gate

Volles Gate am 30. Dezember 2026 auf `3443de562`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
