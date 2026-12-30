# Review: Salzburger Kollegialorgane-Sitzungsentschädigungsgesetz und Grenzwerte nach § 23a Salzburger Bezügegesetz 1992

Quellen: `LSB40029179`, `LSB12012486`, `LSB40029180`, `LSB40021377`, `LSB40002286`, `LSB40018689`, `LSB40027654`, `LSB40028680`, `LSB40030108`, `LSB40032263`. Dateien: `AustrianLawLean/SbgKoSEG/Sitzungsgeld.lean` (S), `AustrianLawLean/SbgBezGrenz/Beitragsgrenzen.lean` (G), `AustrianLawLean/Fragen/SbgBezuegeKollegialorgane.lean` (F).

## Funde

1. **Klasse 1**, S `Organ`, `sitzungsgeldCent` (Zweig `.richterVorsitz`). § 2 Abs 3 Satz 3: „Die Richter als Vorsitzende (Stellvertreter) der Grundverkehrskommissionen und der Grundverkehrslandeskommission erhalten anstelle des Sitzungsgeldes eine im Grundverkehrsgesetz geregelte Entschädigung.“ `Organ` kennt nur die Landeskommission. Ein Richter als Vorsitzender einer Grundverkehrskommission fällt unter `andereLandesbehoerde` oder `sonstiges` und bekommt 200 v.H. statt `none`. Der Kopf behauptet, auch diese Kommissionen gäben `none`. Fix: Konstruktor `grundverkehrskommission` (Prozentsatz nach lit b bzw. c als benannte Lesart oder Eingabe; bei `.richterVorsitz` `none`), Satz dazu; Befund „außer bei GVL und Vergabekontrollsenat“, Docstring von `Stellung.richterVorsitz` und Kopf um die Kommissionen und die Stellvertreter ergänzen.
2. **Klasse 2**, F `frage_ruhestand_salzburg`. Die Frage schließt nur „Bezüge nach dem Bezügegesetz“ aus und antwortet „Nein“. § 1 Abs 4 Z 1 schließt auch Bezüge nach „anderen bezügerechtlichen Regelungen des Landes oder Bundes“ aus. Fix: „beziehen keine Bezüge nach dem Salzburger Bezügegesetz oder anderen bezügerechtlichen Regelungen des Landes oder Bundes“. Ebenso S Kopf, Befund 2 („nicht ausgeschlossen“: nur nach Z 2).
3. **Klasse 2**, F `frage_beirat_salzburg`, S `sitzungsgeldCent`. § 5: Das Gesetz gilt nicht für Sitzungen des Wohnbauförderungsbeirates. Er ist ein Beirat, die Frage („sonstiges Kollegialorgan des Landes“, nur § 1 Abs 4 ausgeschlossen) antwortet auch für ihn „Ja, 195 Euro“. „Nicht modelliert“ nennt § 5, die Frage und der Docstring nicht. Fix: „nicht der Wohnbauförderungsbeirat (§ 5)“ in Frage und Docstring von `sitzungsgeldCent`.
4. **Klasse 3**, S `ausgeschlossen`. Der positive Fall der geltenden Z 2 fehlt (Dienststand und dienstliche Funktion → `some true`), auch je ein Fall mit nur einem der beiden Merkmale. Wer die ganze Z 2 ab 2025 durch `false` ersetzt, bricht keinen Satz. Fix: drei Beispiele für `⟨false,true,true,true⟩`, `⟨false,true,true,false⟩`, `⟨false,true,false,true⟩`. Dazu fehlen die Stichtage 30. 6./1. 7. 1998.
5. **Klasse 3**, S Sätze. Ohne Beispiel: lit b 100 v.H., Grundverkehrslandeskommission 130 v.H., Vergabekontrollsenat am 27./28. 8. 2018, `.richterVorsitz` beim Vergabekontrollsenat (`none`), Rundung des Vorsitz-Drittels bei nicht aufgehendem Betrag (etwa 1.000 Cent × 65 v.H. × 4/3: bis 17. 2. 2025 870, danach 867).
6. **Klasse 3**, G Tabellen. `tab2024` hat keinen Satz; bei `tab2025` und `tab2027` sind `g2` und `g3` ungeschützt; bei 2026 fehlt die Grenze 13.860,00/13.860,01; die Sätze 14,8 % (erstmals vor 1999) und 15 % an der Grenze kommen nicht bzw. nur mit einem Mittelwert vor. Ein Zahlendreher in diesen Jahresbeträgen bliebe unbemerkt. (Die Werte selbst stimmen mit den vier Verordnungen überein.) Fix: je Jahr `g1−1, g1, g1+1, g2, g2+1, g3, g3+1`, dazu ein Fall 14,8 %.
7. **Klasse 4**, S Kopf, Befund 1: „Abs 4 ist 2002, 2018 und 2025 sonst wortgleich“ ist falsch: 2025 wurde Abs 4 neu gefasst (das ist die Änderung). Gemeint: § 2 Abs 4 ist 2002 und 2018 wortgleich, 2025 neu; Abs 1, 3 und 5 bleiben gleich.
8. **Klasse 4**, G Kopf, „Die Tabellen dieses Moduls …“: Der erste Listenpunkt ist verstümmelt („2024 und 2025 (je ab 1. 1.), 2026: `LSB40030108` …“). Für 2024, 2025 und 2027 fehlen Dokument- und Gesetzesnummern: `LSB40027654` (20001451, LGBl. Nr. 88/2023), `LSB40028680` (20001502, LGBl. Nr. 89/2024), `LSB40032263` (20001628, LGBl. Nr. 145/2026). „Nur die geltende Fassung je Bestimmung“ erklärt das Fehlen im Stand nicht, denn jede Verordnung ist eine eigene Norm; insbesondere die ab 1. 1. 2027 geltende sollte in `stand/` stehen.
9. **Klasse 4**, F `frage_beirat_salzburg`, `frage_richter_salzburg`. „Als Vorsitzender bekämen Sie ein Drittel mehr“ und „Wären Sie nicht als Richter bestellt, bekämen Sie nur den Satz Ihres Organs“ stehen in keinem Satz. Fix: als zweites Konjunkt aufnehmen (26.000 bzw. 19.500). S `Stellung.richterMitglied`: „und als solches bestellt“ ergänzen (§ 2 Abs 3 Satz 2).
10. **Klasse 4**, S und G: Die Zeile `-- Modultabelle: …` fehlt in beiden Modulen; sie erscheinen nicht in `site/module.md`. Danach `python3 tools/module_erzeugen.py`.
11. **Klasse 4**, S „Rechtsprechung“: „für den Titel und § 2 abgefragt … keine Treffer“. Das Prüfblatt belegt nur die Titelsuche (Vwgh, Lvwg, Vfgh aus der Themenliste übernommen), keine Normabfrage zu § 2. Fix: entweder abfragen oder den Satz auf das Abgefragte kürzen; „in den Rechtssätzen“ ergänzen (auch G).

