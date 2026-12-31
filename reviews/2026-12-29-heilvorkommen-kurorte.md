# Review: Heilvorkommen und Kurorte (K-HKG, NÖ HKG, Oö. HKG, Sbg. HKG, Tir. HKG)

## Befunde

1. `SbgHKG/Heilvorkommen.lean`, `fiktionFrueheste` und Kopf („§ 32 bis § 35 … nicht gelesen“). Klasse 1. § 35 Abs 1 (LGBl 20/2010): „Für Anträge, die vor diesem Zeitpunkt [28. 12. 2009] eingebracht worden sind, beginnt die dreimonatige Entscheidungsfrist mit diesem Zeitpunkt zu laufen.“ Das Modell rechnet ab Eingang (1. 10. 2009 → 1. 1. 2010, Fiktion damals noch nicht in Kraft). Vorschlag: Fristbeginn = späterer Tag aus Eingang und 28. 12. 2009; § 35 lesen und nennen.
2. `SbgHKG`, `fiktionFrueheste`; `Fragen`, `frage_sbg_fiktion`. Klasse 1. § 6 Abs 4a: Fiktion, „wenn nicht binnen einer Entscheidungsfrist von drei Monaten der Bescheid erlassen wird“. Antwort „Frühestens am 30. Juni 2026“ ist der letzte Tag der Frist; die Fiktion kann frühestens nach dessen Ablauf eintreten (1. Juli). Vorschlag: Funktion als Fristende benennen, Text „frühestens nach Ablauf des 30. Juni“.
3. `OoeHKG`, `werbungStand`, Annahme 3. Klasse 1. § 16 Abs 1: Werbung nur für anerkannte Vorkommen „und muss so gestaltet sein, dass der Werbecharakter der Mitteilung deutlich zum Ausdruck kommt“. Die Voraussetzung fehlt; `werbungStand true false false false = .stehtNichtEntgegen` auch bei getarnter Werbung; das Zitat bricht vorher ab. Vorschlag: Eingabe `werbecharakterDeutlich`.
4. `SbgHKG`, `nutzungAbs4`. Klasse 1. § 6 Abs 4 lit c gilt nur „bei ortsgebundener Nutzung eines Heilvorkommens mit Inhaltsstoffen flüchtiger oder leicht veränderlicher Natur“, lit d nur, wenn ein Entzug erfolgt. Das Modell verlangt beide immer (nicht ortsgebunden, `mindestgehalt = false` → `.nichtErteilbar`). Vorschlag: Eingaben für die Anwendbarkeit wie in Tirol/Kärnten.
5. `NoeHKG`, „Nicht modelliert“ (§ 6 Abs 4a). Klasse 1. § 6 NÖ HKG hat nur Abs 1 bis 4; eine Entscheidungsfrist von drei Monaten mit Genehmigungsfiktion steht nirgends im Text (offenbar aus Salzburg übernommen). Vorschlag: Zeile streichen.
6. `KHKG`, „Nicht modelliert“ (§ 28). Klasse 1. „Abs 2: Strafbarkeit einzelner Übertretungen, Verfall nach Abs 3“: § 28 Abs 2 regelt die Haftung des presserechtlich Verantwortlichen bei Prospektwerbung; einen Abs 3 gibt es nicht. Vorschlag: berichtigen.
7. `OoeHKG`, Annahme 4 und Annahme 3. Klasse 1. „zwei davon mit Aufforderung“: in § 18 verlangt nur Z 4 eine Aufforderung. „§ 7 Abs 3, § 14“: § 7 hat keinen Abs 3, § 14 ist die Verschwiegenheit. Vorschlag: berichtigen.
8. `Fragen`, `frage_ooe_werbung`; `OoeHKG`, `erfolgserwartung`. Klasse 2. § 16 Abs 2 Z 2 verbietet nur, „fälschlich den Eindruck“ regelmäßigen Erfolgs zu erwecken. Die Frage lässt „fälschlich“ weg und antwortet unbedingt „Nein“. Vorschlag: „fälschlich“ in Frage und Docstring.
9. `KHKG`, `meldefristEnde`. Klasse 2. § 7 Abs 1 gilt nur, wenn die Erklärung „auf Antrag des Eigentümers ergangen“ ist; von Amts wegen (Abs 2) ist spätestens mit dem Antrag auf Nutzungsbewilligung zu melden. Die Bedingung fehlt in Funktion und Docstring. Vorschlag: Eingabe, sonst `none`.
10. `KHKG`, `indikationsStand`. Klasse 2. § 7 Abs 4 Satz 2: nach sechs Monaten ohne Untersagung „gelten [sie] … als anerkannt“. Einen Monat nach Fristende (11. 8. 2026 bei Ende 10. 7.) bleibt das Ergebnis `.nochOffen`, obwohl keine Verschiebung so weit reicht; die Fiktion kommt in keinem Ausgang vor. Vorschlag: Ausgang `anerkannt` bei klar verspäteter Untersagung oder mit Prüfungstag.
11. `KHKG`, `strafrahmen`. Klasse 2. § 28 Abs 1: nur „sofern die Tat nicht nach anderen Bestimmungen mit strengerer Strafe bedroht ist“. Subsidiarität fehlt in Code, Zitat und Annahmen. Vorschlag: im Docstring nennen oder Eingabe.
12. `OoeHKG`, `zuruecknahme`. Klasse 2. § 18 Z 3 erfasst nur Mängel, „der die Verweigerung der Anerkennung oder Bewilligung gerechtfertigt hätte“. Docstring und Eingabe sagen nur „fortdauernder Mangel“, das Zitat ersetzt den Relativsatz durch […]. Vorschlag: Qualifikation in Parametername/Docstring.
13. `KHKG`, Kopf (Dokumentliste/„Geltungsbeginn“). Klasse 3. „§ 21 … in der Fassung seit 1. April 2021“: § 21 gilt seit 1. 1. 2014 (LKT40009312). Vorschlag: § 21 ausnehmen.
14. `KHKG` Annahme 3, `NoeHKG` Annahme 6 und „Geltungsbeginn“, `SbgHKG` Annahme 6 und „Geltungsbeginn“. Klasse 3. „Für frühere Taten und Anträge … `none`“: `meldefristEnde`, `indikationsStand`, `arztRegel`, `sperreZuVerfuegen`, `nutzungsanspruch`, `kenntnisArzt`, `ersteHilfeQualifiziert`, NÖ `zuruecknahme`, `fiktionFrueheste`, `nutzungAbs4` haben keinen Stichtag. Vorschlag: auf Nachweis- und Straffunktionen einschränken.
15. `KHKG`, Befund 1. Klasse 3. „hält die Nutzungsbewilligung nicht auf, er macht sie nur nicht geboten“: § 8 Abs 2a sagt „dürfen … nicht älter als ein Jahr sein“; dass trotzdem bewilligt werden darf, zeigt weder Text noch Satz. Befund 2: die zitierten Sätze zeigen nicht den Unterschied Zustellung/Einlangen. Vorschlag: neu fassen.
16. `KHKG`, Kopf („Geltungsbeginn“, Anlage). Klasse 3. „bestehende Bewilligungen sind bis 1. Jänner 2030 … anzupassen“: Art II Abs 3 betrifft nur Kuranstalten und Kureinrichtungen (II. Teil). „Nicht modelliert“ nennt §§ 1–20 pauschal „keine Rechenregel“, obwohl § 3 (ein Jahr) und § 10 (20/5 Jahre, Mengenschwellen) rechnen. Vorschlag: einschränken.
17. `SbgHKG`, „Nicht modelliert“. Klasse 3. „§ 6 Abs 4 lit c und d … nicht modelliert“, doch `nutzungAbs4` prüft beide; „§ 6 Abs 5 bis 6 (Vertriebsbewilligung)“: Abs 5 ist das Nutzungsverbot, Abs 6 gibt es nicht; Vertrieb ist § 11, Zurücknahme § 12 (fehlt), §§ 8–10 sind Bezeichnung, Analysen, Indikationen. Vorschlag: Liste berichtigen.
18. `TirHKG`, Annahme 2 und Befund 1. Klasse 3. „abschließende Liste“/„keine offene Liste“: „darf nur erteilt werden, wenn“ macht a bis d notwendig; § 6 Abs 4 verlangt „die Voraussetzungen nach diesem Gesetz“. Kein Satz zeigt Abschließendheit. Vorschlag: streichen.
19. `SbgHKG`/`TirHKG`, `nutzung_hindernis_nur_bei_fehlen`, `nutzung_tirol_hindernis_nur_bei_fehlen`; Sbg Befund 2. Klasse 3. Die Sätze zeigen nur „fehlt lit a → nicht erteilbar“, weder „nur bei Fehlen“ noch „keine vollständige Liste“. Vorschlag: Äquivalenz beweisen oder umbenennen.
20. `Fragen`, `frage_sbg_klima`, `frage_tirol_sperre`. Klasse 3. „Ja, alle zehn Jahre“ und „Nein, [nicht weiterbetreiben]“ folgen nicht aus den Sätzen (Datumsrechnung bzw. Sperrpflicht; das Betriebsverbot steht in § 16 Abs 1). Vorschlag: § 16 Abs 1 Tir. nennen, Fragen auf das Bewiesene richten.
21. `OoeHKG`, `SbgHKG`, `TirHKG`, „Annahmen“. Klasse 4. Die Lesart „Jahrestag noch nicht älter“ (Grenze eingeschlossen) steht nur in K und NÖ. `NoeHKG` liest „2 Wochen“ als 14 Kalendertage ohne Annahme; Befund 1 nennt für das Monatsende `nachweisDrei_grenze` statt `nachweisDrei_klemme`. Vorschlag: ergänzen.

