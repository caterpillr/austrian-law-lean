# Review: SprengmG/Besitz, FGasG/Strafen, Fragen/ChemieGefahrgut, zweiter Durchgang (30. 12. 2026)

Methode: zuerst Gesetzestext (20006570, 20006451), § 22 VStG, frühere Fassungen, VO (EU) 2024/573 und die Fragen ohne
Antworten; dann Code und Diff. Zusätzlich gelesen: § 31 VStG (`NOR40205633`), § 61 StGB (`NOR12029604`), §§ 41 bis 42e
SprengmG, §§ 2 bis 6a FGasG, Art 11 der Verordnung. Rechtsprechungsabfrage zu § 43 (Justiz) wiederholt: 0 Rechtssätze, wie
im Modul. Nicht gebaut.

## Funde

**1. Klasse 2: „Nein“, wo das Modell `nichtModelliert` liefert** (`Fragen/ChemieGefahrgut.lean:63-69`, `frage_tat_vor_2010`)
Frage: Besitz im März 2009, „Gilt dafür das heutige Sprengmittelgesetz?“, Antwort „Nein“. § 61 Satz 2 StGB: Auf früher
begangene Taten sind Strafgesetze „dann anzuwenden, wenn die Gesetze, die zur Zeit der Tat gegolten haben, für den Täter in
ihrer Gesamtauswirkung nicht günstiger waren“. Das alte Gesetz ist nicht modelliert, der Vergleich also offen.
Abhilfe: „Das ist offen. …“ (§ 47 Abs 1, § 61 StGB), oder die Frage auf das Inkrafttreten beschränken.

**2. Klasse 2: „Droht“ für Taten aus 2023 trotz Verjährung** (`Fragen:79-85, 94-101`)
§ 31 Abs 2 VStG: Die Strafbarkeit erlischt nach drei Jahren ab Ende des strafbaren Verhaltens. Wer im März 2023 gegen eine
Durchführungsverordnung verstoßen hat, dem droht am 30. 12. 2026 im Regelfall nichts mehr; die Antwort sagt „Es droht“.
Abhilfe: „Sah das Gesetz eine Mindeststrafe vor?“ und in der Antwort: Verjährung (§ 31 VStG) nicht geprüft.

**3. Klasse 2: § 6b bei neu in Anhang IV aufgenommenen Erzeugnissen** (`FGasG/Strafen.lean:30-37, 140-164`)
§ 6b nennt die Erzeugnisse des „Anhang III“ der aufgehobenen Verordnung. Das Modell und die Frage lesen den ganzen neuen
Anhang IV hinein, auch Erzeugnisse, die erst 2024 dazukamen. `Erzeugnis` hat dafür keine Eingabe, anders als § 7
(`neueVoErfasst`). Für ein nur neu gelistetes Erzeugnis liefert `verkaufsverbot` `.verboten`.
Abhilfe: Wertung für diesen Fall oder die Lesart in Docstring und Antwort nennen samt Beispiel.

**4. Klasse 2: Jahrestag als sicheres Ergebnis** (`SprengmG/Besitz.lean:192-195`; `Fragen:49-55`)
Beginn 1. 1. 2027, Ende 1. 1. 2032: sind beide Tage gültig, sind das fünf Jahre und ein Tag. Die Lesart ist genannt, aber
fest verdrahtet, und die Antwort sagt „ist die Frist eingehalten“.
Abhilfe: am Jahrestag `offen`, oder den Satz aus der Antwort streichen (die Frage nach dem 2. 1. 2032 braucht ihn nicht).

**5. Klasse 3: Übersichtszeile ohne „Sprengmittel“** (`fleet/state/work/…-fertig/UEBERSICHT.md`, `site/betraege.md`)
„Besitz ohne Schein ist dagegen gerichtlich strafbar (§ 43)“ steht neben „Sprengmittelgesetz“, das auch Schießmittel regelt.
Unbefugter Besitz von Schießmitteln ist nur Verwaltungsübertretung (§ 44 Abs 1 Z 1: bis 3 600 Euro oder sechs Wochen).
Abhilfe: „Besitz von Sprengmitteln ohne Schein ist, von Ausnahmen abgesehen, gerichtlich strafbar“.

**6. Klasse 3: § 2 Abs 3 ist nicht „ohne Wirkung“** (`Besitz.lean:66`; PRUEFBLATT, Tabelle 1)
Abs 3 nimmt Lager nach MinroG und Munitionslagergesetz sowie Lager und Erzeugungsanlagen nach § 2 Abs 16 GewO aus. Das
betrifft § 44 Abs 1 Z 9 (Lagerung) und allenfalls die Herstellung. Er fehlt in `ausgenommen` und unter „Nicht modelliert“.
Abhilfe: unter „Nicht modelliert“ nennen (in die Tatfragen eingerechnet).

**7. Klasse 3: Lesart „unter 21 mit Schein“ ohne Eingabe und Beispiel** (`Besitz.lean:53-54`; `APneu.md`, Befund)
`GerichtsTat` hat kein Alter; die Aussage „nach § 44 Abs 1a, nicht § 43“ zeigt kein Satz. Abhilfe: als nicht modellierte,
offene Frage formulieren.

**8. Klasse 3: erstes Review passt nicht zum Code** (`reviews/2026-12-30-chemie-sprengmg-fgasg-1.md`, „Erledigung“ 2)
Dort steht „Behoben: `GerichtsTat.unter21` … und `GerichtsTat.ausnahme`“. Beides gibt es nicht (`ausgenommen`,
`besitzAusnahme`, kein Alter). Abhilfe: Nachtrag, dass die Tabelle den früheren Entwurf beschreibt.

## Ohne Fund

§ 5 (sicherer Grund vor offenem), § 24 Abs 2 mit § 4 Abs 1, § 43 Abs 1 und 2 samt Ausnahmen nur für den Besitz, § 44 Abs 1,
1a mit § 22 VStG, § 7 Abs 1 und 2 (Beträge, Wiederholung, Vorrang), Stichtage 2010, 2017, 23. 12. 2020, 11. 3. 2024. Alle
Antworten beginnen mit „Ja“, „Nein“ oder „Das ist offen“. §§ 41, 42 SprengmG und §§ 3, 6, 6a FGasG: keine weitere Wirkung.

## Erledigung

| Fund | Behebung |
|---|---|
| 1 | `frage_tat_vor_2010` fragt nach der Strafe und antwortet „Das ist offen“ |
| 2 | beide Fragen zu § 7 fragen, was das Gesetz vorsah; die Verjährung ist als ungeprüft genannt |
| 3 | Eingabe `inVerbotsliste` ist für erst in Anhang IV aufgenommene Erzeugnisse `.offen`, mit Beispiel und Satz in der Antwort |
| 4 | `befristungEingehalten` liefert am Jahrestag `offen` |
| 5 | Übersichtszeile nennt den Besitz von Sprengmitteln und die Ausnahmen |
| 6 | § 2 Abs 3 unter „Nicht modelliert“ |
| 7 | Lesart mit Beispiel im Modul (§ 43 kein Tatbestand, § 44 Abs 1a) |
| 8 | Nachtrag im früheren Bericht |
