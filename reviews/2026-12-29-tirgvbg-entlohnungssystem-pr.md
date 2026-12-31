# Zweites Review: TirGVBG Entlohnungssystem (§§ 107, 108, 117, 122–125, 127–130, 138, 139)

Zuerst ohne Code beantwortet, dann verglichen; nichts gebaut, keine RIS-Abfragen. Keine Rechtsauskunft.
Tabellenbeträge der §§ 107 und 108 stimmen mit den geltenden Dokumenten überein; Stufenfolge, Termine, § 128 Abs 2 bis 4,
§ 129, § 130 Abs 3 bis 5 und § 138 entsprechen der eigenen Lesung (Lesarten dort sind genannt).

## Klasse 1: falsches Ergebnis

**1.1 `Erfahrungsanstieg.aufzahlungAb`: Karenzurlaub nach § 86 wird nicht berücksichtigt.**
§ 86 Abs 1: „Die Zeit eines Karenzurlaubes ist, soweit im Folgenden nichts anderes bestimmt wird, für Rechte, die von der
Dauer des Dienstverhältnisses abhängen, nicht zu berücksichtigen.“ § 122 Abs 4 Satz 1: „Hat das Dienstverhältnis mindestens
zehn Jahre gedauert“. Die Funktion hat dafür keine Eingabe (nur `stufeAm` hat `nichtWirksam`).
Gegenbeispiel: Beginn 15.3.2026, 96 Monate Vordienst, danach 12 Monate nicht anrechenbarer Karenzurlaub: richtig frühestens
1.4.2029, Modell `some ⟨2028,4,1⟩`. Die Zeile unter „Nicht modelliert“ (»Die Karenzurlaubszeiten … sind die Eingabe
`nichtWirksam`«) erweckt den Eindruck, es sei erfasst.
Vorschlag: Parameter `nichtZaehlend : Nat` (Monate), Jahrestag um sie verschieben; Docstring: eigene Zahl, nicht die von
`stufeAm` (§ 86 Abs 3 macht die halbe Zeit nur „für die Vorrückung“ wirksam, Abs 2 und 4 zählen voll bzw. bis zum
Höchstausmaß). Satz mit Gegenbeispiel; § 86 ins Prüfblatt und in den Modulkopf.

## Klasse 2: irreführende Aussage

**2.1 `Fragen/TirGVBGEntlohnungssystem`: Geltungsbereich fehlt.** `frage_rueckstufung_organisation` und `frage_gleiche_klasse`
nennen weder Beruf noch Schema; der Vorspann beschränkt nur „die Fragen zu den Stufen“. §§ 129, 130 und 138 gelten nur im
Entlohnungsschema Gesundheit und Sozialbetreuung (§§ 115, 121). `frage_zuwendung_frist` sagt nur „Gemeindepflegeheim“: Wer dort
vor 2020 begonnen und nicht optiert hat (§ 158), hat keinen Anspruch nach § 138. `frage_probejahr` ebenso („im Pflegeheim“).
Vorschlag: im Vorspann festhalten, dass alle Fragen außer jenen zur Vertretungs- und zur Integrationszulage eine Entlohnung nach dem
Schema Gesundheit und Sozialbetreuung voraussetzen.

## Klasse 3

Keine.

## Klasse 4: kleiner

**4.1 `Stufenwechsel.alsBefristet`:** `some false` heißt nur »nicht kraft Abs 4 befristet«; § 117 Abs 3 („Die
Verwendungsänderung kann befristet werden.“) erlaubt die Befristung auch bei einer Klasse. Im Docstring sagen.
**4.2 `alsBefristet` mit `tag` vor `beginn`** gibt `some true` (z. B. `alsBefristet 8 10 ⟨2026,3,1⟩ ⟨2025,1,1⟩`).
Vorschlag: `none`.
**4.3 `leitungCent` / `integrationCent`** geben auch für 2027 und später die Beträge 2026; der Kopf nennt die Einschränkung,
die Funktionen nicht. Vorschlag: Satz in beide Docstrings.

## Prüfblatt

Selbst nachgelesen: § 116 (Dienstvertrag), § 126 (Modellstellen, Verordnung), § 140 (gleichwertiger Arbeitsplatz), dazu § 118:
»kein Einfluss« trifft zu. Es fehlt § 86 (siehe 1.1).

## Bisheriges Review (nach Schritt 2 gelesen)

Die dort genannten Funde sind im Diff behoben. 1.1 und 2.1 oben stehen dort nicht.

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | `Erfahrungsanstieg.aufzahlungAb` hat die Eingabe `nichtZaehlend` (Monate Karenzurlaub nach § 86 Abs 1); Satz `aufzahlung_karenz_schiebt_hinaus`; „Nicht modelliert“ und Frage angepasst. |
| 2.1 | Vorspann von `Fragen/TirGVBGEntlohnungssystem.lean` nennt das Entlohnungsschema als Voraussetzung. |
| 4.1 | Docstring von `Stufenwechsel.alsBefristet`: `some false` heißt nur „nicht kraft Abs 4 befristet“. |
| 4.2 | `Stufenwechsel.alsBefristet` gibt vor dem Beginn `none`; Beispiel ergänzt. |
| 4.3 | Docstrings von `leitungCent` und `integrationCent`: Beträge des Jahres 2026. |

## Nachkontrolle der Korrekturen

| Fund | Was geschah |
|---|---|
| Karenz nach vollendeten zehn Jahren dürfte den Termin nicht verschieben | Docstring von `aufzahlungAb`: `nichtZaehlend` zählt nur Monate vor Vollendung der zehn Jahre. |
| `leitungCent`, `integrationCent` nennen für spätere Jahre die Beträge 2026 | unverändert; der Docstring sagt es. |

Schlussprüfung vor dem PR: Der Docstring von `Erfahrungsanstieg.stufe_zwei_beispiel` nannte den 1. Juli 2030, der Satz beweist den 1. Jänner 2030 (richtig nach
§ 123 Abs 3 Satz 2); Docstring berichtigt. Das Zitat aus § 86 Abs 1 trägt jetzt seine Dokumentnummer.
