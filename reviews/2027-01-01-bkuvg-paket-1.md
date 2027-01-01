# B-KUVG Paket 1: Umfang der Versicherung und Beiträge (§§ 1 bis 30b)

Stand 1. Jänner 2027, Gesetzesnummer 10008215. Keine Rechtsauskunft.

## Umfang

Erster Teil des B-KUVG samt §§ 30a und 30b. Die Grenze „§ 30“ des Auftrags wurde um §§ 30a und 30b (Abschnitt VI, Sonderbestimmungen)
erweitert, weil beide zum Ersten Teil gehören und Melde- und Beitragsrecht einzelner Gruppen ändern.

Module unter `AustrianLawLean/BKUVG/`:

| Modul | Paragrafen | Neu oder geändert |
|---|---|---|
| `Pflichtversicherung` | §§ 1 bis 4 | neu geschrieben; die frühere Schnittstelle (`Gruppe`, `Person`, `krankenversicherung`) entfällt |
| `Zeitraum` | §§ 5 bis 7 | neu |
| `FreiwilligeVersicherung` | §§ 7a, 7b, 8, 22c | neu |
| `BeitraegeKrankenversicherung` | §§ 18 bis 24b | neu |
| `Beitraege` | §§ 19 bis 22 | geändert (Werte 2027, Zuordnungen zu § 22) |
| `Meldungen` | §§ 9 bis 17, 30a, 30b | neu |
| `Unfallbeitraege` | §§ 25 bis 30 | neu |

Zuordnung: 163 von 163 Absätzen, 432 von 432 Sätzen (`tools/stellen.py --streng`, 0 Fehler, 0 Warnungen; viele davon als nicht modelliert mit
Begründung). § 20b Abs 1 und 3 rechnet das bestehende Modul `BKUVG.Angehoerige`.

Übersichtsseiten: eine Frist (Weiterversicherung), zwei Meldepflichten, zwei Beträge, drei Befunde (je eigene Datei `BKUVG-1`). Drei Fragen in
`Fragen/Beamtenversicherung`. Eine Fehlerseite: `site/fehler/bkuvg-3-z-3-z-33.md`.

## Tragende Stellen

| Funktion | Stelle | Tragende Worte |
|---|---|---|
| `Pflichtversicherung.erfasst` | § 1 Abs 1 | „nach diesem Bundesgesetz … versichert“ je Ziffer |
| `Pflichtversicherung.z17Erfasst` | § 1 Abs 1 Z 17 | „nach Ablauf des 31. Dezember 1998 begründet wird“, Länder „31. Dezember 2000“ |
| `Pflichtversicherung.geldleistungsKreis` | § 3 Z 3 | „Anspruch auf eine Geldleistung der in § 1 Abs. 1 Z …“ |
| `FreiwilligeVersicherung.mindestdauer` | § 7b Abs 1 | „mindestens 26 Wochen oder unmittelbar vorher mindestens sechs Wochen“ |
| `FreiwilligeVersicherung.antragsfristEnde` | § 7b Abs 2 | „innerhalb von sechs Monaten ab dem Tag der Zustellung dieser Verständigung“ |
| `BeitraegeKrankenversicherung.beitragsart` | § 20 Abs 1 bis 1c | „7,635%“, „7,65%“, „9,05%“, „3,35%“ |
| `BeitraegeKrankenversicherung.erstattung` | § 24b | Erstattung über der Höchstbeitragsgrundlage |
| `Meldungen.abmeldungRechtzeitig` | § 11 Abs 1 | „binnen sieben Tagen nach dem Ende der Pflichtversicherung“ |
| `Meldungen.leistungsempfaengerRechtzeitig` | § 15 | „binnen zwei Wochen“ |
| `Unfallbeitraege.uvBeitragTraeger` | § 25 Abs 2 | „das 60. Lebensjahr vollendet haben … aus Mitteln der Unfallversicherung“ |
| `Unfallbeitraege.jahresbeitrag` | § 26a Abs 2, 3 | 2027: 30,22 € (BGBl. II Nr. 386/2026 § 7 Z 2) |

## Werte und Änderungen Dezember 2026

2027: Höchstbeitragsgrundlage 7 410,00 € je Monat, Selbstversicherung 24,74 €, Jahresbeitrag 30,22 €, Mindestbetrag 37,80 € je Tag
(BGBl. II Nr. 386/2026). Seit 1. Juli 2026 berührt nur BGBl. I Nr. 62/2026 (Art 58, neuer § 298) das B-KUVG; BGBl. I Nr. 145 bis 148/2026
ändern es nicht. Keine Bestimmung dieses Pakets hat eine eigene Fassung 2027.

