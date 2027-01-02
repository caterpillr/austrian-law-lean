# Review: Aufsichtsorgane, Kurse und Bestellung (Steiermark, Oberösterreich)

Semantische Gegenprüfung vom 2. Januar 2027. Geprüft: `StmkFischKursV/Kurs`, `StmkJagdKursV/Kurs`, `OoNaturwacheV/Eignung`,
`Fragen/AufsichtsorganeKurse` und die Zeile des Pakets in `site/beitraege/befunde/APneu.md`. Zuerst wurden die Fragen allein aus
den Normtexten beantwortet, dann mit dem Modell verglichen. Zusätzlich gelesen: Oö. NSchG 2001 §§ 54, 55 (`LOO40002292`,
`LOO40026333`), Stmk. Fischereigesetz 2000 § 8 (`LST40016582` bis 31. Mai 2025, danach `LST40033158`), Stmk. Jagdgesetz 1986 § 34
(`LST40032039`). Keine Lean-Läufe.

Bestätigt: Höchstbeträge 140/80 und 160/100 Euro und ihr Stichtag, 16 von 20 Fragen (deckt sich mit „mindestens 80 %“ in § 8 Abs 2
Z 2 Fischereigesetz, neue Fassung), Mindestdauern, 80 Euro beim Jagdkurs, die Fünfjahresgrenze, das Alter 21 und die Antworten der
Fragen zu Beitrag, Test, Wiederholung, Geltung, Staatsbürgerschaft und Alter. Zitate von § 8 und § 5 stimmen.
Rechtsprechung: Abfragen zu „Oö. Natur- und Landschaftsschutzgesetz 2001 § 54“ (VwGH, Rechtssätze) und zum Titel der
Naturwacheverordnung (LVwG) ergaben je 0 Treffer.

## Klasse 1

**1. `OoNaturwacheV.Eignung.bestellbar`: Ausschluss wegen Verurteilung fehlt.** § 54 Abs 4 Oö. NSchG 2001: „Von der Bestellung als
Naturwacheorgan ist ausgeschlossen, wer wegen eines Verbrechens oder wegen eines aus Gewinnsucht begangenen oder gegen die
öffentliche Sittlichkeit verstoßenden Vergehens rechtskräftig verurteilt wurde.“ Das Modell gibt für eine wegen eines Verbrechens
rechtskräftig verurteilte Person mit Staatsbürgerschaft, Alter und vier `ja` das Ergebnis `some ja` unter dem Namen `bestellbar`.
Der Docstring begrenzt `ja` zwar auf § 1 Abs 1 der Verordnung, Name, Überschrift und die Frage `frage_ooe_pruefung_offen`
(„Können Sie bestellt werden?“) tun das nicht.
Vorschlag: Eingabe für die Verurteilung nach Abs 4 (Tatsache, `true` ergibt `nein`), Satz und Beispiel dazu, § 54 Abs 3 und 4 im
Kopf zitieren.

## Klasse 2

**2. OÖ §§ 2 und 3 haben Rechtsfolgen.** Kopf („ohne Rechtsfolge für die Bestellung“, „Muster und Vordruck“) und die Marken
`@nicht-modelliert 20000207/p2`, `p3` stellen sie als bloße Muster dar. § 2 verlangt, den Dienstausweis bei Ausübung des Dienstes
mitzuführen und auf Verlangen vorzuweisen, § 3, das Abzeichen deutlich sichtbar an der linken Brustseite zu tragen (ähnlich § 54
Abs 2 NSchG). Das sind Pflichten. Vorschlag: modellieren oder die Begründung berichtigen („Pflichten im Dienst, nicht
modelliert“); nur die Anlagen sind Muster.

**3. OÖ-Kopf gibt das Gesetz falsch wieder.** „wer bestellt wird“ hängt an § 54 Abs 6 dieses Gesetzes (nicht gelesen)“. Wer
bestellt werden darf, regeln § 54 Abs 3 und 4; Abs 6 enthält die Evidenz und die Verordnungsermächtigung.

**4. „Vor dem Inkrafttreten kein Ergebnis“ stimmt nicht für alle Funktionen.** Fischerei: `dauerZulaessig`, `teilnahmeZulaessig`,
`rueckerstattungCent`, `wiederholungOhneKurs`; Jagd: `dauerZulaessig`, `zahlungRechtzeitig` haben keinen Stichtag. Besonders
`wiederholungOhneKurs`: Der Docstring sagt „gilt nur für Tests ab dem 1. Juni 2025“, die Funktion gibt aber für
`⟨2020,1,1⟩ ⟨2020,2,1⟩ 0` `ja`, während `testErgebnis` für denselben Tag `none` liefert (damals gab es keinen Test). Vorschlag:
`Option Wertung` mit `none` vor `novelle2025`; in den Köpfen den Satz auf die Funktionen beschränken, die prüfen.

