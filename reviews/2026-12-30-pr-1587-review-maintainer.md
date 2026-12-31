# Review PR #1587 (Stand 417efdde4)

Inoffiziell, keine Rechtsauskunft. Nur gelesen, nichts gebaut und nichts geändert.

**K1: 0 · K2: 2 · K3: 8 · K4: 5**

**Vor dem Merge beheben:** Funde 1, 2 (beide K2) und 3 (Salzburger Nachfolgegesetz). Die übrigen K3 und K4 sollten nach Möglichkeit mit, halten den Merge aber nicht auf. Vom Schlüssel-Auftrag her gehören auch 4, 5 und 9 noch in dieses Paket.

## K2

### 1. Samenverwendung: `ja` aus einer nur notwendigen Bedingung
`AustrianLawLean/Tierzucht/Halter.lean:255` (`samenVerwendbar`), `AustrianLawLean/KTZG/Besamung.lean:70`

> § 9 Abs 1 NÖ TZG (gleich OÖ, Kärnten; Vorarlberg § 12 Abs 1): „Samen darf – unbeschadet veterinärrechtlicher Bestimmungen – … nur verwendet werden, wenn er den Anforderungen gemäß § 8 entspricht.“
> § 9 Abs 5 Satz 2 NÖ und OÖ (Vorarlberg § 12 Abs 7 Satz 2): „Dabei sind die veterinärrechtlichen Bestimmungen einzuhalten.“

`entspricht = .ja` ergibt `.ja`, obwohl das Gesetz nur „nur … wenn“ sagt und das Veterinärrecht unberührt lässt. Bei `selberBetrieb = true` ergibt das gemeinsame Modul `.ja` ohne jede Eingabe, obwohl NÖ, OÖ und Vorarlberg in Satz 2 die Einhaltung des Veterinärrechts verlangen. Kärnten hat dafür die Eingabe `veterinaerEingehalten`, die anderen Länder nicht. Die Annahme ist genannt, der Typ sagt trotzdem mehr, als geprüft ist.
**Vorschlag:** `veterinaerEingehalten : Wertung` auch im gemeinsamen Modul (für die Ausnahme des Abs 5 bzw. 7). Den Ausgang als „Tierzuchtrecht steht nicht entgegen“ benennen oder im Regelfall des Abs 1 ebenfalls an die Eingabe knüpfen.

### 2. Hektarhöchstmenge: festes Ergebnis trotz möglicher Verordnung
`AustrianLawLean/WeinG/Hoechstmenge.lean:108` (`hoechstProHektar`) und `pruefen`

> § 23 Abs 2 Satz 3 Weingesetz 2009: „Bis zur Umstellung … kann der Bundesminister … durch Verordnung … die Hektarhöchstmenge für die Ernte eines Jahres um bis zu 20 % senken oder erhöhen …“

Vor der Umstellung liefert `pruefen` fest `ueberschritten` oder `eingehalten`, ohne Eingabe zur Verordnung. Mit einer Senkung um 20 % wäre zB 8 000 kg je Hektar überschritten, das Modell sagt `eingehalten`. Der Dateikopf sagt selbst, die festen Zahlen seien dann „nicht sicher“. Die Frage in `Fragen/Wein.lean:17` nennt die Voraussetzung, die Funktion nicht. Der Punkt stand im mitgelieferten Review und ist nicht behoben.
**Vorschlag:** Eingabe `keineVerordnung : Wertung`; im Fall `.vor` ohne `.ja` `nichtGeprueft`, außer die Menge liegt jenseits beider Grenzen (±20 %).

## K3

### 3. Salzburg: das Nachfolgegesetz wird nicht genannt
`AustrianLawLean/Fragen/WaldWeideSbgStmk.lean:8`, `AustrianLawLean/Einforstung/Gemeinsam.lean:8`

Beide sagen, das Gesetz 10000517 sei „mit Ablauf des 31. Dezember 2026 aufgehoben (LGBl Nr 144/2026)“ bzw. „nicht mehr formalisiert“. LGBl Nr 144/2026 (kundgemacht am 22. 12. 2026) **ist selbst das neue Gesetz**, das Salzburger Einforstungsrechtegesetz 2027 (S.ERG 2027).

> § 66 Abs 1: „Dieses Gesetz tritt mit dem auf die Kundmachung folgenden Monatsersten in Kraft. Gleichzeitig tritt das Salzburger Einforstungsrechtegesetz, LGBl Nr 74/1986 … außer Kraft.“
> § 66 Abs 2: „Die neuen Bestimmungen sind auch auf Verfahren anzuwenden, die im Zeitpunkt des Inkrafttretens gemäß Abs 1 noch nicht abgeschlossen sind.“
> § 13: „… dass ein Kreuzer österreichischer Währung 16 Cent gleichzustellen ist.“

