# Review: Bezüge der Bürgermeister in NÖ und OÖ (1. 1. 2027)

**Umfang:** `AustrianLawLean/NOeLGBezG/Bezug.lean`, `NOeLGBezG/Pension.lean`, `OoeBMBezG/Bezug.lean`, `OoeBMBezG/Pension.lean`,
`Fragen/BezuegeBuergermeisterLaender.lean`.

**Quellen:** Gesamttexte NÖ 20000052 und OÖ 10000344 (Stand 1. 1. 2027), die Datei mit den Rechtssätzen zu NÖ, der Zwischenspeicher
(`.ris-cache`, HTML und Dokumenttexte) für Wortlaut und Daten. Kein Netz, kein RIS-Aufruf, keine Notizen der Verfasser, kein Lean-Bau.

**Vorgehen in zwei Schritten:** Zuerst eigene Antworten nur aus den Texten (Stufen NÖ 36/42/91 %; Verhinderung 80 %; Fortzahlung
höchstens 3/5/6/6 Monate; Beitrag 11,75 / 11,82 / 10,40 / 10,35 %; OÖ 15/25/35/45 %; Funktionsdauer 9/10/10/10 Jahre; Lebensmonat
722/724/732/780/780; Kürzung 9,8 / 10 %, gezählt bis zum Monatsersten nach dem 65. Geburtstag; fremde Größen: Ausgangsbetrag,
Gehalt VII/7, Amtsleitergehalt, ASVG-Beitragsgrundlagen). Erst dann Vergleich mit dem Modell.

Klassen: 1 = falsches Ergebnis oder Rechtsfehler; 2 = fehlende Ausnahme oder Bedingung, die ein Ergebnis ändert; 3 = Formulierung
oder Überdehnung; 4 = Prosa.

## Befunde

