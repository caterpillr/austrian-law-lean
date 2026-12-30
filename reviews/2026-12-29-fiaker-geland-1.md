# Review: Salzburger Fiakergesetz, Steiermärkisches Geländefahrzeugegesetz (29. 12. 2026)

Geprüft: `SlbgFiakerG/Unternehmen.lean`, `StmkGelaendefahrzeugG/Verwendung.lean`, `Fragen/FiakerGelaende.lean` gegen den Volltext in Kraft am 30. 12. 2026. Rechtsprechung nicht gelesen. Kein Build gelaufen.
Die Grenzen 14/15 Tage, 1/2 Strafen, 2/3 Übertretungen, 3.700 € und 1.453 € stimmen beidseitig. Die wörtlichen Gesetzeszitate stimmen (von Hand verglichen).

## Klasse 1 (falsches Ergebnis)

1. `SlbgFiakerG/Unternehmen.lean`, `gastregelGreift` (§ 3 Abs 2/3): `auswaertigeBewilligung || beguenstigt` gibt einer begünstigten Person **ohne jede Bewilligung** `ja` (`⟨false, true, ja, 7⟩`, `fiaker_gast_beispiele`).
   Abs 3 erstreckt nur Abs 2, und Abs 2 setzt den Besitz einer Bewilligung voraus (Satz 2: „unter Vorlage der Bewilligung“). Ob bei Begünstigten eine Berechtigung ihres Staates genügt, ist eine Lesart; ohne jede Berechtigung ist `ja` nicht gedeckt.
2. `StmkGelaendefahrzeugG/Verwendung.lean`, `verbotGreiftNicht` (§ 2 Abs 1 mit §§ 3, 4, 10): `.sonstig`, Motorschlitten mit Abs-3-Zweck und Anrainer ohne Gebäudeweg geben `nein` = „das Verbot greift“, ohne nach einer Ausnahmebewilligung zu fragen.
   Wer eine Bewilligung nach § 4 (etwa Schilift, Schutzhütte) oder § 10 hat, darf fahren (§ 3 Abs 1: „Ausnahmebewilligung vom Verbot“). Nötig: Eingabe Bewilligung, oder das Ergebnis heißt ausdrücklich nur „keine gesetzliche Ausnahme nach § 2 Abs 2/3“.
3. Ebenda (§ 1 Abs 1): Das Gesetz gilt nur „außerhalb von Straßen mit öffentlichem Verkehr oder von befestigten Fahrwegen im freien Gelände“. Das ist weder Eingabe noch Annahme noch unter „Nicht modelliert“.
   Eine Fahrt auf öffentlicher Straße mit `.sonstig` ergibt `nein`. Betrifft auch `frage_gelaende_wagen` („Führt der Weg nicht dorthin, gilt das Verbot“: nicht auf befestigtem Weg) und `frage_gelaende_motorschlitten`.

## Klasse 2 (fehlende Bedingung oder Lesart)

4. `SlbgFiakerG`, Kopf und `Gastfall`: § 3 Abs 4 (Pferdemietwagen als landwirtschaftliches Nebengewerbe braucht keine Bewilligung) fehlt ganz, auch unter „Nicht modelliert“.
5. Ebenda: § 3 Abs 3 Satz 2 (bei Dienstleistungsfreiheit gilt der 3. Abschnitt BQ-AnerG, das kann die Antwort ändern) fehlt im Modell und unter „Nicht modelliert“.
6. `verlaesslichkeitAusgeschlossen` (§ 4 Abs 2): „nicht gegeben, wenn“ ist hinreichend. Der Doc-Kommentar behauptet „die Liste ist abschließend“ und gibt `nein`; § 5 Abs 3 wird beim selben „wenn“ als `offen` behandelt. Der Kopf schwächt `nein` auf „steht nicht fest“ ab. Entweder `offen`, oder Abschließendheit als Lesart im Doc-Kommentar mit Gegenlesart.
7. `Gastfall.auswaertigeBewilligung` („nach vergleichbaren Vorschriften“) und `Lenkerfall.verwaltungsstrafen` („schwerwiegend“) pressen Wertungen in `Bool`/`Nat`, ohne die Annahme auszuweisen (bei § 4 Abs 2 lit c ist „schwerwiegend“ dagegen eine `Wertung`).
   `Lenkerfall` nennt zudem nicht, dass nur straßenverkehrs- oder tierschutzrechtliche Übertretungen zählen.
8. `Fragen/FiakerGelaende.lean`: `frage_fiaker_gastfahrt` verschweigt die Anzeige eine Woche vor Beginn und „§ 5 findet Anwendung“ (§ 3 Abs 2 Sätze 2, 3). `frage_gelaende_wagen` verschweigt Anzeige und Kennummertafel für nicht zugelassene Fahrzeuge (§ 5 Abs 1, 5).

## Klasse 3 (Prosa/Zitat)