Ab 1. 1. 2027 gilt in Salzburg also ein neues Gesetz, auch für offene Verfahren, mit 16 Cent je Kreuzer (Steiermark: 2 Cent). Ein Leser erfährt das nirgends.
**Vorschlag:** In beiden Köpfen, im PR-Text und in PLAN.md „ersetzt durch das S.ERG 2027 (LGBl Nr 144/2026), ab 1. 1. 2027, nicht formalisiert“ schreiben und als Folgepaket vormerken.

Zu den übrigen Gesetzen: Am Stichtag 2. 1. 2027 gelten im RIS dieselben Dokumentnummern wie in `stand/`; dort gibt es keine neuen Fassungen.

### 4. Module ohne Schlüssel
| Modul | Vorschlag |
|---|---|
| `StmkPflSchErhG/Gastschulbeitraege` | `p35/abs1/satz1`, Z 1 bis 3, `abs2`, `abs3`, `abs4/satz1` (20000173) |
| `SbgSchOAG/Schulsachaufwand` | `p40a/abs1`, `abs2/z1`, `z2`, `p40b/abs1` (10000901) |
| `TirEUBAG/Anerkennung` | §§ 7 bis 11 (20000613) |
| `TirEUBAG/Berufsausweis` | §§ 13, 15, 16, 17, 19, 22 |
| `VbgLDBG/Berufsausweis` | §§ 20, 21, 22, 24, 25, 29 (20000091) |
| `Tierzucht/Halter`, `Berufsanerkennung/Voraussetzungen`, `Einforstung/Gemeinsam` | Bausteine: die Schlüssel gehören in die Ländermodule; das im Kopf sagen |

Auch `TirEUBAG/Fristen` und `VbgLDBG/Fristen` haben keine Schlüssel.

### 5. `stellen.py --streng` über die neuen Module: 14 Fehler
273/273 Absätze, 609/623 Sätze. Nicht zugeordnet:
- K-TZG (20000373): § 3 Abs 6 Satz 1, Z 1 Sätze 1 und 2, Z 2, Z 4 Sätze 1 und 2, Z 5; § 14 Abs 4 Satz 1, lit a, c, d, e, f.
- NÖ TZG (20001291): § 20 Abs 1 Satz 4.

§ 3 Abs 6 Z 4 Satz 1 hat eine Rechtsfolge: „Im Fall der fristgerechten Stellung eines Antrages gemäß Z 3 tritt der Bescheid gemäß Z 1 außer Kraft.“ Diesen Satz modellieren, die übrigen mit Grund als `@nicht-modelliert` führen.

### 6. `aufnahme` rechnet § 23, trägt aber nur § 35a
`AustrianLawLean/SbgSchOAG/Sprengel.lean:108` (`@key p35a/abs1`, Funktion Zeile 109)

Die Funktion rechnet § 23 Abs 2 Z 1 bis 3 und § 35 Abs 2; § 35a Abs 1 rechnet sie nicht.
**Vorschlag:** Schlüssel auf `p23/abs2/z1` bis `z3` und `p35/abs2` setzen.

### 7. Salzburg: Fristen für Eltern
`AustrianLawLean/SbgSchOAG/Sprengel.lean:249` und `:252`

> § 35a Abs 3 Satz 3: „Der Antragsteller kann diesfalls innerhalb von zwei Wochen ab dem Zeitpunkt der Zustellung der Verständigung die Erlassung eines Bescheides beantragen.“
> § 35a Abs 2 Satz 2: „Der Antrag soll spätestens drei Monate vor dem beabsichtigten sprengelfremden Schulbesuch bei der Bildungsdirektion einlangen.“

Die Zweiwochenfrist ist eine Frist, deren Versäumen dem Antragsteller den Bescheid kostet. „Noch nicht gerechnet“ ist kein Grund.
**Vorschlag:** Frist rechnen und zwei Zeilen auf die Fristen-Seite (zwei Wochen; drei Monate als Soll-Frist). In die Antwort zum Schweigen der Behörde die Drei-Monats-Frist aufnehmen.

### 8. Weingesetz: Folgen der versäumten Meldung fehlen für die Nutzer
`AustrianLawLean/WeinG/Meldungen.lean:66`, `:68`, `:136`; `site/beitraege/meldepflichten/WeinG.md`