## Außerhalb der Module (Arbeitsunterlagen)

* `PR.md`: „vier Beispielfragen“, es sind fünf.
* `ABGLEICH.md` ist veraltet (`richterVorsitz = none`, `kosb_richter_vorsitz_offen`, `landesagrarsenatOderGVK`).
* `PRUEFBLATT.md`: „65,065 Cent“ statt 650,65; die Verordnung 2026 hebt die für **2025** auf, nicht 2024. § 5 ist nicht wirkungslos (Fund 3).

## Ohne Fund

Prozentsätze, Richtung der Rundung (beide Fassungen), Stichtage 18. 2. 2025 und 28. 8. 2018, § 1 Abs 4 beide Fassungen (Logik), alle zwölf Jahresbeträge 2024 bis 2027, Sätze und Stichtag 1. 1. 1999, Lücke an der ersten Grenze, Zahlen des Sprungs. Prüfblatt: § 4, § 6 Abs 1 und § 2 Abs 5 nachgelesen, ohne Wirkung auf den Betrag. Rechtsprechungsabfrage wiederholt („Salzburger Bezügegesetz 1992 §23a“, Vwgh, Rechtssätze): 0 Treffer.

## Eigene Antworten (Schritt 1)

- Sitzungsgeld bei 300 Euro: 390/520 (lit a, Mitglied/Vorsitz), 300/400 (lit b), 195/260 (lit c), Richter 600; Richter als Vorsitzender einer Grundverkehrs(landes)kommission: kein Sitzungsgeld.
- Rundung: bis 17. 2. 2025 auf 10 Cent, ab 18. 2. 2025 auf Cent.
- Ausschluss ab 18. 2. 2025: Z 1 (alle bezügerechtlichen Regelungen) oder Landesbedienstete im Dienststand in dienstlicher Funktion; § 5 nimmt den Wohnbauförderungsbeirat ganz aus.
- Beitrag 2026: 6.365,25 in keiner Stufe; Sonderzahlung mit halbierten Grenzen.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Behoben: `grundverkehrskommission` (lit b als Lesart; Richter als Vorsitzende: `none`), Satz `kosb_richter_vorsitz_grundverkehrskommission`, Kopf und Docstrings. |
| 2 | Behoben: Frage und Befund. |
| 3 | Behoben: § 5 in Frage und Docstring von `sitzungsgeldCent`; im Modell nicht gerechnet. |
| 4 | Behoben: Beispiele ergänzt. |
| 5 | Behoben: Beispiele ergänzt. |
| 6 | Behoben: alle Grenzen 2024 bis 2027 und der Satz 14,8 % als Beispiele. |
| 7 | Behoben. |
| 8 | Behoben: Dokument- und Gesetzesnummern im Kopf; Stand-Einträge für 2024, 2025 und 2027 (ohne Hash, weil außer Kraft bzw. noch nicht in Kraft). |
| 9 | Behoben: zweites Konjunkt in beiden Fragen, Docstring von `richterMitglied`. |
| 10 | Behoben: Zeilen `-- Modultabelle:` ergänzt. |
| 11 | Behoben: Satz auf das Abgefragte gekürzt, ‚in den Rechtssätzen‘. |
| Arbeitsunterlagen | Behoben (Zahl der Fragen, Abgleich, Prüfblatt). |
