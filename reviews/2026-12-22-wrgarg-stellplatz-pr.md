# Semantische Prüfung: Wiener Garagengesetz 2008 (Stellplätze, Ausstattung, Fragen)

Datum: 22. 12. 2026. Gegenstand: `AustrianLawLean/WrGarG/Stellplatzverpflichtung.lean`, `AustrianLawLean/WrGarG/Ausstattung.lean`,
`AustrianLawLean/Fragen/Garagen.lean`, Stand der Arbeitskopie (die Dateien wurden während der Prüfung geändert; bewertet ist
der letzte gelesene Stand). Verfahren nach `.agents/skills/semantische-pruefung/SKILL.md`. Keine Lean-Läufe.

Zahlen, Schwellen und Rechenrichtungen stimmen mit dem Wortlaut überein. Kein Fund der Klasse 1. Die Funde liegen bei
Übergangsrecht, Rechtsprechung, Annahmen der Fragen und Vollständigkeit.

## Klasse 2: sachliche Widersprüche

### 2.1 Das Übergangsrecht ist falsch beschrieben

`Stellplatzverpflichtung.lean`, `## Nicht modelliert`, Punkt „Fassung“: § 62 betreffe »anhängige Verfahren und bereits erteilte
Bewilligungen, nicht den Umfang nach § 50 selbst«. § 62 regelt nur den Übergang zum Stammgesetz 2009. §§ 4, 48, 50, 50a, 50b und 51
gelten in der heutigen Fassung seit 14. 12. 2023 (LGBl. Nr. 37/2023). Deren Art. V Abs 1 steht nicht in der konsolidierten
Fassung; das LVwG Wien gibt ihn in VGW-111/107/11567/2024 vom 16. 7. 2026 (ECLI:AT:LVWGWI:2026:VGW.111.107.11567.2024) wieder:
»Für alle zur Zeit des Inkrafttretens dieses Gesetzes anhängigen Verfahren gelten die bisherigen Bestimmungen.« Für diese
Verfahren gilt also der alte § 50 ohne Zonen. Art. V Abs 6 lässt außerdem bestehende Stellplatzregulative unberührt.

Vorschlag: Den Punkt durch diese Aussage mit der Fundstelle ersetzen („Modell nur für Verfahren, die nach dem 13. 12. 2023
anhängig wurden; Übergang laut Wiedergabe im Erkenntnis, LGBl. selbst nicht gelesen“) und die Annahme auch in den Kopf von
`Fragen/Garagen.lean` übernehmen.

### 2.2 Unverbundener Gegensatz zu einem vorhandenen Modul

`GemeindeAbg/Ausgleichsabgaben.lean` (`wienStellplaetze`, `wien_stellplaetze`) bildet §§ 50 Abs 1 Z 1, 50 Abs 3 und 50a Abs 2 schon
ab und rundet auch nach dem Zonenprozentsatz ab (dort als Lesart bezeichnet): 450 m² in Zone 1 ergeben 2. Das neue Modul gibt für
denselben Fall 2 bis 3. Keines der beiden nennt das andere.

Vorschlag: Im Kopf beider Module gegenseitig verweisen und sagen, dass `wienStellplaetze` das untere Ende der Spanne ist
(möglichst als Satz `(zonenUmfang z (regelbedarf m)).unten = wienStellplaetze m z.prozent`). Dort stehende Aussagen unter
`## Nicht modelliert` bleiben davon unberührt.

## Klasse 3: überzogene oder unvollständige Aussagen

### 3.1 Die Rechtsprechungsabfrage hat die übliche Normbezeichnung verfehlt

