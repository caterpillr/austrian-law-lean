# Review: NÖ Sportgesetz §§ 16 bis 22, 26c, 28 Abs 4 und 5, 30 Abs 2, 30a bis 30h (zweite, unabhängige Prüfung)

Gegenstand: `AustrianLawLean/NOeSportG/{Anerkennung,Befugnisse,Berufsausweis,Fortbetrieb}.lean`, `Fragen/NOeSportG.lean` und die
Übersichtszeilen (Fristen, Altersgrenzen). Maßstab: Gesetzestext (Gesetzesnummer 20000652). Zuerst wurden Fragen und Grenztage aus
dem Text beantwortet, dann mit dem Modell verglichen. Die Funde 1, 2 und 4 sind mit `#eval` in einer Testdatei nachgerechnet.

Klassen: 1 falsches Rechtsergebnis, 2 zu sicher oder fehlende Bedingung, 3 Prüf- oder Testlücke, 4 Prosa.

## Klasse 1

### 1. § 30f Abs 1: `weg` stellt ohne anerkannte Ausbildung aus (Korrektur unvollständig)
`Berufsausweis.weg`. Nur der Zweig `rahmen = ja` liest `ausbildungAnerkannt`. `weg nein nein ja` und `weg nein offen ja` ergeben
`.ausstellen`. Abs 1: Der Ausweis „darf nur“ Personen mit anerkannter Ausbildung im Sinne des § 30a ausgestellt werden; Abs 5 letzter
Satz: sonst ist abzuweisen (`abzuweisen nein … = ja`). Modell sagt also zugleich „ausstellen“ und „abweisen“.
Vorschlag: `ausbildungAnerkannt` vor dem `match` prüfen (nicht `ja` → nie `.ausstellen`), Beispiel `weg nein nein ja = .offen` (oder
eigener Ausgang „abweisen“). Ist gemeint, dass `anerkennung = ja` die anerkannte Ausbildung einschließt, muss das im Docstring stehen
und `weg` in allen Zweigen gleich behandelt werden.

## Klasse 2

### 2. Fristen-Übersicht § 20 Abs 1: „auch nach dem 24.12.“ ist im Modell offen
`site/beitraege/fristen/NOeSportG.md`, `Alltagsfristen/NOeSportG.frei` (`.auchHeiligabend`). Das Modell rechnet mit beiden Regeln
(§ 33 Abs 2 AVG, Art 5 EuFrÜb). Tod 24. 10. 2025: `fortbetriebsanzeigeRechtzeitig` ergibt für den 29. 12. `offen`. Ebenso beim
Karfreitag (Tod 3. 2. 2026, 7. 4.: `offen`). Die Zeile verspricht mehr und könnte zum Fristversäumnis führen. Der Satz
`noe_sport_fortbetrieb_zwei_monate` prüft nur einen Sonntag.
Vorschlag: `frei := .offen`, Zelle „nicht sicher, früher handeln“, Prüfsumme in `verify/beitraege/fristen/NOeSportG.json` neu.

### 3. § 31a (Registerabfrage) fehlt
`Anerkennung.anerkennung` (`unterlagenAbs2`), auch `Fortbetrieb`/§ 17 und der Kopf. § 31a: „Die Vorlage von Urkunden entfällt“, wenn
die Tatsachen durch Einsicht in das Strafregister oder andere Behördenregister festgestellt werden können. Wer etwa den Nachweis der
Vertrauenswürdigkeit deshalb nicht vorlegt, bekommt mit `unterlagenAbs2 = nein` kein `.gestatten`. Das Prüfblatt führt § 31a als
ohne Wirkung; das erste Review hatte die Ausnahme vorgeschlagen, sie steht nirgends.
Vorschlag: Docstring der Eingabe „liegen vor oder die Vorlage entfällt nach § 31a“, § 31a im Kopf (Zitat oder Annahme).

### 4. § 30f Abs 6: zweite Verlängerung ohne zwingende Gründe „offen“
`Berufsausweis.zweiteWirkt`: Bei `zweite > 14` kommt `offen` auch dann, wenn `zwingend = nein` (bis 14 Tage: `nein`). Ohne zwingende
Gründe ist die zweite Verlängerung nach dem Text unzulässig, gleich wie lang. `ausstellungsfristOffen .abs3 ⟨2026,6,1⟩ ⟨2026,7,20⟩
⟨14,28,ja,nein⟩` ergibt `offen`, obwohl die Frist wie bei `⟨14,14,ja,nein⟩` am 15. 7. endet (Feststehend schlägt offen).
Vorschlag: `zwingend = nein` vor der Längenprüfung → `nein`; Beispiel dazu. (Wer auch hier die Wirksamkeit einer rechtswidrigen
Verlängerung offen halten will, muss das für 14 Tage ebenso tun.)