## Offene Rechtsfragen

* § 3 Z 3 nennt § 1 Abs 1 Z 33 (Beschäftigte), die keine Leistung bezeichnet: Fehlerseite.
* § 2 Abs 1 Z 2 verweist auf „§ 1 Z 1 bis 23“; Z 16 ist aufgehoben (BGBl. I Nr. 14/2026) und wird an anderen Stellen noch genannt.
* § 1 Abs 1 Z 36 stellt auf den Wohnsitz ab, Abs 4a verlangt eine Anschlussregel: Auslandsfall ohne Anschluss bleibt `offen`.
* § 30a Abs 1 und die Überschrift des Abschnitts VI zählen die Ziffern verschieden auf.
* § 26 Abs 2 (keine Sonderzahlungen) und Abs 5 (§ 21 für Z 25 bis 37): als Ausnahme gelesen.
* § 26a Abs 1 schreibt „0,5%.“ (Schreibfehler im Text, nicht als Fehlerseite angelegt).

## Wortvergleich mit ASVG und GSVG

Ähnlichkeit nach Wörtern: § 20b ↔ ASVG § 51d 0,85 (B-KUVG zusätzlich Eintreibung nach § 64 ASVG, Einbehalt für mehr Gruppen);
§ 24b ↔ ASVG § 70a 0,83 und GSVG § 36 0,92 (B-KUVG ohne „Übergangsgelder“); § 22b ↔ ASVG § 73a 0,72 (andere Zuständigkeit, die
Vormonatsregel des ASVG fehlt); § 8 ↔ ASVG § 21 0,49 (sechs statt drei Monate, eigene Abs 4 und 5); § 11 ↔ ASVG § 33 0,62;
§ 17 ↔ ASVG § 43 0,48 (eine Woche statt eigener Fristen). Die Unterschiede wurden nicht geglättet.

## Rechtsprechung

Abgefragt beim OGH und VwGH: §§ 1, 5, 6, 7, 7b, 11, 19, 24b ohne Treffer; § 8 ein Rechtssatz (RS0083752). §§ 9, 10, 12 bis 18, 23, 25 bis 30
nicht abgefragt (§§ 2, 3, 20 bis 22, 56 siehe Köpfe der Module).

## Rückforderung zu Ungebühr entrichteter Beiträge

§§ 1 bis 30b enthalten nur die Erstattung über der Höchstbeitragsgrundlage (§ 24b). Eine eigene Regel für die Rückforderung zu Ungebühr
entrichteter Beiträge (wie ASVG § 69) wurde in diesem Paket nicht gefunden und nicht modelliert; § 30a erklärt § 70 Abs 2 bis 4 ASVG, nicht § 69, für
anwendbar. Ob eine Bestimmung außerhalb des Ersten Teils sie trägt, ist zu prüfen.

## Paketplan für das ganze Gesetz

| Paket | Paragrafen | Inhalt |
|---|---|---|
| 2 | §§ 31 bis 61 | Allgemeine Leistungsbestimmungen und Beginn der Krankenversicherung |
| 3 | §§ 61a bis 86 | Leistungen der Krankenversicherung |
| 4 | §§ 87 bis 117b | Unfallversicherung |
| 5 | §§ 118 bis 159g | Beziehungen zu Dritten, Haftung, Verfahren, Verwaltung |
| 6 | §§ 160 bis 298 | Übergangs- und Schlussbestimmungen |

Bestehende Module (`Leistungen`, `Versehrtenrente`, `Dienstunfall`, `Hinterbliebenenrente`, `Angehoerige`) sind in den Paketen 2 bis 4 zu erweitern.

## Übersichtsseiten und Entscheidungsbäume

Keine neuen Entscheidungsbäume. Die Übersichtsseiten der Sozialversicherung wurden nicht systematisch auf Widersprüche zu diesem Paket durchgesehen.
Nicht ergänzt: `beitragsbedarf` und `uvBeitragTraeger` (keine Alltagsfrist und kein Betrag für Privatpersonen).

## Prüfungen

