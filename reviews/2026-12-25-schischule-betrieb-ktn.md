# Semantisches Review vom 25. Dezember 2026: Kärntner Schischulgesetz, Befugnis, Betrieb, Erlöschen, Strafen

Reviewer: ein KI-Modell, unabhängig vom Autor. Geprüft nach `.agents/skills/semantische-pruefung/SKILL.md`. Inoffiziell, keine Rechtsauskunft.

## Gegenstand

`AustrianLawLean/KtnSSchG/Befugnis.lean`, `Betrieb.lean`, `Erloeschen.lean`, `Strafen.lean`, die Änderung in `Schischulbewilligung.lean`, die
Kärntner Fragen in `AustrianLawLean/Fragen/SchischulenBetrieb.lean` und der Kärntner Teil des Prüfblatts.

## Prüfumfang

* Zuerst Gesetzestext (K-SSchG, Fassung 24. 12. 2026), Fragentexte und Signaturen gelesen und eigene Antworten samt Grenztagen notiert, dann
  mit dem Modell verglichen. Die vier Antworten der Kärntner Fragen stimmen mit den eigenen überein.
* Lean-Gegenproben (`#eval`) für 1.1, 1.2 (Verlängerung), 1.3, 3.1, 3.2 und die Geburtstagsregel.
* Rechtsprechung: Normsuche ‚Kärntner Schischulgesetz‘ bei den Lvwg wiederholt: 0 Treffer, wie angegeben.
* Kundmachung LGBl Nr 69/2022, Art III und IV gelesen: stützt den Geltungsbeginn 9. 8. 2022.

**Funde: Klasse 1: 4, Klasse 2: 7, Klasse 3: 8, Klasse 4: 4.**

## Klasse 1: falsche Ergebnisse

**1.1 § 7 Abs 4 Satz 3: die „Verlängerung“ verkürzt die Monatsfrist**
`Betrieb.lean`, `verlaengertBis`. Text: „Die Landesregierung darf die Monatsfrist des ersten Satzes … bis zum Beginn der folgenden Schisaison
(1. Dezember) verlängern.“ Ausscheiden 15. 11. 2026: `nachfolgeFrist` = 15. 12. 2026, `verlaengertBis` = 1. 12. 2026. Betrifft jedes
Ausscheiden vom 2. bis 30. November. Eine Verlängerung darf nicht kürzen; welcher 1. Dezember dann gemeint ist, ist offen.

**1.2 § 7 Abs 4: die verlängerte Frist wirkt nicht**
`Betrieb.lean`, `bestellungRechtzeitig` (und `verlaengertBis`). Ausscheiden 15. 1. 2027, die Landesregierung verlängert nach Satz 3 bis
1. 12. 2027, Bestellung am 1. 6. 2027: Ergebnis `nein`. Die Verlängerung ist keine Eingabe, die Voraussetzungen (‚berücksichtigungswürdige
Fälle‘ und ‚zur Aufrechterhaltung des Schischulbetriebs in einem Schigebiet erforderlich‘) kommen nicht vor.

**1.3 § 8 Abs 1: Diplom- und Landesschilehrer ohne Verlässlichkeit, Eignung, Deutsch**
`Betrieb.lean`, `lehrkraft`, `Stufe.sparte`. Text: „Als Schilehrer darf nur verwendet werden, wer die Voraussetzungen nach § 3 Abs. 1 Z 3, 5
und 9 erfüllt.“ `lehrkraft tag (.sparte true) nein` = `ja`, ohne jede dieser Voraussetzungen. Nach § 9 Abs 3 gibt es den Landesschilehrer als
Schilehrerstufe; dass Satz 3 („Als Lehrkräfte dürfen auch …“) von Satz 2 befreit, ist eine nirgends genannte Lesart. Entweder die
Voraussetzungen auch dort verlangen oder die Lesart als `Wertung` mit `.offen` führen.

**1.4 § 13 Abs 1 lit f: verspätete Aufnahme ergibt `nein`**
`Erloeschen.lean`, `Gruende.nieAufgenommenSeit`, `betriebRuht`. Text: „den Betrieb der Schischule nicht innerhalb eines Jahres aufnimmt“.
Erteilung 1. 1. 2023, Aufnahme 1. 7. 2024: die Eingabe ist `none` („wenn er aufgenommen ist“), `zuruecknahme` am 1. 1. 2026 = `nein`. Nach dem
Wortlaut wurde nicht innerhalb eines Jahres aufgenommen. Ob nach späterer Aufnahme noch zurückzunehmen ist, ist höchstens `offen`.
Vorschlag: den Tag der Aufnahme als Eingabe führen.