## Klasse 3

### 5. Prüfblatt: „ohne Wirkung“ bei Stellen mit Rechtsfolge
§ 14 Abs 3 und 4 sind Informationspflichten (Abs 4: Schischule aus anderem Gebiet vor Aufnahme des Unterrichts); richtig „nicht
modelliert“, auch unter `## Nicht modelliert` (dort ist § 14 nur als Begriff genannt). § 31a siehe Fund 3. § 26a nachgelesen:
allgemeine Sorgfaltsregel, keine Beanstandung.

## Klasse 4

6. `site/beitraege/altersgrenzen/NOeSportG.md` (Radhelm): „außerhalb von Haus- und Wohngärten“; § 26c sagt nur „Hausgärten“.
7. Fristen-Zeile: „erbberechtigte Angehörige“ ist weiter als § 20 Abs 1 (Ehegatte, eingetragener Partner, Kinder, Wahlkinder).
8. `Anerkennung`, `## Spannungen`: Die Richtlinie weicht auch beim „oder“ ab. Ist nur der Beruf oder nur die Ausbildung reglementiert,
   entfällt nach dem zitierten Richtlinientext die Erfahrung; `bergfuehrerAuswaerts … true true false ja 0` ergibt `nein`. Unter
   „Modell“ steht nur der 18-Monate-Fall; der zweite Unterschied gehört dazu.
9. `Fortbetrieb`, „Geltungsbeginn“: „Für Ereignisse davor gibt das Modell `offen` bzw. `none`“ gilt nicht für `entziehungsgrund`,
   `stellvertreterNoetig`, `fortbetriebsberechtigt`, `gfEnden` (ohne Datum). Satz einschränken.
10. `Berufsausweis.bestaetigungsfristOffen`: Docstring nennt nicht, dass § 30e Abs 2 nur Anträge nach § 30g Abs 2 und § 30h Abs 1
    betrifft, nicht den Niederlassungsausweis (§ 30f).

## Geprüft ohne Fund

Drei Monate (§§ 17, 30a), sechs und zwei Wochen (§§ 17, 18), Vertreter und zwei Jahre (§ 19), Anzeige bis 4. 5. 2026, Stellvertreter,
Saisongrenze (auch Tod am 1. 12.), Geschäftsführer Juni bis September, Mai/Oktober, freier Tag, § 21 Abs 2, § 16 Abs 2, § 22 Abs 4,
§ 30 Abs 2, `helmRad` samt Geburtstag und Vortag, § 28 Abs 4 und 5 nach dem Wortlaut, Fiktion vor und nach Fristablauf, Fristen der
§§ 30g und 30h, Antworten der Fragen (je nach ihrem Datum). Altersgrenze `noe_sport_radhelm_alter` passt zur Zeile.

Rechtsprechung: Abfrage „SportG NÖ 1997“ (VwGH) wiederholt: 0 Treffer in den Rechtssätzen, wie im Prüfblatt. Kein ganzer Build, kein
Gate.

## Erledigung

| Fund | Erledigung |
| --- | --- |
| 1 | Behoben: `weg` prüft zuerst die Voraussetzung des Abs 1 (fehlt: neuer Ausgang `abweisen`, offen: `offen`); Lesart zu ‚anerkannte Ausbildung‘ im Docstring; Satz `ohne_ausbildung_abweisen`. |
| 2 | Behoben: Frist in der Übersicht als offen (‚nicht sicher, früher handeln‘), Prüfsumme neu. |
| 3 | Behoben: § 31a als Annahme im Kopf der Anerkennung und an den Eingaben; in `Fortbetrieb` unter ‚Nicht modelliert‘. |
| 4 | Behoben: ohne zwingende Gründe wirkt die zweite Verlängerung nie; Beispiel ergänzt. |
| 5 | Behoben: Prüfblatt berichtigt, § 14 Abs 3 und 4 unter ‚Nicht modelliert‘. |
| 6 | Behoben: ‚Hausgärten‘. |
| 7 | Behoben: Berechtigte wie in § 20 Abs 1 genannt. |
| 8 | Behoben: zweiter Unterschied unter ‚Spannungen‘ und in der Befundzeile. |
| 9 | Behoben: Satz zum Geltungsbeginn eingeschränkt. |
| 10 | Behoben: Docstring ergänzt. |
