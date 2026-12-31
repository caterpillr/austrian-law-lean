# Review: Oö. Bautechnikgesetz 2013, §§ 2, 31, 42–47, 49, 85 (31. Dezember 2026)

Keine Rechtsauskunft.

## Umfang

Geprüft: `AustrianLawLean/OoeBauTG/{Begriffe,Barrierefreiheit,Stellplaetze,Hochwasser,Einfriedung,Strafen}.lean`,
`AustrianLawLean/Fragen/BautechnikOoe.lean` und das Prüfblatt. Quellen: Gesamtfassung zum 30. Dezember 2026, die
zwischengespeicherten Fassungen `LOO40022287`, `LOO40022292`, `LOO40015662`, `LOO40026816`, `LOO40026991` und die gespeicherten
Seiten zu § 31 (ab 2027) und zu den alten §§ 31, 46, 47, 49, 85. Keine neuen RIS-Abfragen. Die Übergangsbestimmungen der
Novellen (LGBl) und die Rechtsprechung wurden nicht geprüft. Vorgehen zweistufig: zuerst eigene Antworten aus Gesetzestext und
Fragen bzw. Signaturen (unten), dann Vergleich mit den Modulen.

## Befunde

Klasse 1 falsches Ergebnis (oder Bau bricht), 2 fehlende Voraussetzung oder irreführend, 3 Präzision oder Test, 4 Prosa.