## Gegenprüfungen

Geprüft: Jahrestag und Tag danach (alle fünf), 29. 2. (K, Sbg zehn Jahre), 30. 11./31. 3./31. 8. plus Monate, Stichtage der Strafrahmen, Schwellen 999/1000 Kurgäste, 13/14 Tage, 16/40 Stunden, alle zehn Fragen, § 35 Sbg., Anlage K Art II.
Nicht geprüft: Build/Gate; Dokumentnummern nur gegen INDEX.md stichprobenweise; Volltext der LVwG-Entscheidung; Feiertagsverschiebung nach AVG § 33; frühere Fassungen.

## Erledigung

Die Nummer der Sbg. Übergangsbestimmung in Fund 1 wurde nachträglich von § 34 auf § 35 Abs 1 berichtigt.

* 1, 2: behoben (Fristbeginn am 28. Dezember 2009, Eintritt erst nach dem Fristende).
* 3, 4: behoben (Werbecharakter und Anwendbarkeit von lit c und d sind Eingaben).
* 5, 6: behoben (Liste „Nicht modelliert“ berichtigt).
* 7, 8, 9, 10, 11, 12: behoben in den Annahmen, Eingaben, Docstrings und der Frage.
* 13, 14, 15, 16, 17: behoben (Geltungsbeginn und Listen eingeschränkt, Befunde neu gefasst).
* 18, 19: behoben („abschließend“ gestrichen, Befunde auf das Bewiesene gerichtet).
* 20: Fragen angepasst.
* 21: Annahmen zum Jahrestag und zur Zwei-Wochen-Frist ergänzt, Satzname berichtigt.

Eine zweite Prüfung steht in `reviews/2026-12-29-heilvorkommen-nacharbeit.md`.