9. `SlbgFiakerG`, Befunde „Befristung“: „unbefristet, solange die besonderen Umstände nicht offen sind“ ist falsch. `untersagungsDauer true ja` ist `offen`; unbefristet nur bei `wiedererlangt = nein`.
10. `frage_fiaker_gastfahrt`: „ohne sie ist das offen“ ist falsch. Ohne Gegenseitigkeit greift die Ausnahme nicht (`nein`); offen ist es nur, wenn ungeklärt ist, ob sie besteht.
11. `SlbgFiakerG`, „Geltungsbeginn“: § 3 Abs 2 und § 4 Abs 2 „in der heutigen Fassung seit 1. Juli 2017“. 2017 (LGBl 35/2017, § 15 Abs 8) änderte §§ 3 Abs 3, 4 Abs 1, nicht diese Absätze; § 4 Abs 2 stammt aus LGBl 51/2010 (§ 15 Abs 4). 2017 ist nur das Datum des Dokuments (`offen` davor ist vorsichtig, die Begründung falsch).
12. `StmkGelaendefahrzeugG`, „Nicht modelliert“ zu § 12 Abs 1: Die Aufzählung der Tatbestände lässt § 2 Abs 1 (den Hauptfall) und § 5 Abs 5, 6 im Einzelnen aus.
13. `StmkGelaendefahrzeugG`, Befund „Anrainer“: „darf Geländefahrzeuge nur auf Wegen zu Wohn- und Wirtschaftsgebäuden verwenden“ sagt mehr als der Beweis (andere Ausnahmen, Bewilligung, öffentliche Straßen).

## Klasse 4 (Stil)

14. `Verwendung.lean`: Der Doc-Kommentar zu § 12 Abs 2 hängt an `inductive Verknuepfung`; `nebenstrafeMoeglich` hat keinen.
15. `frage_fiaker_strafe`: Antwort auf „Wie hoch“ beginnt mit „Ja“.
16. `SlbgFiakerG`, „Geltungsbeginn“: `untersagungVorgeschrieben` und `untersagungsDauer` haben keine `…Am`-Fassung, obwohl der Kopf `offen` für frühere Sachverhalte zusagt.

In Ordnung: „sowie“ (§ 12 Abs 2) und die Abschließendheit der Zweckliste sind als Lesart gekennzeichnet (letztere trägt aber Befund 2 nicht). Die Lesart „zwei Wochen = 14 Tage zusammen“ ist gekennzeichnet.

Gesamturteil: Nicht veröffentlichungsreif; zuerst Befunde 1 bis 3 beheben, dann 4 bis 13.

## Erledigung

| Befund | Erledigung |
| --- | --- |
| 1 (Begünstigte ohne Bewilligung `ja`) | Behoben: `Gastfall.auswaertigeBewilligung` ist Wertung und Voraussetzung; `beguenstigt` als Feld entfernt, Kopf nennt Lesart (Abs 3). Beispiel mit `nein` ergänzt. |
| 2 (Ausnahmebewilligung fehlt) | Behoben: `verbotGreiftNicht` nimmt `bewilligt` als Eingabe; sonst `gesetzlicheAusnahme`, dessen `nein` nur die gesetzliche Liste meint. |
| 3 (Anwendungsbereich § 1) | Behoben: Eingabe `freiesGelaende`; außerhalb `offen`. Beispiel `gelaende_ausserhalb_offen`. |
| 4 (§ 3 Abs 4 Pferdemietwagen) | In „Nicht modelliert“ aufgenommen. |
| 5 (§ 3 Abs 3 Satz 2 BQ-AnerG) | In „Nicht modelliert“ aufgenommen. |
| 6 (Abschließendheit § 4 Abs 2) | Kopf und Doc-Kommentar: Abschließendheit ist Lesart, `nein` nur „kein Grund aus lit a bis d steht fest“. |
| 7 (Wertungen als Bool/Nat) | `auswaertigeBewilligung`, `gegenseitigkeit` Wertungen; Lenkerfall-Zählung als Lesart im Kopf; Anrufer-Bool bleibt als Tatsache. |
| 8 (Fragen verschweigen Anzeige, Kennummer) | Frage Fiaker ergänzt um Anzeige (Satz 2, ohne Rechtsfolge). Kennummer-Pflicht (§ 5) bleibt unter „Nicht modelliert“; Frage Gelände verweist auf den Anwendungsbereich. |
| 9 (Befristung im Befund) | Korrigiert. |
| 10 („ohne sie ist das offen“) | Frage neu: ohne Gegenseitigkeit `nein`, Satz `frage_fiaker_ohne_gegenseitigkeit`. |
| 11 (Geltungsbeginn 2017) | Korrigiert: § 3 Abs 2 und § 4 Abs 2 seit 1. August 2010 (LGBl. 51/2010); 2017 betrifft nicht diese Absätze. Vor 2010 für § 3 Abs 2 nicht verglichen (Kopf). |
| 12 (§ 12 Nicht modelliert) | Korrigiert: § 2 Abs 1 und § 5 Abs 1, 5, 6 genannt. |
| 13 (Befund Anrainer zu weit) | Umformuliert. |
| 14 (Doc-Kommentar Verknuepfung) | Doc-Kommentar an `nebenstrafeMoeglich` ergänzt. |
| 15 (Antwort „Ja“) | Unverändert; die Antwort beginnt mit Ja und nennt die Obergrenze. |
| 16 (`…Am` fehlt für Untersagung) | `untersagungVorgeschriebenAm` ergänzt (ab 1. Juni 1995). |

Nicht abgeschlossen: Rechtsprechung der 13 VwGH-Treffer zum Geländefahrzeugegesetz ist nicht gelesen. Der Prüfer hat kein Build gefahren; der Build ist danach grün.