| Nr | Klasse | Ort | Befund | Vorschlag |
| --- | --- | --- | --- | --- |
| 1 | 1 | `Strafen.lean`, `dauerdelikt_alle_seit_august` | Der Satz bindet `stichtag`, die Aussage nennt `t`. `lake build` bricht ab (‚Unknown identifier `t`‘), damit auch die Fragen. `lake env lean` ohne Projektoptionen zeigt stattdessen einen anderen Fehler. | `dauerdelikt stichtag x`, danach neu bauen. |
| 2 | 1 | `Stellplaetze.lean`, `ersatzstellplatzKfz`, `ersatzstellplatzRad` | §§ 43 Abs 2 und 44 Abs 2 verlangen eine „angemessene, 300 m (100 m) nicht überschreitende Wegentfernung“. Das Modell prüft nur die Meter und gibt bei 300 m ein sicheres `ja`, auch wenn der Weg unangemessen ist. Der Kopf zitiert das Wort selbst. | Eingabe `angemessen : Wertung` und mit `und` verknüpfen; Beispiel 200 m und `.nein`. |
| 3 | 1 | `Strafen.lean`, `rahmen`, `verfallMoeglich` (Fassung 23. April bis 31. Juli 2026) | § 85 Abs 3 und 6 nennen „Abs. 1 Z 6 bis 13“. Z 12a steht zwischen 12 und 13 und gehört zu diesem Bereich. Das Modell rechnet Z 12a als ‚sonstige‘ (36.000 Euro, keine Ersatzfreiheitsstrafe, kein Verfall). In der Augustfassung wird dieselbe Ziffer beim Bereich ‚5 bis 14‘ richtig mitgezählt. | Z 12a wie Z 6 bis 13 behandeln (50.000 Euro, sechs Wochen, Verfall), Beispiele anpassen; wer das für eine offene Lesart hält, gibt `none`, nicht 36.000. |
| 4 | 1 | `Strafen.lean`, `dauerdelikt` (alte und Aprilfassung) | Abs 4 sagte nur, Z 6 bis 12 ‚sind Dauerdelikte‘. Für die übrigen Ziffern gibt das Modell `some false`: ein Umkehrschluss. Ob etwa Z 13 (Anordnungen nicht befolgen) nach allgemeinem Verwaltungsstrafrecht Dauerdelikt ist, sagt § 85 nicht. | `none` für Ziffern außerhalb 6 bis 12 (auch Z 12a). |
| 5 | 2 | `Strafen.lean`, `dauerdelikt` (seit 1. August 2026), Satz und Befund | Abs 4: „soweit der dadurch geschaffene rechtswidrige Zustand anhält“. Die Bedingung ist keine Eingabe; das Ergebnis ist immer `some true`. | Eingabe `zustandHaeltAn : Wertung`. |
| 6 | 2 | `Stellplaetze.lean`, `Zufahrt`, `stauraumGenuegt` | § 43 Abs 5 gilt nur vor Garagentoren, Schranken, anderen nur zeitweilig freigebenden Einrichtungen und mechanischen Förderanlagen. Ohne solche Einrichtung gibt das Modell bei 0 cm `.nein`. Nur der Docstring nennt Tore und Schranken. | Eingabe `torSchrankeOderFoerderanlage : Bool`; ohne sie verlangt der Absatz nichts. |
| 7 | 2 | `Begriffe.lean`, `istDachraum` | § 2 Z 8 verlangt auch einen „von Dachschrägen und den Giebelwänden umschlossenen Raum“ „über dem obersten oberirdischen Geschoß“. Beides fehlt als Eingabe oder Annahme; das Modell sagt trotzdem `some true`. | Zwei Eingaben oder eine ausgewiesene Annahme. |
| 8 | 2 | `Begriffe.lean`, Kopf; Prüfblatt Zeile § 88 | § 88 Abs 5: In Flächenwidmungs- und Bebauungsplänen, die am 1. Juli 2013 wirksam waren, gelten für geänderte Begriffe die früheren Definitionen. Weder Modul noch Prüfblatt nennen das. | Unter Geltungsbereich und ‚Nicht modelliert‘ aufnehmen (betrifft vor allem Dachraum, Nebengebäude). |
| 9 | 2 | `Fragen`, `frage_ooe_gasthaus_barrierefrei`, `frage_ooe_barrierefreie_stellplaetze` | Beide fragen nach einem Neubau und sagen, die Baubehörde könne im Einzelfall Erleichterungen zulassen. § 53 Abs 2 und 3 erlauben das nur für vorübergehende Bauten (auf Widerruf oder höchstens fünf Jahre) und für Änderungen am Altbestand. | Vorbehalt streichen oder auf Provisorien einschränken. |
| 10 | 2 | `Fragen`, `frage_ooe_wohnzimmer_hochwasser` | ‚Im Hochwassergebiet‘ und ‚Nein‘: Hinter technischem Schutz (§ 47 Abs 5) genügt statt der Höhe auch die Abdichtung (Z 1 lit b); bei Schutz mindestens bis zum 300-jährlichen Hochwasser gilt Abs 5 gar nicht (Abs 6). Der Vorbehalt nennt nur § 53. | Frage auf den 100-jährlichen Abflussbereich oder die rote/gelbe Zone festlegen und Abs 5 in einem Satz nennen. |
| 11 | 2 | `Einfriedung.lean`, ‚Befunde‘ erster Punkt; Docstring `sichtschutz_nie_hoeher` | ‚Höher als 2 m nur für Sichtschutz ist nie zulässig, auch nicht mit Lärmschutzargument bei einer gewöhnlichen Einfriedung‘: Mit `erforderlich := .ja` liefert `hoehe` aber `offen`; bei `andereRegel` ebenso, und vor September 2021 gab es das Verbot nicht. Der Satz beweist nur ‚steht nicht‘ seit 2021. Der Docstring ist unverständlich formuliert. | ‚Seit 1. September 2021 ergibt das Modell nie, dass ein höherer Sichtschutz steht; zu hoch ist er ohne anderen erforderlichen Zweck und ohne andere Regel.‘ In `frage_ooe_sichtschutzzaun` dazusagen, dass § 49 nur Einfriedungen (Abgrenzungen) betrifft. |
| 12 | 3 | `Begriffe.lean` | ‚Nicht modelliert‘ nennt weder § 2 Z 22 lit c und d (Kinderlärm, Sirenen) noch Z 18 zweiter Halbsatz (angebautes Nebengebäude oder Zubau). Dass es ein Gebäude ist, ist keine genannte Annahme von `nebengebaeude`. | Ergänzen. |
| 13 | 3 | `Stellplaetze.lean`, Kopf ‚Geltungsbeginn‘ | ‚Sachverhalte davor beurteilt das Modell nicht (`none`)‘ gilt nur für `nebengebaeudeImMass` und `gemeinschaftsanlagen`; die übrigen Funktionen haben keinen Stichtag. | Satz einschränken. |
| 14 | 3 | `Stellplaetze.lean`, `Zufahrt.unmoeglichOhneBeeintraechtigung` | Abs 6 Z 2 hat zwei Merkmale (technisch unmöglich; keine wesentliche Verkehrsbeeinträchtigung) in einer Wertung. | Zwei Felder. |
| 15 | 3 | `AustrianLawLean.lean`, `site/module.md`, `stand/` | Die sechs neuen Module stehen nicht im Import und nicht in der Modultabelle (`module_erzeugen.py --pruefen` bricht), darum fiel Nr. 1 im Gesamtbau nicht auf. Die Änderung in `stand/` ist nicht committet. | `python3 tools/module_erzeugen.py`, Gate, committen. |
| 16 | 4 | `Barrierefreiheit.lean`, Docstring `anpassbareArbeitsstaette` | Sagt ‚Behinderungen‘; geltend ist bis 28. Februar 2027 „Beeinträchtigungen“. | Wort der geltenden Fassung. |

