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
| Regelungsgehalt | 13 882 | 211 274 | 6,57 % |

Abgezogen: 57 312 Bestimmungen aus Staatsverträgen und Geltungsbereich, 927 aus Katalogen, 0 aus Vordrucken. 52 Bestimmungen im
Modell liegen in nicht mitgezählten Verträgen.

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
* Gesetzesnummern, Titel und Gesamtzahlen gegen `site/umfang.json`. Ein Zwischenspeicher mit Dokumentlisten der Kandidaten liegt
  nicht vor; die Katalogzahlen stammen unverändert aus der Kandidatenliste (keine RIS-Abrufe).
* Ein Lauf von `site/build.py`; Sätze und Tabellen im erzeugten HTML gesehen.

## Nicht geprüft und offen
* Kein Gate, kein Astro-Bau, keine Sicht im Browser (`web/node_modules` ist hier nicht nutzbar); das geänderte
  `umfangkarte.ts` ist nur auf Syntax geprüft, nicht auf Typen.
* Katalog-Anteile auf der Karte stehen im Tooltip und in der Detailzeile, ohne Schraffur.
* Aufteilung je Anlage bei den offenen Einträgen; Prüfungsaufgaben in den Ausbildungsordnungen; Landesrecht.
* Als Ausnahme bei den Verträgen steht nur die EMRK (Beispiel in AGENTS.md). Im Modell stehen auch Bestimmungen aus Staatsvertrag
  von Wien und St. Germain, ADR, Fristenübereinkommen und Pariser Verbandsübereinkunft; ob sie zum Ziel zählen, ist zu entscheiden.
* `site/umfang.svg` ist neu erzeugt und von 478 auf 568 KiB gewachsen; neu daran sind zwei Textzeilen, der Rest kommt vom
  aktuellen Stand.