* `lake build … --wfail` für alle geänderten Module.
* `stellen.py --streng`, `hinweise.py`, `zitate.py`, `check_sources.sh`, `zitate_gate.py`, `test_ris.py`, `test_gesetze.py`, `test_rechtsprechung.py`,
  `hash_gate.py`, `kernlogik.py`, alle `test_uebersicht_*.py`: ohne Fehler (zwei Gesamtfassungen, ZPO und StPO, lagen für `check_sources.sh` nicht vor).
* `vorpruefung.py`: verbleibende Hinweise zu gleichen Satznamen in alten Modulen (`beitrag_monoton`, `ueber_hoechstgrundlage_gleich`,
  `zeilen_wie_modell`) und zu älteren Fragen derselben Datei.
* Link-Check: nicht mit `site/build.py` gelaufen (das Python-Paket `markdown` fehlt); stattdessen die Code-Namen gegen einen Index der neuen Module
  geprüft, es bleiben nur Parameternamen.
* Mutationsprüfung: `tools/mutiere.py` über die sieben Module, 1766 Mutanten (gültig 1714). Erster Lauf: etwa 610 überlebt, vor allem in
  den Ziffernlisten; nach Tabellensätzen je Ziffer und Zahlenbeispielen 18 überlebt, davon ein Teil danach durch weitere Beispiele
  abgedeckt (ohne dritten Lauf). Die übrigen sind wirkungsgleich (Tagesnummer in Monatsletzt-Rechnungen, Rundungskonstante bei Sätzen
  ohne Halbcent-Fall, vertauschte Faktoren in `selbstversicherungFolgejahr`).

## Nicht geprüft

* Kein Gate, kein Vollbau.
* Die Satzung der BVAEB 2027 (Hundertsatz nach § 26a Abs 1) wurde nicht gefunden; er ist Parameter.
* Materialien zu den Wortlautfragen wurden nicht gelesen.

## Endkontrolle

**Gelesen:** alle sieben Module, die Fragen, die Übersichtszeilen und die Fehlerseite zu § 3 Z 3.

**Am Normtext verglichen:** §§ 1 bis 30b B-KUVG Satz für Satz, besonders die Ziffernlisten; die Beträge 2027 an BGBl. II Nr. 386/2026 (§§ 7, 8);
§ 3 Z 3 und § 1 Abs 1 Z 33 an BGBl. I Nr. 100/2018.

**Bestätigt:** Ziffernlisten der §§ 1, 2, 5, 6, 13, 14, 20, 22, 25, 26, 26d, 27c, 30a; Beitragssätze und Aufteilung; 7 410,00 Euro, 24,74 Euro,
30,22 Euro und 37,80 Euro; der Verweis auf Z 33 stand schon in der Novelle 2018.

**Geändert (vorher falsches oder zu sicheres Ergebnis):**
* § 3 Z 1, 5 und 6: Wer nach § 1 Abs 1 Z 20, 24 oder 40 versichert ist, ist nun ohne weitere Eingabe von der Unfallversicherung ausgenommen. Bei einem
  Leistungsbezug neben einem Dienstverhältnis ist das Ergebnis `offen` statt „nicht unfallversichert“ (neue Wortlautfrage im Modulkopf).
* § 7b Abs 3: Die Antragsfrist endet sechs Monate nach dem Ereignistag, nicht einen Tag später.
* § 22b Abs 2 Satz 5: Bei einer ASVG-Pension neben einer Hinterbliebenenpension ist die Pensionsversicherungsanstalt zuständig, nicht die BVAEB.
* § 23 Abs 3: `schuldetAuslandsrenteSelbst` statt einer Funktion, die den Dienstgeber als Träger nannte; gerechnet nach § 22b Abs 4 und 5.
* § 26 Abs 1 Z 3: Gemeindevertreter und Ortsvorsteher (Z 10 lit b) haben keine Grundlage nach § 26, sondern den Jahresbeitrag.
* Text: Z 2 des § 1 Abs 1 meint Dienstnehmer von Fonds, Stiftungen und Anstalten, nicht Vertragsbedienstete.

**Mutation der geänderten Funktionen:** 87 Mutanten, davon 85 gültig; 84 getötet. Für den einen überlebenden kam ein Beispiel dazu (ein Cent Restbetrag); nachgemessen: getötet.

**Nicht nachgelesen:** Rechtssätze, Materialien, die verwiesenen Bestimmungen des ASVG, die Satzung der BVAEB.

Keine Rechtsauskunft.

## Gate

Volles Gate am 1. Jänner 2027 auf `a80f3011e`: alle Spalten 0, auch die Negativkontrollen (gelaufen und grün).