## Klasse 2: falsche oder zu weite Aussagen

**2.1** `Befugnis.lean`, ‚Nicht modelliert‘: „die Auskunftspflicht ist als Eingabe `angezeigt` in `KtnSSchG.Strafen` mittelbar“. Eine Eingabe
`angezeigt` gibt es nicht; `strafrahmen` hat `tat`, `t`, `strengereAndere`.

**2.2** `Schischulbewilligung.lean`, ‚Nicht modelliert‘: „die Anzeige nach Abs 4 in `KtnSSchG.Betrieb`“ (§ 3a). Die Anzeige vier Wochen vor
Aufnahme der Tätigkeit ist nicht modelliert; `verlegungRechtzeitig` behandelt nur § 11 Abs 2. Nur die Untersagung nennt § 3a Abs 4.

**2.3** `Betrieb.lean`, Kopf ‚Nicht modelliert‘: „ihr Ende ist eine Eingabe“ (Schisaison). Keine Funktion hat eine solche Eingabe; das Ende der
Vertretung (§ 7 Abs 1 Satz 2) ist gar nicht modelliert. Im selben Abschnitt: „Gesellschaften: `KtnSSchG.Erloeschen`“, dort steht § 7 Abs 6
unter ‚Nicht modelliert‘.

**2.4** `Betrieb.lean`, Docstring `verlaengertBis`: „(Ermessen: `kann`)“, einen Parameter `kann` gibt es nicht. ‚Geltungsbeginn‘: „Die Funktionen
geben für einen Tag vor dem 9. August 2022 … `none` aus“; `verlaengertBis ⟨2000, 1, 15⟩` = 1. 12. 2000.

**2.5** `Erloeschen.lean`, Titel „(§§ 7 Abs 5 und 6, 13)“: Abs 6 ist nicht modelliert.

**2.6** `Strafen.lean`, Befund: „3.000 für die Pflichten des Inhabers und der Lehrkräfte“. § 15 Abs 3 lit a (Pflichten der nach § 2
Ausgenommenen) und lit f (Bezeichnung durch jemanden, der nicht Inhaber bzw. nicht Schilehrer ist) fehlen in der Aufzählung.

**2.7** `Betrieb.lean`, Docstring zum `example` der Lehrkräfte: „Touren nur mit Schiführerprüfung.“ § 8 Abs 3 sagt das nur für „Schitouren außerhalb
des Übungsgebietes“; `tourFuehren` hat dafür keine Eingabe (der Docstring der Funktion nennt die Einschränkung, der Beispieltext nicht).

## Klasse 3: Lücken

**3.1** `Befugnis.lean`, `Ausnahme.verein`: § 2 Abs 1 lit d gilt nur für „Jugendorganisationen, Sportvereine und alpine Vereine“. Die Art der
Organisation ist weder Eingabe noch genannte Annahme; `.verein true true true` befreit auch einen beliebigen Verein (Kulturverein: falsches
`some false`).

**3.2** `Betrieb.lean`, `lehrkraft`: § 10 Abs 3 wirkt nicht („dürfen zur Unterweisung im Schilauf nicht verwendet werden“). `lehrkraft` sagt
`ja` zur Verwendung auch bei einer Fortbildung aus 2020; weder Docstring noch ‚Nicht modelliert‘ verweisen auf `unterweisungErlaubt`.

**3.3** `Erloeschen.lean`, `zuruecknahme`, `Gruende.voraussetzungFehlt`: Die Übergangsbestimmung LGBl Nr 34/2010 Art II Abs 6 (Anlage 1) hält
Bewilligungen außerhalb eines Schigebiets aufrecht, Abs 2 verlangt § 3 Abs 1 Z 6 und 8a nur für spätere Anträge. Wer die Eingabe nach dem
heutigen §§ 3, 4 füllt, erhält für solche Altbewilligungen `ja`. Im Docstring oder Kopf nennen (der Verweis in `Schischulbewilligung` auf
‚bestehende Bewilligungen‘ reicht seit dem neuen Modul nicht).

**3.4** `Betrieb.lean`, `untersagung`: Weder § 11 Abs 2 noch § 3a Abs 4 sagt, ab wann die vier Monate laufen. „ab der Anzeige“ ist eine Lesart
und steht nicht als solche da. Ebenso in `nachfolgeFrist`: dass bei Ausscheiden von Mai bis Oktober auch bis 1. Dezember weiter unterrichtet
werden darf (Satz 2 nennt nur die Frist zur Bestellung, Satz 1 „längstens jedoch einen Monat ausgeübt werden“), ist eine Lesart; genannt ist
nur die Lesart zu den Randmonaten.