| Nr | Klasse | Datei und Deklaration | Befund | Quelle | Vorschlag |
|----|--------|-----------------------|--------|--------|-----------|
| 1 | 1 | `OoeBMBezG/Bezug.lean`, `OoeBMBezG/Pension.lean` (Köpfe, alle Funktionen); `Fragen` `frage_ooe_*` | Der Anwendungsbereich fehlt ganz. Das Gesetz gilt nur für Bürgermeister nach § 13 Oö. Gemeinde-Bezügegesetz 1998, für jene mit Erklärung nach dessen § 14 und für Bezieher am 1. 7. 1998. Die Fragen sagen jedem „Sie sind Bürgermeister …“ ein unbedingtes „Ja“. | OÖ § 1 (Z. 6–11) | § 1 in Kopf, Fragen und am besten als Eingabe führen. |
| 2 | 1 | `OoeBMBezG/Pension.lean`, Annahme „Monate vor dem Pensionsalter“, `kuerzungHundertstel`, `gekuerztCent`, `kuerzung_deckel`, Befunde; `frage_ooe_kuerzung` | § 15 Abs 5 zählt die Monate von der Inanspruchnahme bis zum Monatsersten nach Vollendung des **65.** Lebensjahres, nicht bis zum Pensionsalter der Tabelle. Beispiel: Pensionsalter 732, Antritt mit 732: nach Modell 0 Monate und 0 %, nach Text rund 48 Monate und 10 %. Der Kopf zitiert den Satz richtig und liest ihn dann falsch. | OÖ § 15 Abs 5 (Z. 117) | Parameter als „Monate bis zum Monatsersten nach dem 65. Geburtstag“ benennen; Befund, Annahme und Frage anpassen. |
| 3 | 1 | `NOeLGBezG/Bezug.lean`, `## Befunde` erster Punkt und Docstring von `bezugProzent_monoton` | „Der Bürgermeisterbezug steigt mit der Einwohnerzahl nicht“ / „wächst mit der Einwohnerzahl nicht“ ist das Gegenteil von Gesetz und Satz (36 bis 91 %). | NÖ § 15 Abs 1 (Z. 146–156) | „sinkt mit der Einwohnerzahl nicht“. |
| 4 | 1 | `NOeLGBezG/Bezug.lean`, `fortzahlungMonate_grenzen` (Docstring) | „dauert nie kürzer als drei … Monate“ ist falsch: 3 bis 6 sind die Höchstdauer. Der Anspruch endet früher oder entsteht nicht (neue Funktion, Erwerb, Pension, Anspruch auf Fortsetzung der Erwerbstätigkeit). | NÖ § 6 Abs 1, 2, 4; § 17 Abs 3 (Z. 44–56, 230) | Funktion und Satz als „Höchstdauer“ bezeichnen. |
| 5 | 2 | `NOeLGBezG/Pension.lean`, `pensionsBeitrag`, `anrechnungsbetrag`, Annahme „Beitragsgrundlage“ | Auf die Beitragsgrundlage sind §§ 45 und 54 ASVG anzuwenden (Höchstbeitragsgrundlage). Das fehlt, auch unter „Nicht modelliert“; der volle Bezug als Eingabe überhöht Beitrag und Anrechnungsbetrag. | NÖ § 10 Abs 1 Satz 2 (Z. 77), § 11 Abs 3 | Eingabe als Grundlage nach §§ 45, 54 ASVG benennen und ausweisen. |
| 6 | 2 | `NOeLGBezG/Bezug.lean`, `fortzahlung` | 75 % der monatlichen Bezüge „unter anteilmäßiger Berücksichtigung der Sonderzahlungen“; der Zusatz fehlt in Rechnung, Docstring und Annahmen. | NÖ § 6 Abs 1 (Z. 44) | Eingabe als Bezug samt anteiliger Sonderzahlung definieren. |
| 7 | 2 | `NOeLGBezG/Bezug.lean`, `fortzahlungMonate` | § 17 Abs 3 neu gilt nur für Beendigungen, die ab 1. 1. 2024 wirksam werden. Weder Stichtag noch Hinweis (`bezugCentStichtag` hat einen, diese Funktion nicht). | NÖ § 26 Abs 6 Satz 2 (Z. 295) | `Option` mit Stichtag oder Annahme im Kopf. |
| 8 | 2 | `Fragen`, `frage_noe_fortzahlung` | „Die Fortzahlung dauert drei Monate und je volles Jahr …“ lässt „höchstens“, „zusammenhängend“, den fehlenden Anspruch auf Erwerbstätigkeit und das Ende nach § 6 Abs 2 weg. | NÖ § 6 Abs 1, 2; § 17 Abs 3 | „höchstens … Monate, solange …“. |
| 9 | 2 | `Fragen`, `frage_noe_beitrag_1980` | Unbedingtes „Ja“; in einem pensionsversicherungsfreien Dienstverhältnis gilt § 10 nicht. | NÖ § 10 Abs 2, § 22 Abs 1 (Z. 110, 254) | Ausnahme in Frage oder Antwort nennen. |
| 10 | 2 | `OoeBMBezG/Bezug.lean`, `laufendeProzent`, `laufendeCent`, `## Nicht modelliert` | Bei Ausscheiden vor dem 1. 1. 1973 gelten feste Beträge (73 Euro, je weiteres Jahr 15 Euro, angepasst, höchstens 80 %), nicht 50 % + 2 %. Nirgends erwähnt. | OÖ § 34 Abs 2 (Z. 229) | Unter „Nicht modelliert“ und als Annahme (Ausscheiden ab 1973). |
| 11 | 2 | `OoeBMBezG/Bezug.lean`, `amtsbezugCentStichtag` | Nur das Jahr wird geprüft: Für Jänner bis Juni 1998 kommt ein Ergebnis, obwohl die Fassung seit 1. 7. 1998 gilt. | Dokument § 2 (`LOO12008719`, 01.07.1998) | Monat als Eingabe oder Grenze `< 1999`. |
| 12 | 3 | `NOeLGBezG/Bezug.lean`, Docstring `fortzahlung` und `fortzahlungMonate` | „für Gemeindeorgane“ anwendbar: § 17 Abs 3 gilt nur für Bürgermeister (§ 14 Abs 1, § 15 Abs 1). „Voraussetzungen, alle als Wertung“ übergeht § 6 Abs 2 und 4. | NÖ § 17 Abs 3, § 6 | Auf Bürgermeister einschränken, „alle“ streichen. |
| 13 | 3 | `NOeLGBezG/Bezug.lean`, `## Nicht modelliert` | Die Grenzen des § 15 Abs 3 sind Prozent des **Ausgangsbetrages** (Z 6 auch mit Untergrenze), nicht des Bürgermeisterbezuges. § 6 Abs 4 regelt Verzicht und Pensionsantrag, keine „Antragsfrist im Einzelfall“. | NÖ § 15 Abs 3 (Z. 158–220), § 6 Abs 4 | Beides berichtigen. |
| 14 | 3 | `NOeLGBezG/Bezug.lean`, `## Nicht modelliert` | „§ 15 Abs 1 für Verordnungen vor der Fassung 2024 (§ 26 Abs 7)“: § 26 Abs 7 betrifft nur Verordnungen über Entschädigungen, nicht den gesetzlichen Bezug nach Abs 1. | NÖ § 26 Abs 7 (Z. 296) | „§ 15 in alter Fassung für Entschädigungen“. |
| 15 | 3 | `NOeLGBezG/Bezug.lean`, Annahme „Ausgangsbetrag“ | „die jährliche Anpassung … [ist] nicht im Gesamttext“: Er enthält Sonderregeln (2,6 %-Grenze, Entfälle bis 2026, 2025 Faktor 1,035 mit Deckel 437,80 Euro für § 14 Abs 1). | NÖ § 26 Abs 3, 10–13 (Z. 292, 299–302) | Nennen und als nicht modelliert führen. |
| 16 | 3 | `NOeLGBezG/Bezug.lean` und `Pension.lean` (Köpfe, `## Geltungsbeginn`, `beitragSatzStichtag`) | „seit 1. Jänner 2015“ ist laut Dokument nur der Erfassungsstichtag des RIS, kein Geltungsbeginn (Abschnitte 2 und 4 gelten seit 1998). | Dokumente `LNO40000712`, `…713`, `…717`; § 26 Abs 1 | „Erfassungsstichtag des RIS“ schreiben. |
| 17 | 3 | `NOeLGBezG/Pension.lean`, `## Geltungsbeginn` | Die Tabelle des § 10 Abs 1a wird der 8. Novelle zugeschrieben; § 26 Abs 4 nennt nur § 11. | NÖ § 26 Abs 4 (Z. 293) | Zuschreibung streichen. |
| 18 | 3 | `NOeLGBezG/Pension.lean`, `beitragSatzStichtag` (Docstring) | „Jahr des Anfalls (Beginn der Beitragspflicht)“: Der Beitrag ist je Kalendermonat geschuldet; wer vor 2015 begonnen hat, bekäme auch für 2027 `none`. | NÖ § 10 Abs 1 | „Jahr des Beitragsmonats“. |
| 19 | 3 | `NOeLGBezG/Pension.lean` Kopf; `NOeLGBezG/Bezug.lean` Rechtsprechung; `OoeBMBezG/Pension.lean` Annahmen | Nicht wortgetreu in „…“: „§ 14 Abs 2 Z 1“ (Text „Abs. 2“), „Ruhebezug nach Abs. 4“ (Text „Ruhebezugs“), „Antrag bei Beendigung“ (eigene Wörter). | NÖ § 22 Abs 1, § 6 Abs 1; OÖ § 15 Abs 5 | Wörtlich zitieren oder ‚…‘. |
| 20 | 3 | `OoeBMBezG/Pension.lean`, `## Nicht modelliert` | § 15 Abs 3 sei „hier nur als Satz des Abs 5“ abgebildet: Er ist gar nicht abgebildet und hat einen eigenen Deckel (72/320). | OÖ § 15 Abs 3 (Z. 80) | „nicht modelliert“. |
| 21 | 3 | `OoeBMBezG/Bezug.lean`, `## Nicht modelliert` | § 12 Abs 4 und 5 sind Verlassenschaft und Unverzichtbarkeit (kein „Vergleich“); § 13 Abs 1 hat keinen Satz 2; § 2 Abs 1 ist entfallen. | OÖ §§ 2, 12, 13 | Berichtigen. |
| 22 | 3 | `OoeBMBezG/Bezug.lean`, `anspruch_ab_114_monaten`, Befunde | „Anspruch … schon ab 114 Monaten“: Der Satz beweist nur die Funktionsdauer; Anspruch braucht Antrag, Anfall (§ 15) und § 1. | OÖ § 13 Abs 1, § 15 Abs 1 | Umbenennen (`funktionsdauer_ab_114_monaten`). |
| 23 | 4 | `NOeLGBezG/Pension.lean`, Titel, Annahmen, `## Nicht modelliert` | § 10 Abs 2 hat keinen „Satz 2“ und erfasst auch § 12. Der Titel verspricht „Geltung für Gemeindeorgane (§ 22 Abs 1)“, modelliert ist sie nicht (nur Bürgermeister und § 14 Abs 2 Z 1). | NÖ § 10 Abs 2, § 22 Abs 1 | Prosa berichtigen. |
| 24 | 4 | `OoeBMBezG/Bezug.lean`, Befunde und Annahmen; `NOeLGBezG/Pension.lean`, `beitragGilt` | Befunde schwer verständlich („Prüfung nach Jahren allein …“, „nicht monoton geprüft“); eigene Wörter in „…“ („kein anderer Beruf“, „gilt nicht“). | Hausstil | Umformulieren, ‚…‘. |