Beide Module haben nur nach `WGarG` beim LVwG gesucht. Das RIS führt die Norm als `GaragenG Wr 2008`: Der VwGH hat dazu 40
Rechtssatz-Treffer, davon 7 zu § 50; beim LVwG gibt es zu § 50 12 Treffer statt 2. Zu Rundung, Zonen oder §§ 7 und 8 wurde in
den gelesenen Sätzen nichts gefunden (LVwG-Texte nur nach Stichworten durchsucht). Einschlägig zur Nachbarschaft sind etwa
VwGH 2012/05/0016 vom 28. 5. 2013 (Auslösen der Stellplatzpflicht, Anrechnung), VwGH Ro 2018/16/0029 vom 9. 10. 2019
(§§ 48, 51, 52) und zu § 3 Abs 1 Z 2 VwGH Ra 2019/05/0316 vom 15. 5. 2020 (Zählung der Stellplätze nach den Bauplänen).

Vorschlag: In beiden Abschnitten `## Rechtsprechung` die Abfrage mit `GaragenG Wr 2008` nachtragen und »kein Rechtssatz« auf den
tatsächlich gelesenen Umfang beschränken.

Nebenbei (Klasse 4): Im zitierten Satz aus VGW-111/026/21900/2014 ist »diese Gesetzesstelle« § 62 Abs 1 Z 4 BO für Wien, nicht
das Garagengesetz. Das sollte vor dem Zitat stehen.

### 3.2 Ladepunkte: Übergangsrecht der Novelle 2026 nicht genannt

§§ 2, 3 und 6 gelten in der heutigen Fassung seit 15. 7. 2026. Davor verlangte § 6 Abs 3a erst bei mehr als zehn Stellplätzen
einen Ladepunkt, und eine Büroregel gab es nicht. Übergangsbestimmungen der Novelle wurden nicht gelesen. `Ausstattung.lean` und
`frage_buero_ladepunkte` („ein neu gebautes Bürogebäude“) sagen nichts zum Zeitpunkt; ein 2025 gebautes Haus fällt nicht darunter.

Vorschlag: „Neubau nach der seit 15. 7. 2026 geltenden Fassung; Übergang für anhängige Verfahren nicht gelesen“ in Kopf und Antwort.

### 3.3 `frage_wohnanlage_zone_zwei`

Die Frage lautet, ob der Bauherr zwei Stellplätze „schaffen“ muss. Nach § 48 Abs 1 kann die Verpflichtung auch durch die
Ausgleichsabgabe erfüllt werden (§§ 51, 52). Zudem gilt die Rechnung nur für den Neubau (Zu- und Umbau: Gegenüberstellung nach
§ 50 Abs 1 Z 1 Satz 2), ohne Befreiung und nach der Rechtslage seit 2023.

Vorschlag: „Umfasst die Stellplatzverpflichtung für einen Neubau mit 300 m² … mindestens zwei Stellplätze?“ Antwort mit Hinweis
auf die Abgabe als zweite Erfüllungsart.

### 3.4 Fragen zu § 8 ohne Annahme zum Bestand

`frage_garage_aufzug` und `frage_behindertenstellplaetze_51` antworten für jede Garage. Nach § 62 Abs 5 bleiben früher erteilte
Bewilligungen unberührt.

Vorschlag: „eine neu bewilligte Garage“.

### 3.5 `## Nicht modelliert` und Befundtitel

In `Ausstattung.lean` fehlen oder sind ungenau:

* § 6 Abs 3b letzter Satz: bei neuen Wohngebäuden mit mehr als drei Stellplätzen ist mindestens ein Ladepunkt zu errichten
  (genannt ist nur die Vorverkabelung). Dazu passt der Befundtitel „Ladepunkte beginnen bei sechs Stellplätzen“ nicht: er gilt
  nur für § 6 Abs 3a. Vorschlag: „Nach Abs 3a beginnen …“.
* „Kostenschwelle von zehn vH“ wird Abs 3a und 3d zugeschrieben. Abs 3d nennt bei der größeren Renovierung keine Schwelle; ob
  die aus Abs 3a gilt, ist eine Lesart. Als solche kennzeichnen.