> § 29 Abs 1 Satz 4: „Im Falle einer wiederholten Zuwiderhandlung gegen diese Verpflichtung darf für die gesamte Menge der Ernte des zuletzt betroffenen Jahrganges kein Antrag zur Erlangung der staatlichen Prüfnummer für Qualitätswein gestellt und diese lediglich als Wein ohne nähere Herkunftsangabe als Österreich und ohne Rebsorten- oder Jahrgangsbezeichnung in Verkehr gebracht werden.“

Diese schwere Folge und die Geldstrafe nach § 61 Abs 1 Z 4 (bis 1 820 €, laut Dateikopf) stehen weder in einer Frage noch in den Zeilen. „Braucht die Zahl der früheren Verstöße“ ist eine fehlende Eingabe und kein Grund gegen das Modellieren.
Außerdem fehlt die Zeile zu § 29 Abs 3 Satz 1: Wer mehr als 3 000 Liter lagert oder seit der letzten Bestandsmeldung zugebucht hat, meldet bis 15. August, auch ohne eigene Trauben.
**Vorschlag:** Beide Folgen in die Spalte der Meldezeilen (§ 61 nicht für Abs 3) und die Abs-3-Zeile ergänzen.

### 9. Schlüssel ohne Dokumentnummer bei doppelten Gesetzesnummern
Laut `stand/`: 20000373 (K-TZG und Steiermark), 20000562 (Tiroler LDHG und Vorarlberg), 20000917 (Steiermärkisches Einforstungs-Landesgesetz, NÖ und OÖ). Die K-TZG-Schlüssel (außer § 2), `TirLDHG` und `LehrerDiensthoheit/Sperren` sowie in `StmkEinfG/Ablosung.lean` die Schlüssel ab Zeile 231 (§§ 16, 22, 27, 30, 34, 37) haben keine Dokumentnummer.
**Vorschlag:** `@LST…` bzw. die jeweilige Dokumentnummer nachtragen, auch in den schon vorhandenen Modulen.

### 10. Schwache Gründe bei `@nicht-modelliert`
- `BiozidG/Strafen.lean:153/154`: „Versuch ist keine Eingabe dieses Moduls.“ Der Satz „Der Versuch ist strafbar“ gehört zum Strafrahmen. Entweder als Eingabe führen oder sagen, warum er am Ergebnis nichts ändert.
- `StmkLDHG/Kommissionen.lean`: § 18 Abs 9 ist wie § 12 Abs 9 gebaut („trotz Aufforderung innerhalb von 6 Wochen nicht … erstattet, so ist die Bestellung … ohne Vorschlag vorzunehmen“); `ohneVorschlagWertung` ist nur an § 12 gebunden. Den zweiten Schlüssel setzen.
- `StmkPflSchErhG/Beitraege.lean:198`: § 37 Abs 5 (drei Monate, dann ein Monat Zahlungsfrist) ist „nicht gerechnet“. Die Fristen treffen Land und Gemeinden; als Grund das nennen oder rechnen.

## K4

11. `Einforstung/Gemeinsam.lean:15` und `:82`, `site/beitraege/befunde/APneu.md:37`: „§ 34 Abs 1“. Der steirische § 34 hat keine Absätze (er beginnt „Die Ablösung der Nutzungsrechte in Geld ist nur dann zulässig, wenn und insoweit“, dann Z 1 bis 3). **Vorschlag:** „§ 34“.
12. `Fragen/BerufsanerkennungVoraussetzungen.lean:42`, `APneu.md:35`: „mehr als vierjähriges Studium“. Niveau e verlangt nach meiner Kenntnis der Richtlinie „mindestens vier Jahre“ (Richtlinientext nicht abgerufen). **Vorschlag:** „ein Studium von mindestens vier Jahren (höchste Stufe, Niveau e)“.
13. `Fragen/PflichtschulenLaender.lean:46`: „Kann der Schulerhalter Ihrer Hauptwohnsitzgemeinde dafür einen Gastschulbeitrag vorschreiben?“ liest sich, als schreibe der Erhalter der Hauptwohnsitzgemeinde vor. Nach § 35 Abs 1 „hat der Erhalter der aufnehmenden Schule der Hauptwohnsitzgemeinde Beiträge vorzuschreiben“. **Vorschlag:** „Muss der Erhalter der aufnehmenden Schule Ihrer Hauptwohnsitzgemeinde dafür einen Gastschulbeitrag vorschreiben?“
14. `Fragen/TierzuchtHaltung.lean:46`: „Ja, grundsätzlich …“ trotz möglicher Begrenzung auf den Fleischpreis (§ 20 Abs 2 Satz 4). **Vorschlag:** „Grundsätzlich ja.“ und „Hat die Gemeinde nicht begrenzt, sind es mindestens 1 000 Euro.“
15. `Fragen/BiozidG.lean:18-20`: Unterschreitung der Mindeststrafe und Verjährung nach einem Jahr stehen nicht in § 21 Biozidproduktegesetz, sondern im VStG; zitiert ist nur § 21. **Vorschlag:** VStG nennen.