Zählung: Klasse 1: 4; Klasse 2: 7; Klasse 3: 11; Klasse 4: 2.

## Geprüft und richtig

* NÖ § 15 Abs 1: alle acht Stufen und Grenzen; § 14 Abs 1 (65 bis 140 %); § 5 (ein Sechstel); § 19 Abs 4 Satz 1 (80 %).
* NÖ § 10 Abs 1a: alle 30 Tabellenwerte und „ab 1985“; 11,75 % für Jahrgänge bis 1954 (als Lesart ausgewiesen); § 11 Abs 3 (22,8 %).
* OÖ § 2 Abs 2: alle dreizehn Stufen; § 4 Abs 1 (über 6.000, 125 %); § 13 Abs 3 (Rundung); § 14 Abs 2 (50 %, +2 %, 80 %);
  § 12 Abs 3 (4- und 6-faches, Rundung über den Verweis).
* OÖ § 15 Abs 4: alle 34 Tabellenzeilen, auch 2013 (780); § 15 Abs 5 Satz und Deckel (nur die Zählung ist falsch, Nr. 2); § 17 Abs 3;
  § 6 Abs 1; § 29 Abs 1.
* Übrige Zitate in „…“ stehen wörtlich im Text; der Rechtssatz in »…« stimmt mit der Rechtssatzdatei überein.
* Daten der Dokumente in den Köpfen stimmen mit dem Zwischenspeicher (zur Bedeutung von 2015 siehe Nr. 16).
* Offene Wertungen bleiben offen; Rundung wird nicht erfunden.
* Nicht prüfbar mit den vorgegebenen Quellen: die Angaben zu LVwG-AV-1030/001-2020, VwGH 2010/12/0176 und die ergebnislosen
  Rechtsprechungssuchen.