* § 5 (dreimal so viele Stellplätze, wie auf der Straße verloren gehen) ist eine Zahlenregel und wird nirgends genannt.
* § 4 Abs 1, 2 und 10 fehlen (Abs 10: zwei Drittel in Garagen bei Einkaufszentren).
* § 62 Abs 8 betrifft Türen und Tore nach § 7 und fehlt.

In `Stellplatzverpflichtung.lean` fehlen § 49 (Anfahrbarkeit) und §§ 53 bis 55 (§ 54 ist in `GemeindeAbg` abgebildet; dorthin
verweisen).

## Klasse 4: kleinere Unschärfen

* `ladepunkteBuero`: Die Grenze ist einseitig belegt. `ladepunkteBuero 5 = 0` in `ladepunkte_grenze` oder
  `buero_sechs_stellplaetze` ergänzen.
* `Wohnbau.carSharingStellplaetze`: Der Kommentar sollte „nachgewiesen nach § 50b Abs 2“ sagen.
* Die Zeilen `-- Modultabelle:` beider Module wurden geändert, `site/module.md` noch nicht neu erzeugt
  (`python3 tools/module_erzeugen.py --pruefen` meldet Abweichungen). Vor dem Commit erzeugen.
* `site/befunde.md`: „Zone-Prozentsätzen“ soll „Zonenprozentsätzen“ heißen; „nicht eindeutig“ gilt nur, wo das Produkt keine
  ganze Zahl ist. Der folgende Absatz zum Welpen (Tierhaltegesetz, nicht Teil dieser Prüfung) steht zweimal.

## Geprüft ohne Fund

Prozentsätze 70, 80, 100; volle Verhältniszahl je 100 m²; Deckel 10 vH auf jedes Ende; vier Ladepunkte je Stellplatz, fünf
Stellplätze je Car-Sharing-Stellplatz; „mehr als 30“, „angefangene 50“; „mehr als fünf“; 200 cm „mindestens“; „mehr als“
1600 m² und 250 m²; Befreiung nach § 50 Abs 4 Z 1; Richtungen aller Monotonie- und Ordnungssätze; die Fragen beginnen mit Ja
oder Nein und ihre Sätze enthalten die genannten Zahlen.

## Erledigung

| Nr. | Was getan wurde |
|---|---|
| 2.1 | Behoben: Art. V Abs 1 der Bauordnungsnovelle 2023 zitiert, Annahme im Kopf der Fragen. |
| 2.2 | Behoben: Verweis auf `GemeindeAbg.Ausgleichsabgaben.wienStellplaetze` und Satz `unten_eq_wienStellplaetze`. |
| 3.1 | Suche mit der richtigen Normbezeichnung nachgeholt; die Aussagen zur Rechtsprechung sind auf die gesehenen Texte beschränkt. |
| 3.2 bis 3.4 | Zeit- und Übergangsannahmen in Kopf und Fragen; die Frage zur Wohnanlage fragt nach dem Umfang der Verpflichtung. |
| 3.5 | „Nicht modelliert“ ergänzt, Befundtitel eingeschränkt. |
| 4 | Grenzfall `ladepunkteBuero 5` und Doc-Kommentar ergänzt, erzeugte Dateien neu erzeugt. |

## Zweite Prüfung (Aussagen in Lean)

Eine zweite, unabhängige Prüfung der Sätze und der Prosa fand keinen Fehler der Klasse 1, einen der Klasse 2 (Befreiung für
Kleingartenwohnhäuser fehlte; behoben durch das Feld `befreitAbs4Z1`) und Punkte der Klassen 3 und 4 (ausgewiesene Sätze,
Lesart der Rundung mit `rundung_lesart`, `bedarf_unten_le_oben`, Grenzfälle), die eingearbeitet sind. Eine blinde Nachrechnung
der Fragen nur aus dem Gesetzestext kam zu denselben Ergebnissen; offen ließ sie, wie das Modell, die Rundung bei den Zonen.
