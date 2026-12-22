# Kataloge, Vordrucke und zwei Kennzahlen (22. 12. 2026)

## Zählweise vorher
`tools/umfang_karte.py` zählte einen Anteil: alle Dokumente aus `site/umfang.json` (Stand RIS 9. 12. 2026), Bund und Länder, **alle Typen**,
also auch Staatsverträge (`Vertrag – …`), Kundmachungen (`K`, `K (Geltungsbereich)`) und 15a-Vereinbarungen. Im Zähler stehen die
Dokumentnummern aus `stand/` und aus den Instanzen der formal erfassten Gruppen, je Gesetz höchstens bis zur Dokumentzahl.
Staatsverträge und Geltungsbereich waren **nicht** herausgerechnet.

## Zählweise nachher
Eine Funktion, `tools/katalog.py` `kennzahlen`; Bild, Kartendaten (das Skript im Browser rechnet die Summen nicht selbst) und Seite verwenden sie.

* Anteil an allen Bestimmungen: wie vorher.
* Anteil am Regelungsgehalt: ohne die Typen `Vertrag…` und `K (Geltungsbereich)` (außer `staatsvertraege_im_ziel`: EMRK und fünf
  Protokolle) und ohne die Einträge mit `status: "eingestuft"` aus `site/katalog.json`. `K` sonst (z. B. Richtwerte) und
  15a-Vereinbarungen zählen.

| Anteil | im Modell | Bestimmungen | Anteil |
|---|---:|---:|---:|
| vorher (ein Anteil) | 13 934 | 269 513 | 5,17 % |
| alle Bestimmungen | 13 934 | 269 513 | 5,17 % |
| Regelungsgehalt | 13 891 | 211 287 | 6,57 % |

Abgezogen: 57 299 Bestimmungen aus Staatsverträgen und Geltungsbereich, 927 aus Katalogen, 0 aus Vordrucken. 43 Bestimmungen im
Modell liegen in nicht mitgezählten Verträgen. (Stand vor der Review-Behebung: 13 882 von 211 274, 57 312 abgezogen.)

## Datei `site/katalog.json`
* Eingestuft: 31 Lehrplan-Verordnungen (543, Dokumentliste) und 192 Ausbildungsordnungen (384, Schätzung zwei je Verordnung).
* Aufteilung offen (zählt voll): 11 Gesundheitsberufe, 11 Grundausbildungen, 2 FH-MTD, 2 Curricula (zusammen höchstens 240),
  2 Personenstandsverordnungen als Vordruck (höchstens 81).

## Abweichungen von der Kandidatenliste
* Ärztinnen-/Ärzte-Ausbildungsordnung 2015 ist kein Lehrberuf: nicht aufgenommen.
* Skibautechnik-Ausbildungsordnung hat nur ein Dokument, die Schätzung (2) passt nicht: nicht aufgenommen.
* Lehrpläne 10008618 und 20011657 haben keine Anlage-Dokumente: nicht aufgenommen.
* Damit 927 statt 931 Katalog-Dokumente.

## Geprüft
* `verify/test_katalog.py` (neu, in `check_sources.sh`), `test_umfang_karte.py` (angepasst), `test_gruppen_formal.py`,
  `test_gesetzesgruppen.py`: bestanden. Geprüft werden Gesetzesnummern, Titel, Zahl kleiner als Dokumentzahl, Pflichtfelder,
  Doppelte und dass eine eingestufte Bestimmung nicht zugleich im Modell zählen kann.
* Behebung (siehe unten): `tsc` (strict, gegen `astro/client`) über `umfangkarte.ts` ohne Fehler, `site/build.py` einmal gelaufen.
* Gesetzesnummern, Titel und Gesamtzahlen gegen `site/umfang.json`. Ein Zwischenspeicher mit Dokumentlisten der Kandidaten liegt
  nicht vor; die Katalogzahlen stammen unverändert aus der Kandidatenliste (keine RIS-Abrufe).
* Ein Lauf von `site/build.py`; Sätze und Tabellen im erzeugten HTML gesehen.