## Erledigung

Die Befunde sind am Code oder am Text geprüft (Wortlaut des Gesamttextes). Die Zahl in Klammern ist die Nummer im Bericht oben.

| Nr | Erledigung |
| --- | --- |
| 1 | Behoben: `OoeBMBezG/Bezug.lean` hat einen Abschnitt „Geltungsbereich“ mit § 1; die Fragen nennen die Voraussetzung „nach § 1“. |
| 2 | Behoben: Kürzung des § 15 Abs 5 zählt nach dem Wortlaut bis zum 65. Geburtstag; die Frage der Tabellenstufe ist als offen benannt (`OoeBMBezG/Pension.lean`, Kopf und Annahmen). |
| 3 | Behoben: Befund in `NOeLGBezG/Bezug.lean` wieder richtig formuliert (sinkt nie). |
| 4 | Behoben: `fortzahlungMonate` ist eine Höchstdauer; Docstring und Befund präzisiert. |
| 5 | Offen im Modul benannt: § 10 Abs 1 Satz 2 (§§ 45, 54 ASVG) wird nicht gerechnet; Eingabe ist zu begrenzen (`NOeLGBezG/Pension.lean`, Nicht modelliert). |
| 6 | Offen benannt: anteilige Sonderzahlungen bei der Fortzahlung (`NOeLGBezG/Bezug.lean`, `fortzahlung`). |
| 7 | Offen benannt: neue Dauer nur für Beendigungen ab 2024 (§ 26 Abs 6); der Stichtag ist nicht geprüft. |
| 8 | Ergänzt: Voraussetzungen des § 6 in der Frage-Antwort (`Fragen/BezuegeBuergermeisterLaender.lean`). |
| 9 | Ergänzt: pensionsversicherungsfreies Dienstverhältnis (§ 10 Abs 2) in der Antwort. |
| 10 | Offen benannt: § 34 Oö. (feste Euro-Beträge vor 1973) nicht gerechnet (`OoeBMBezG/Bezug.lean`). |
| 11 | Behoben: `amtsbezugCentStichtag` nimmt Jahr und Monat (Stichtag 1. Juli 1998). |
| 12 | Behoben: Formulierung „Gemeindeorgane“ durch Bürgermeister ersetzt (§ 17 Abs 3). |
| 13 | Behoben: Nicht-modelliert-Liste korrigiert (§ 15 Abs 3, § 6 Abs 4). |
| 14 | Behoben: § 26 Abs 7 nur für Entschädigungen, nicht § 15 Abs 1. |
| 15 | Behoben: Sonderregeln § 26 Abs 3 und 10 bis 13 sind benannt, nicht gerechnet. |
| 16 | Behoben: „seit 1. Jänner 2015“ als Erfassungsstichtag des RIS-Index gekennzeichnet. |
| 17 | Behoben: Zuschreibung an die 8. Novelle entfernt. |
| 18 | Behoben: Stichtag ist das Jahr des Beitragsmonats. |
| 19 | Behoben: Zitate an den Wortlaut angeglichen („Abs. 2 Z 1“, „Ruhebezugs“); Einzelbegriffe in ‚…‘. |
| 20 | Behoben: § 15 Abs 3 Oö. ausdrücklich als nicht gerechnet benannt. |
| 21 | Behoben: Nicht-modelliert-Liste Oö. § 2, § 12 Abs 4 und 5 korrigiert. |
| 22 | Behoben: Satz umbenannt in `funktionsdauer_ab_114_monaten`; Befund sagt, dass der Antrag zusätzlich nötig ist. |
| 23 | Behoben: „§ 10 Abs 2 Satz 2“ durch § 10 Abs 2 ersetzt; Titel ohne Zusage der Modellierung von § 22. |
| 24 | Offen: Befundprosa von `beitragGilt` nicht überarbeitet; die Aussage ist die Negation der Wertung. |

