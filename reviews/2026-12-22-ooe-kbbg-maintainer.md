# PR #1263 (Oö. KBBG): Erledigung des Reviews durch die Maintainer

Grundlage: `reviews/2026-12-22-ooe-kbbg-review.md` (10 Befunde). Jeder Befund wurde am Text geprüft (RIS, 22. Dezember 2026: §§ 2, 3,
3a, 7, 8, 23, 27 Oö. KBBG, die früheren Fassungen von §§ 3, 3a, 8, 27, die vier Übergangsartikel; Rechtssätze und Entscheidungstexte
VwGH 95/08/0240 und 2601/77, Rechtssätze 84/03/0354). Alle zehn tragen.

| Befund | Erledigung |
|---|---|
| 1 | `offen` bleibt. Kopf nennt die Abweichung von `Grundlagen/Lebensalter.lean`, `SchPflG/` und `NOeKGG/`; der Schulbeginn-Satz und sein Beispiel sind gestrichen. Befund, Frage, Fall und Webseite sagen, dass die neuere Rechtsprechung (95/08/0240) für die Ablaufregel spricht. |
| 2 | Neuer Ausgang `widerspruechlicheEingaben` (verpflichtend, aber kein Kindergarten oder schon in der Schule), Satz `beitragsart_widerspruch`. |
| 3 | `tabelle_mindest_hoechst` (zwölf Paare) und `tabelle_ueberschreitung`. |
| 4 | `beitragsart` und `wochenGeoeffnetGenuegt` nehmen den Stichtag (`aeltereFassung` vor dem 1. September 2024, `offen` vor dem 1. September 2023); `lage` antwortet für Arbeitsjahre vor 2019 `vorGeltendemRecht`, `pflichtigW` `offen`. Grenztage als Beispiele. Die alten Wortlaute stehen in den Köpfen. |
| 5 | Voller Satz zitiert, als Stammrechtssatz aus 2601/77 (zu § 5 FamLAG, Rechtsverlust) eingeordnet; zur Strafmündigkeit X01. |
| 6 | Lücken (Aufnahme, Bewilligung, Aufsicht, Finanzierung, Strafen) in Modulen, Fragen und Fall genannt. |
| 7 | ‚Zwei Gruppen derselben Organisationsform‘ in Befund, Docstrings, Fall und Webseite. |
| 8 | `ersterPflichtjahr` und `fuenftesVollendet` verwenden `NOeKGG.Anschluss`, `vollendetBisAblauf_31_8` beruht auf `Datum.bis_31_august`, `groessteGruppe` auf `gruppenzahl`; `le_trans'` ersetzt durch `Pflichtschablone.le_trans`. |
| 9 | ‚Der erste 31. August am oder nach dem Tag der Vollendung‘. |
| 10 | Fragen-Kopf mit Stand; ‚weder frei noch betrieblich‘ erklärt; Urlaubsfrage neu gefasst. |

Außerdem: Art XII LGBl 47/2019 (`LOO40019914`) als Eintrag in `stand/`, die früheren Fassungen als `historisch`; Gesetzesseite für das
Oö. KBBG angelegt.

**Offen:** Art III LGBl 59/2010 (`LOO40018173`) hat keinen eigenen Eintrag in `stand/`: `verify/test_ris.py` lässt im Landesrecht zwei
Einträge mit derselben Artikelnummer nicht zu. Die Nummer steht in der Notiz des Eintrags zu Art III LGBl 56/2023; im Modulkopf wird der
Artikel deshalb ohne Dokumentnummer genannt.

## Mutation

`tools/mutiere.py` über die im Review genannten und die geänderten Definitionen: 223 Mutanten, 221 gültig, 218 getötet, 3 überlebt.

* `Teilung.gleichzeitigHoechst`, Hort 23 → 24: Testlücke, Beispiel ergänzt (nach dem Lauf, nicht erneut mutiert).
* `pflichtigW`, `pflichtEndeJahr` → `schulbeginnJahr`: gleichwertig (`pflicht_endet_mit_schulbeginn`).
* `beitragsart`, letzter Zweig `frei`: unerreichbar (freie Einrichtung ohne Pflicht ist vorher abgefangen, Pflichtbesuch ist
  Kindergarten vor der Schule), daher gleichwertig.

`ersterPflichtjahr` und `fuenftesVollendet` sind jetzt Verweise ohne eigene Mutanten.

## Gate

Volles Gate am 22. 12. 2026 auf dc4fd7af: alle 18 Prüfungen grün, samt Negativkontrollen.