## Eigene Antworten ohne Blick ins Modell

| Frage | Eigene Antwort | Stimmt überein |
| --- | --- | --- |
| Sichtschutz 2,30 m | Nein, vorbehaltlich anderer Regel oder Bebauungsplan; § 53 Abs 1 nennt Einfriedungen nicht | ja |
| 90 m² auf 800 m² | Nein (80 m²), außer Garagen oder Bebauungsplan | ja |
| 35 Plätze in der Tiefgarage | Nein, zwei | ja (Vorbehalt: Nr. 9) |
| Gartenhütte 30 m² | Nein (§ 47 Abs 2 Z 2) | ja |
| Wohnzimmer 30 cm | Nein im Abflussbereich; hinter Schutz kann Abdichtung genügen | teilweise (Nr. 10) |
| Gasthaus 26 Plätze | Ja | ja (Vorbehalt: Nr. 9) |
| Spielplatz bei 3 Wohnungen | Nein | ja |
| 10 Betriebsstellplätze | Zählen nicht | ja |
| CE-Kennzeichen seit September 2026 | Nicht unter 2.500 Euro, ohne § 20 VStG | ja |

Grenztage und Grenzwerte: Übereinstimmung bei 27./28. November 2025, 120/121 cm, halber Geschoßhöhe, 25 %, 80/81 und 100/101 m²,
30/31 Plätzen, 500/499 cm, 7.500/7.501 kg, 35/36 m², 31. Dezember 2014/1. Jänner 2015, 299/300 Jahren, 200/201 cm,
31. August/1. September 2021 und 22./23. April sowie 31. Juli/1. August 2026. Abweichungen: 300 m und 100 m sind nur bei angemessenem
Weg genug (Nr. 2), 120 cm Übermauerung allein macht noch keinen Dachraum (Nr. 7), Z 12a ab 23. April 2026 (Nr. 3).

## Prüfblatt: Stichprobe ‚ohne Wirkung‘

* § 45: kein Zahlenmaß; Abs 1 und 2 ändern kein Ergebnis der modellierten Funktionen (Abs 8 des § 43 nimmt die Erholungsflächen
  als Eingabe). In Ordnung.
* § 52: Vermutung des Stands der Technik, ohne Einfluss. In Ordnung.
* § 86: ‚keine Wirkung‘ ist zu weit. Abs 1 Z 4 lit c und Z 5 erlauben durch Verordnung Ausnahmen von den Stellplatzpflichten.
  Im Kopf von `Stellplaetze` stehen die Verordnungen unter ‚Nicht modelliert‘; die Zeile im Prüfblatt sollte das auch sagen.

## Erledigung

Jeder Befund wurde gegen den Gesetzestext geprüft.

| Nr | Erledigung |
| --- | --- |
| 1 | Behoben (`stichtag`), neu gebaut. |
| 2 | Behoben: Eingabe `angemessen : Wertung` bei beiden Ersatzstellplätzen, mit Beispielen. |
| 3 | Behoben: Z 12a zählt in der Aprilfassung zu den Z 6 bis 13 (50.000 Euro, sechs Wochen, Verfall). |
| 4 | Behoben: außerhalb von Z 6 bis 12 `offen` (der Ergebnistyp ist jetzt `Wertung`). |
| 5 | Behoben: Eingabe `zustandHaeltAn : Wertung`. |
| 6 | Behoben: Eingabe `torSchrankeOderFoerderanlage`. |
| 7 | Behoben: Eingabe `ueberOberstemGeschossUmschlossen`. |
| 8 | § 88 Abs 5 steht unter „Nicht modelliert“ und im Prüfblatt. |
| 9 | Behoben in beiden Fragen: Ausnahmen nur für vorübergehende Bauten und Änderungen am Altbestand. |
| 10 | Behoben: Frage auf den 100-jährlichen Abflussbereich gestellt, Vorbehalt zu § 47 Abs 5 und 6 ergänzt. |
| 11 | Befund, Docstring und Antwort zur Einfriedung enger gefasst. |
| 12 | Ergänzt. |
| 13 | Satz eingeschränkt. |
| 14 | Behoben: zwei Felder. |
| 15 | Importe, Modultabelle und Stand erzeugt. |
| 16 | Behoben. |
| Prüfblatt | Zeile zu § 86 berichtigt. |