**3.5** `stand/K-SSchG-10000216.json` hat keine Einträge für §§ 2, 7, 8, 9a, 10, 11, 13 und 15, obwohl die neuen Module sie mit
Dokumentnummern führen (§ 9 und § 1 nennen die neuen Dateien nicht).

**3.6** `Betrieb.lean`, `Erloeschen.lean`, `Strafen.lean` haben keinen Abschnitt ‚Rechtsprechung‘.

**3.7** Prüfblatt, „§ 5 … ohne Wirkung: Antragsform“: § 5 Abs 1 enthält eine Fristregel (Nachweise zu Verlässlichkeit und Eignung sowie der
Firmenbuchauszug bei Einbringung „nicht älter als drei Monate“). Sie ist modellierbar.

**3.8** Prüfblatt, „§§ 16-20 … ohne Wirkung: Aufsichtsorgane“: § 16 Abs 3 (Ausschluss der Verlässlichkeit, sechs Monate Freiheitsstrafe), § 17
Abs 2 bis 4 (Erlöschen, Wirksamwerden des Verzichts) und § 19 Abs 2 (Auskunft „binnen zwei Wochen“, strafbewehrt über § 15 Abs 1 lit c) haben
eigene Rechtsfolgen. § 21 (dritter nachgelesener Abschnitt) ist zu Recht ohne Wirkung.

## Klasse 4: Prosa

**4.1** `Befugnis.lean`, Befund: „nur eine Vermutung“. § 1a Abs 4 („liegt insbesondere dann vor“) gibt ein hinreichendes Regelbeispiel, keine
widerlegbare Vermutung; so rechnet auch `voruebergehend`.

**4.2** `Betrieb.lean`, Befund zur Fortbildung: „ein unverschuldetes Ereignis“. § 10 Abs 2 verlangt „ein unabwendbares, unvorhergesehenes
Ereignis ohne sein Verschulden“ und den Besuch des nachfolgenden Lehrgangs; Letzteres fehlt auch beim Eingang `verhindert`.

**4.3** `Betrieb.lean`, `unterweisungErlaubt`: Dass der bloße Zeitablauf am rechnerischen Tag endet (10. 1. 2027 ist ein Sonntag), ist eine
Lesart ohne Nennung. Ebenso nennt `alterErreicht` die Regel für am 29. Februar Geborene nicht (`2012-02-29`: am `2027-02-28` schon 15).

**4.4** `Betrieb.lean`, Befund ‚Die Unterbrechung ab Mai rückt bis Dezember‘: gemeint ist das Ausscheiden, keine Unterbrechung; „wer im November
ausscheidet, binnen eines Monats“ verschweigt die Verlängerung nach Satz 3 (siehe 1.1).

## Erledigung

| Fund | Was geschah |
|---|---|
| 1.1 | `verlaengertBis` gibt `none`, wo der 1. Dezember die Frist nicht verlängern würde |
| 1.2 | `bestellungRechtzeitig` nimmt die Verlängerung als Eingabe |
| 1.3 | Geprüfte Personen ohne die Voraussetzungen des § 3 Abs 1 Z 3, 5, 9: `offen`, als Lesart benannt |
| 1.4 | Aufnahme nach mehr als einem Jahr: `offen`; Erteilung und Aufnahme sind Eingaben |
| 2.1 bis 2.7 | Texte, Docstrings und Titel berichtigt |
| 3.1 | Eingabe für die Art der Organisation |
| 3.2 | § 10 Abs 3 im Docstring genannt |
| 3.3 | Art II Abs 6 der Novelle 34/2010 bei `zuruecknahme` genannt; Abs 2 betrifft Anträge und steht im Kopf der Bewilligung |
| 3.4, 4.3 | Lesarten benannt |
| 3.5 | mit der Integration (Einträge in `stand/`) |
| 3.6 | Abschnitte „Rechtsprechung“ ergänzt; Abfragen mit „SchischulG Krnt“ wiederholt, LVwG KUVS-1926/8/2013 aufgenommen |
| 3.7, 3.8 | Prüfblatt und „Nicht modelliert“ berichtigt |
| 4.1, 4.2, 4.4 | Befundtexte berichtigt |