## Nicht geprüft und offen
* Kein Gate, kein Astro-Bau, keine Sicht im Browser; kein Renderer für das Bild (Vergleich nur rechnerisch).
* Katalog-Anteile auf der Karte stehen im Tooltip und in der Detailzeile, ohne Schraffur.
* Aufteilung je Anlage bei den offenen Einträgen; Prüfungsaufgaben in den Ausbildungsordnungen; Landesrecht.
* Staatsvertrag von Wien: Im Ziel stehen alle Artikel, die das RIS als „Verfassungsbestimmung“ (Art. II Z 3 BVG BGBl. Nr. 59/1964)
  bezeichnet: Art 4 (`NOR12005174`), Art 7 Z 2 bis 4 (`NOR12005177`), Art 8 (`NOR12005178`), Art 9 (`NOR12005179`) und Art 10
  (`NOR12005180`). Im Modell steht davon nur Art 7. Texte am 22. 12. 2026 im RIS gelesen.
* Fristenberechnungs-Übereinkommen, ADR samt Sondervereinbarungen und Pariser Verbandsübereinkunft: eigenes späteres Vorhaben.
* Stundentafeln in den Lehrplan-Anlagen sind noch nicht formalisiert und nicht je Anlage geprüft (Stichproben).
* `site/umfang.svg` (README) ist eine eingecheckte Momentaufnahme und wird nicht gegen `stand/` geprüft (sonst schlüge jeder
  Modell-PR fehl); die Webseite zeichnet das Bild beim Bau neu. Größe 477 245 Byte (466 KiB).

## Review und Behebung
Review: `reviews/2026-12-22-katalog-kennzahlen-review.md`. Alle Befunde nachgeprüft; sie trafen zu.

| Nr. | Befund | Behebung |
|---:|---|---|
| 1 | „Vordrucke“ als abgezogen genannt, obwohl 0 | Texte in Bild, Karte und Seite aus den Zahlen; offene Fälle in einem Satz: zählen voll |
| 2 | Stundentafeln in Katalog-Anlagen verschwiegen | Feld `rahmen_offen`, Satz auf der Seite und in DEVELOPMENT.md; Zählung je Bestimmung bleibt |
| 3 | nur ein Eintrag je Gesetz, Anlagen-Prüfung zu grob | mehrere Einträge, Summe höchstens die Dokumentzahl, Bezeichnung nicht doppelt; `anlagen` grenzt ein |
| 4 | Verfassungsrang in Verträgen fiel aus dem Ziel | St. Germain Art 62–69 und StV Wien Art 4, 7–10 mit Dokumentnummern und Beleg; § 0 (Wien) zählt nicht |
| 5 | Tests blieben bei Löschen grün | Mindestmenge, Summen gegen die Datei, Verträge im Ziel; acht Gegenproben |
| 6 | fehlende Negativfälle, Seite ungetestet | Negativfälle ergänzt; Text der Seite nach `katalog.seite` (testbar) |
| 7 | eingechecktes Bild veraltet | Webseite zeichnet das Bild beim Bau neu; README-Datei bleibt Momentaufnahme (siehe offen) |
| 8 | Bild 568 KiB | kleine Kästen je Farbe in einem `<path>`: 581 310 → 477 245 Byte; je Farbe und Lage dieselben 4 351 Kästen (Python-Vergleich) |
| 9 | Ärzte-AusbildungsO und zwei Lehrpläne fehlten | `bekannte_luecken`, auf der Seite genannt (ohne erfundene Zahl) |
| 10 | RIS-Link fest Bundesnormen | Link nach Rechtskreis |
| 11 | Tooltip mehrdeutig | „n Bestimmungen sind Katalog (zählen nicht …)“, Schätzung mit „etwa“ |
| 12 | „ohne Staatsverträge“ ungenau | „ohne Kataloge und die meisten Staatsverträge samt Geltungsbereich“ |
| 13 | sechsmal EMRK, „Dokumentliste“ unklar | Verträge gruppiert genannt; „Zahl im RIS gezählt“ |

## Gate

22. 12. 2026, Stand 8cf9819c: alle 18 Prüfungen grün, 289 s gesamt; Negativkontrollen 31 von 31 abgelehnt in 257 s. Zuvor brauchten sie rund
32 bis 36 Minuten, weil jede Kontrolle auch die Selbsttests der Werkzeuge laufen ließ und alle nacheinander liefen
(`verify/check_sources.sh --ohne-tests`, vier Kopien in `verify/check_negative.sh`). Gegenprobe: zwei absichtlich abgeschwächte Prüfungen
(`native_decide`, stille Wertung) wurden gemeldet.