## Nacharbeit

Ein zweiter Durchgang (21 Befunde, davon 1 Klasse 1 und 12 Klasse 2) und die Prüfung der Nacharbeit (12 Befunde, davon 3 Klasse 1
und 4 Klasse 2) haben die Module erneut geändert. Wo die Tabelle oben etwas als offen führt, gilt jetzt:

| Gegenstand | Stand |
| --- | --- |
| § 26 Abs 4 und 6 NÖ | Stichtage als Eingaben: Bezug, Verkürzung und Fortzahlungsdauer ab 2024, Anrechnungsbetrag ab 2011. |
| § 6 Abs 1, 1a, 2, 4 NÖ | `fortzahlung` liest Grundlage samt Sonderzahlungsanteil, Abzug, neue Geldansprüche und Verzicht. |
| § 19 Abs 4b NÖ | `karenzBezugCent`; `nachVerhinderung` gilt nicht in der Karenzzeit. |
| § 10 Abs 2 NÖ, NÖ Gemeinde-Bezügegesetz §§ 22 bis 24 | `pensionsBeitrag` und `anrechnungsbetrag` lesen beides (`nachAltfall`); nach einer Option `offen`. |
| Art 2 Abs 3, § 34 Abs 2 Oö. | Laufende Entschädigung und Versorgungsbezüge vor 1989 `none`. |
| § 15 Abs 5 Oö. | Zählung bis zum Monatsersten nach dem 65. Geburtstag; auf den Ruhebezug nach Abs 4 beschränkt. Nummer 2 oben (Tabellenstufe offen) ist damit überholt. |
| § 4 Abs 1 und 3 Oö. | Lesart zu den Zulagen ausgewiesen (`lesart_zulagen`); Auswahl nach Abs 3 trifft der Aufrufer. |
| § 13 Abs 2 Oö., § 1 Oö. | In Frage und Befundtext genannt. |
| Stufengrenzen | Beide Seiten jeder Grenze von § 15 Abs 1 NÖ und § 2 Abs 2 Oö. als Beispiele; Monotonie des Oö. Amtsbezugs nicht bewiesen; 80 v.H. genau ab 25 Jahren (`laufende_80_ab_25`). |