## Wortvergleich
| Funktion | Stelle | Ergebnis |
|---|---|---|
| `aufnahme`, `aufnahmeSprengelfremd` | Sbg §§ 23 Abs 2, 35 Abs 2 | stimmt; Schlüssel siehe Fund 6 |
| `bewilligungFiktiv` | Sbg § 35a Abs 4 | stimmt: Schweigen wirkt nur bei Zustimmung als Bewilligung |
| `zustimmungVerweigerbar` | Sbg § 35a Abs 3 Satz 1 | stimmt in der genannten Lesart |
| `anspruch40a`, `beitragNeueGemeinde` | Sbg §§ 40a, 40b | stimmt |
| `gastschulbeitragAusgeloest`, `vorschreibungNoetig` | Stmk § 35 Abs 1 bis 4 | stimmt |
| `vorschreibungRechtzeitig`, `abrechnungsEnde(Graz)`, `teilbetraege` | Stmk § 37 | stimmt |
| Ablösung und Umrechnung | Stmk §§ 7, 11, 16, 22, 27, 30, 34, 37 | stimmt (Zahlen, Richtungen; § 34 nie `ja`) |
| `strafrahmen` | Biozid § 21 | stimmt (500 bis 20 180 / 40 360; bis 5 090 / 10 180; Gerichtsvorrang) |
| `hoechstProHektar`, `pruefen`, `folge` | Wein § 23 | Zahlen und Einheiten stimmen; Verordnung siehe Fund 2 |
| Meldefristen | Wein § 29 | 15. 12. und 15. 8., mehr als 3 000 Liter: stimmt |
| Besamung, Ausschlussgründe, Fristen | NÖ, Ktn, Vbg, OÖ Tierzucht | stimmt, Länder sauber getrennt; Samen siehe Fund 1 |
| Gemeindebeiträge | K-TZG § 14, NÖ § 20 | stimmt (5,00 / 4,50 / 12 €, höchstens 72 €) |
| Anerkennung, Ausgleichsmaßnahmen, partieller Zugang | TirEUBAG §§ 7 bis 11 | stimmt, Entscheidungsfrist vier Monate |
| Berufsausweis | TirEUBAG, VbgLDBG | stimmt |
| Beschlüsse, Gleichstand | Stmk, Tir, OÖ Landeslehrer-Diensthoheit | stimmt; diese Gesetze enthalten keine Befangenheitsregel |

## Stichprobe behobener Punkte
Behoben: Wald F1 (Gegenleistung jetzt offen, Funktion umbenannt); Wald F2/F3 (nicht gelesene Entscheidungen im Kopf); Berufsanerkennung 1-A (Niveausperre offen); 2-C (Drittstaatsnachweis); Tierzucht #3 und #5; Wein #1 und #5; Lehrer F1; Biozid #1.
**Nicht behoben:** Wein #10 (siehe Fund 2).

## Werkzeuge
- `vorpruefung.py --gegen main`: 11 Hinweise zu Übersichtsseiten in 40 Modulen.
- `stellen.py` über alles: 4 Fehler, alle BAO § 86 (nicht in diesem Diff).
- `hinweise.py`: 0/0. `zitate.py --offline`: OK, 13 Dokumente ohne zwischengespeicherten Text nicht geprüft. `kernlogik.py`: bestanden. Keine doppelten Sätze.
- `stand/`: nur Ergänzungen, nichts verloren.

## Nicht geprüft
- Kein Bau, keine Mutation, kein Gate.
- VfGH „G 161/2026“ (Kopf von `WeinG/Hoechstmenge`): in der Rechtssatzsuche kein Treffer, Volltexte nicht durchsucht.
- VwGH Ra 2015/07/0034: nicht selbst nachgelesen.
- Text der Richtlinie 2005/36/EG.
- S.ERG 2027 nur auf Inkrafttreten, Übergang und Gegenleistung gelesen.