**5. Beträge des Fortbildungskurses sind nicht bewiesen.** Der Befund „um 20 Euro … bzw. 20 Euro (Fortbildungskurs)
(`stmkfischkursv_kostenbeitrag_stichtag`)“ und die Zeile in `APneu.md` („100 Euro“, vorher „80“) nennen Zahlen, zu denen kein Satz existiert: Der
genannte Satz prüft nur den Aufseherkurs (für die Fortbildung nur `none` vor 2014). Eine Änderung von 10000 oder 8000 bricht
nichts. Vorschlag: beide Werte in den Satz aufnehmen.

**6. Kommentar zur Tageszählung ist falsch.** In `wiederholungOhneKurs` steht zweimal „`Datum.toTag` zählt ab 2000“. Die Zählung
beginnt am 1. Jänner 1600 (`Grundlagen/Datum.lean`). Streichen.

**7. Aussage über ungelesene Verordnungen.** Fischerei-Kopf: 20001885 und 20001884 „nicht gelesen. Sie ändern die Regeln dieser
Verordnung nicht.“ Das zweite ist ohne Lesen nicht belegt. Lesen oder den Satz streichen.

## Klasse 3

**8. `imSinneDerVerordnung`, bestellte Organe.** Der Docstring sagt, der Satzbau beziehe die Fünfjahresbedingung „eindeutig“ auf
zu bestellende Organe und für bestellte sei der Bezug „offen“. Beides zugleich geht nicht: Bezieht sie sich nur auf zu bestellende,
sind bestellte ohne Bedingung erfasst (`ja`). Dafür spricht auch § 34 Abs 11 Jagdgesetz: Jedes bestellte Organ muss alle fünf Jahre
einen Weiterbildungskurs nachweisen, unabhängig vom Alter der Prüfung. Vorschlag: `ja` für bestellte, oder `offen` mit
verständlicher Begründung und Hinweis auf Abs 11.

**9. Elterngesetze als „nicht gelesen“.** Fischereigesetz § 8 Abs 2 (Test, 80 %, Wiederholung binnen zwei Monaten) und Abs 3
(Bestellung erlischt ohne Fortbildungsnachweis alle fünf Jahre) gehören in den Kopf; ebenso Oö. NSchG § 54 (Fund 1). § 34 Abs 11
Jagdgesetz im Jagd-Kopf nennen.

**10. § 6 Abs 1 Fischerei** („Für die Anmeldung gilt § 2 sinngemäß“) ist ein Verweis mit Folge (Einladung zwei Wochen vor
Kursbeginn, Identitätsnachweis auch bei der Fortbildung), nicht „ohne Rechtsfolge“. Die Einladungsfrist des § 2 Abs 1 ist für die
geltende Fassung modellierbar.

**11. `wiederholungOhneKurs` bei `wieder ≤ negativ`** ergibt `ja`: Eine Wiederholung vor dem negativen Test gibt es nicht.

## Klasse 4

**12.** Fischerei-Kopf: „Kurse, deren Teilnahme oder Test nach diesem Tag liegt“; das Modell und § 9a Abs 3 schließen den 1. Juni
2025 ein („ab diesem Tag“). „Um 20 Euro (Aufseherkurs) bzw. 20 Euro (Fortbildungskurs)“ kürzer: „um je 20 Euro“.

## Erledigung

| Fund | Erledigung |
|---|---|
| 1, § 54 Abs 4 Oö. NSchG | Eingabe `ausgeschlossen` mit Satz und Beispiel; Zitat und Norm eingetragen. |
| 2 und 3, §§ 2 und 3, § 54 | Begründung berichtigt, Verweis auf § 54 Abs 3 und 4. |
| 4 und 11, Geltungsbeginn, Wiederholung | Köpfe nennen, welche Funktionen ein Datum prüfen; `wiederholungOhneKurs` gibt vor dem 1. Juni 2025 und vor dem Test `none`. |
| 5, Fortbildungsbeträge | In `stmkfischkursv_kostenbeitrag_stichtag` aufgenommen. |
| 6, 7, 12 | Kommentare berichtigt. |
| 8 | Lesart als solche bezeichnet; die Antwort für bestellte Organe bleibt `offen` (vorsichtige Richtung). |
| 9 und 10 | Nebengesetze als nicht modelliert bezeichnet; § 6 Abs 1 bleibt als Verweis unter „Nicht modelliert“. |
