import AustrianLawLean.BgldGlBG.Entschaedigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Burgenländisches Gleichbehandlungsgesetz: beruflicher Aufstieg, Gleichbehandlungskommission, Anträge von Beamtinnen und Beamten, Entgeltauskunft

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer 20001598). Quellen (RIS, Landesnormen, CC BY 4.0): § 14
(LBG40029664), § 15 (LBG40029665), § 26 (LBG40029676), § 27 (LBG40029677), § 32 (LBG40029682), § 50 (LBG40029700), § 67 (LBG40029717).

## Geltungsbeginn

Das Gesetz gilt seit 1. 10. 2026 (§ 68 Abs 1). Funktionen mit dem Datum des Vorfalls ergeben davor `none`; das Bgld. L-GBG und das Bgld. ADG sind nicht
modelliert, ebenso die Übergangsbestimmungen des § 67 für laufende Verfahren (modelliert ist nur § 67 Abs 9, erstes Berichtsjahr).

Die Fristenunterbrechungen des Frühjahrs 2020 (COVID-19) spielen keine Rolle: Das Gesetz gilt erst ab dem 1. 10. 2026.

**Fristende am freien Tag:** Für den Antrag an die Kommission ordnet § 52 Abs 1 die §§ 32 und 33 AVG an: Das Ende rückt nach
§ 33 Abs 2 AVG (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember), und die Tage des Postlaufs zählen nicht (§ 33 Abs 3);
der Tag `antrag` ist der danach maßgebende Tag. Für die übrigen Anträge und Klagen ist offen zwischen § 33 Abs 2 AVG und Art 5
EuFrÜb gerechnet (`rechtzeitigAvgOderArt5`, Annahme). Für Höchstfristen, die Dienstgeber, Kommission oder Organe binden, ist
es eine offene Lesart, ob sie sich verschieben: zwischen rechnerischem und verschobenem Ende `offen`
(`rechtzeitigMitOderOhneVerschiebung`).

## Anwendungsbereich (Annahme)

Für Bedienstete, deren Dienstrecht nach Art. 14 Abs 2 oder Art. 14a Abs 3 lit. b B-VG der Bund regelt (Landeslehrpersonen),
gilt nach § 2 Abs 2 nur das 4. Hauptstück ohne die §§ 49 Z 1 bis 4, 50, 52, 54, 55, 57 und 58: Die Funktionen dieses Moduls sind
auf sie nicht anzuwenden.

Funktionen ohne Datum des Vorfalls prüfen den Geltungsbeginn nicht; sie gelten nur für Vorgänge ab dem 1. 10. 2026.

## Befunde

* **Keine Anfangszeit bei Belästigung (§ 50 Abs 4).** Der Antrag wegen Belästigung ist „binnen drei Jahren zulässig“, ab wann,
  sagt der Satz nicht (der erste Satz nennt für die übrigen Fälle die Kenntnis, § 32 Abs 5 und 9 nennen die Beendigung). Das
  Modell antwortet `ja`, wenn die drei Jahre ab dem ersten Tag der Belästigung noch laufen, `nein` nur, wenn sie auch ab der
  Kenntnis und ab dem Ende der Belästigung abgelaufen sind, dazwischen und bei andauernder Belästigung `offen`.
* **Hemmung.** Schlichtungsverfahren, Prüfungsantrag bei der oder dem Gleichbehandlungsbeauftragten und die Befassung einer
  Kontaktperson hemmen die Fristen des § 50 Abs 4. Die Länge rechnet das Modell nicht: Ein Antrag nach Fristende ist dann `offen`.
* **Entgeltbericht: Für Gemeinden ab 250 Bediensteten fehlt der Rhythmus nach 2026.** § 67 Abs 9 Z 1 verlangt den Bericht ab 150
  Bediensteten erstmals für 2026; § 15 Abs 3 nennt Gemeinden mit 150 bis 249 und
  100 bis 149 und nimmt die unter 100 aus; für größere verweist er nicht, Abs 2 nennt nur die Bedienstetenzahl des Landes. Das
  Modell sagt dort `nichtGenannt`, nicht ‚kein Bericht‘.

## Rechtsprechung

Keine Rechtssätze gefunden: VwGH (Norm ‚Bgld GADG‘) und OGH (Suchworte) ohne Treffer (30. 12. 2026).

## Spannungen

Keine bekannt.

## Nicht modelliert

* Das Verfahren der Kommission (§§ 48, 51, 52) und die Kontaktpersonen. Für die Gutachtensfrist der Kommission (§ 50 Abs 7,
  `gutachtenEndeBgld`) nennt das Gesetz keine Rechtsfolge eines Versäumnisses.
* Die Länge der Hemmung nach § 32 Abs 11 und § 50 Abs 4.
* Die Frauenförderung (§§ 18, 19), die Entgeltbewertung (§ 16) und die statistischen Erhebungen (§ 17).
* Ob eine Auskunft in angemessener Frist kommt und ob Entgeltunterschiede gerechtfertigt sind: Wertungen.
-/

-- Modultabelle: §§ 14, 15, 26, 27, 32 Abs 2 und 6 bis 9, 50, 67 Abs 9 Bgld. GADG | `aufstiegErsatzBgld`, `antragKommissionBgld`, `beamtenRechtzeitigBgld`, `berichtPflichtBgld`

namespace AustrianLawLean.BgldGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-!
@nicht-modelliert 20001598/p14/abs1: Gegenstand der Auskunft und Weg über die Vertretung; keine Frist.
@nicht-modelliert 20001598/p14/abs2/satz2: barrierefreie Form.
@nicht-modelliert 20001598/p14/abs2/satz3: Recht auf Klarstellung; die Frist steht in Satz 4.
@nicht-modelliert 20001598/p14/abs3: jährliche Information durch den Dienstgeber, ohne Frist.
@nicht-modelliert 20001598/p14/abs4: Verbot, die Offenlegung des eigenen Entgelts zu hindern; keine Frist oder Zahl.
@nicht-modelliert 20001598/p15/abs1: Inhalt des Berichts (Kennzahlen).
@nicht-modelliert 20001598/p15/abs2/satz2: Stellungnahme der Vertretung vor Fertigstellung.
@nicht-modelliert 20001598/p15/abs4: Weitergabe der Angaben nach Z 7, ohne Frist.
@nicht-modelliert 20001598/p15/abs5/satz1: Wer Klarstellungen verlangen darf; Frist in Satz 2.
@nicht-modelliert 20001598/p26/abs1: Tatbestand und Umfang des Ersatzes, Eingabe `Aufstiegsfall`.
@nicht-modelliert 20001598/p27/abs1: Tatbestand und Umfang des Ersatzes, Eingabe `Aufstiegsfall`.
@nicht-modelliert 20001598/p32/abs1: Frist der Bewerberinnen (sechs Monate), Dauer in `BgldGlBG.fristFuer`.
@nicht-modelliert 20001598/p32/abs3: Verjährung nach § 1486 ABGB, Dauer in `BgldGlBG.fristFuer`.
@nicht-modelliert 20001598/p32/abs4: Kündigung Vertragsbediensteter (14 Tage, sechs Monate), Dauer in `BgldGlBG.fristFuer`, Fristende nicht gerechnet.
@nicht-modelliert 20001598/p32/abs5: Belästigung Vertragsbediensteter (drei Jahre), Dauer in `BgldGlBG.fristFuer`, Fristende nicht gerechnet.
@nicht-modelliert 20001598/p32/abs10: Zuständigkeit der Dienstbehörde (DVG).
@nicht-modelliert 20001598/p50/abs1: Gegenstände des Gutachtens, Eingabe `Gegenstand`.
@nicht-modelliert 20001598/p50/abs2: Antragsberechtigte.
@nicht-modelliert 20001598/p50/abs3: Zustimmung bei Antrag der oder des Beauftragten für eine einzelne Person.
@nicht-modelliert 20001598/p50/abs5: Vertretung im Verfahren.
@nicht-modelliert 20001598/p50/abs6: Benachrichtigung binnen zwei Wochen durch die Vorsitzende, Behördenfrist ohne Folge für Antragstellende.
@nicht-modelliert 20001598/p50/abs8: Vorschlag und Aufforderung der Kommission, Verfahren.
@nicht-modelliert 20001598/p67/abs1: Kontaktpersonen (drei Monate für die Bestellung), Organisationsrecht.
@nicht-modelliert 20001598/p67/abs2: Fortführung der Kommission und anhängiger Verfahren.
@nicht-modelliert 20001598/p67/abs3: Bestellung der Kommissionsmitglieder.
@nicht-modelliert 20001598/p67/abs4: Ende der Antidiskriminierungskommission, Überleitung.
@nicht-modelliert 20001598/p67/abs5: Überleitung der Beauftragten.
@nicht-modelliert 20001598/p67/abs6: Überleitung der Beauftragten KRAGES.
@nicht-modelliert 20001598/p67/abs7: Bestellung der oder des Beauftragten.
@nicht-modelliert 20001598/p67/abs8: Einrichtung der Gleichbehandlungsstelle.
@nicht-modelliert 20001598/p67/abs10: statistische Erhebungen (§ 17), nicht modelliert.
@nicht-modelliert 20001598/p67/abs11: altes Recht für Aufnahmen mit früherer Ausschreibung; nicht modelliert.
-/

/-! ## Beruflicher Aufstieg (§§ 26 und 27) -/

/-- Der Fall des § 26 Abs 2 oder § 27 Abs 2 (Tatfrage). -/
inductive Aufstiegsfall where
  /-- Z 1: bei diskriminierungsfreier Auswahl wäre die Person aufgestiegen oder betraut worden. -/
  | waereAufgestiegen
  /-- Z 2: im Verfahren diskriminiert, aber wegen besserer Eignung auch sonst nicht zum Zug gekommen. -/
  | bessereEignungAnderer
  /-- Weder Z 1 noch Z 2. -/
  | keinerDerBeiden
  deriving DecidableEq, Repr

/-- § 26 Abs 2 und § 27 Abs 2 in Cent: die Differenz zum Monatsentgelt oder -bezug nach dem Aufstieg, mal drei. `none`: der
erreichbare Betrag liegt unter dem tatsächlichen.
@key 20001598/p26/abs2
@key 20001598/p27/abs2 -/
def aufstiegErsatzBgld (fall : Aufstiegsfall) (erreichbar tatsaechlich : Nat) : Option Ersatz :=
  if erreichbar < tatsaechlich then none
  else some (match fall with
    | .waereAufgestiegen => .mindestens (3 * (erreichbar - tatsaechlich))
    | .bessereEignungAnderer => .hoechstens (3 * (erreichbar - tatsaechlich))
    | .keinerDerBeiden => .nachAllgemeinem)

example : aufstiegErsatzBgld .waereAufgestiegen 450000 400000 = some (.mindestens 150000) := by decide
example : aufstiegErsatzBgld .bessereEignungAnderer 450000 400000 = some (.hoechstens 150000) := by decide
example : aufstiegErsatzBgld .keinerDerBeiden 450000 400000 = some .nachAllgemeinem := by decide
example : aufstiegErsatzBgld .waereAufgestiegen 400000 400001 = none := by decide

/-! ## Antrag an die Gleichbehandlungskommission (§ 50) -/

/-- § 50 Abs 4: Art des Antrags. `gebot`: Diskriminierung, Frauenförderungsgebot, Förderungsgebot für Menschen mit Behinderungen;
`belaestigung`: Belästigung oder sexuelle Belästigung nach § 10. -/
inductive Gegenstand where
  | gebot
  /-- `ende`: der letzte Tag der Belästigung; `none`: sie dauert noch an. -/
  | belaestigung (ende : Option Datum)
  deriving DecidableEq, Repr

/-- Die Antwort ohne Hemmung. Für die Belästigung nennt § 50 Abs 4 keinen Beginn: `ja`, wenn die drei Jahre schon ab dem ersten Tag
der Belästigung laufen; `nein` nur, wenn sie auch ab der Kenntnis und ab dem Ende der Belästigung abgelaufen sind; sonst
`offen` (bei andauernder Belästigung nie `nein`). -/
def antragOhneHemmungBgld (g : Gegenstand) (vorfall kenntnis antrag : Datum) : Wertung :=
  match g with
  | .gebot => Wertung.ofBool (Datum.le antrag (fristendeAvg33 (Datum.plusMonate kenntnis 6)))
  | .belaestigung ende =>
    if Datum.le antrag (fristendeAvg33 (Datum.plusJahre vorfall 3)) then .ja
    else match ende with
      | some e =>
        if Datum.le antrag (fristendeAvg33 (Datum.plusJahre kenntnis 3))
            || Datum.le antrag (fristendeAvg33 (Datum.plusJahre e 3)) then .offen
        else .nein
      | none => .offen

/-- § 50 Abs 4: Ist der Antrag am Tag `antrag` zulässig, was die Frist betrifft? `hemmung`: Wurde ein Schlichtungsverfahren
oder eine Prüfung beantragt oder eine Kontaktperson befasst? `vorfall` ist der (erste) Tag der Verletzung. `none`: Vorfall vor
dem 1. 10. 2026, Kenntnis oder Ende der Belästigung vor dem Vorfall. `nein` betrifft nur den Antrag an die Kommission; andere
Ansprüche (etwa nach dem ABGB gegen die belästigende Person) prüft das Modul nicht.
@key 20001598/p50/abs4 -/
def antragKommissionBgld (g : Gegenstand) (vorfall kenntnis antrag : Datum) (hemmung : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginn vorfall || !Datum.le vorfall kenntnis
      || (match g with | .belaestigung (some e) => !Datum.le vorfall e | _ => false) then none
  else some (match antragOhneHemmungBgld g vorfall kenntnis antrag, hemmung with
    | .nein, .nein => .nein
    | .nein, _ => .offen
    | w, _ => w)

/-- Kenntnis am 5. 10. 2026: sechs Monate bis Montag, 5. 4. 2027. -/
example : antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 5⟩ .nein = some .ja := by decide +kernel
example : antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 6⟩ .nein = some .nein := by decide +kernel
example : antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 6⟩ .offen = some .offen := by decide +kernel
/-- Belästigung am 5. 10. 2026, Kenntnis erst am 5. 1. 2027: nach dem 5. 10. 2029 offen, nach dem 5. 1. 2030 zu spät. -/
example : antragKommissionBgld (.belaestigung (some ⟨2026, 10, 5⟩)) ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2029, 10, 5⟩ .nein =
    some .ja := by decide +kernel
example : antragKommissionBgld (.belaestigung (some ⟨2026, 10, 5⟩)) ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2029, 11, 5⟩ .nein =
    some .offen := by decide +kernel
example : antragKommissionBgld (.belaestigung (some ⟨2026, 10, 5⟩)) ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2030, 1, 8⟩ .nein =
    some .nein := by decide +kernel
/-- Ende der Belästigung erst 2028: am 8. 1. 2030 offen. Andauernd: auch 2035 offen. -/
example : antragKommissionBgld (.belaestigung (some ⟨2028, 1, 5⟩)) ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2030, 1, 8⟩ .nein =
    some .offen := by decide +kernel
example : antragKommissionBgld (.belaestigung none) ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2035, 1, 8⟩ .nein = some .offen := by
  decide +kernel
example : antragKommissionBgld (.belaestigung (some ⟨2026, 10, 4⟩)) ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2027, 2, 1⟩ .nein = none := by
  decide
example : antragKommissionBgld .gebot ⟨2026, 9, 30⟩ ⟨2026, 10, 5⟩ ⟨2026, 11, 5⟩ .nein = none := by decide

/-- § 50 Abs 7: Das Gutachten ist innerhalb von sechs Monaten ab Einlangen des Antrags zu erstatten.
@key 20001598/p50/abs7 -/
def gutachtenEndeBgld (einlangen : Datum) : Datum := Datum.plusMonate einlangen 6

example : gutachtenEndeBgld ⟨2027, 8, 31⟩ = ⟨2028, 2, 29⟩ := by decide

/-- § 50 Abs 9: Kommt ein Organ einer Gemeinde oder eines Gemeindeverbandes den Vorschlägen nicht innerhalb von zwei Monaten
nach, ist dies dem Gemeinderat zu berichten. `befolgt`: vollständig nachgekommen. Ohne Gemeindeorgan gibt das Gesetz keine
Berichtspflicht an dieser Stelle (`nichtGeregelt`). -/
inductive Gemeinderatsbericht where
  | berichten
  | nochNicht
  | nein
  | offen
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 50 Abs 9 am Tag `heute`. `befolgt`: **innerhalb der zwei Monate** nachgekommen. Die zwei Monate zählen ab dem Tag des
Vorschlags (Lesart, der Text nennt den Beginn nicht).
@key 20001598/p50/abs9 -/
def gemeinderatsberichtBgld (gemeindeOrgan : Bool) (vorschlag heute : Datum) (befolgt : Wertung) : Gemeinderatsbericht :=
  if !gemeindeOrgan then .nichtGeregelt
  else match befolgt with
    | .ja => .nein
    | w =>
      match rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vorschlag 2) heute with
      | .ja => .nochNicht
      | .nein => if w == .nein then .berichten else .offen
      | .offen => .offen

example : gemeinderatsberichtBgld true ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ .nein = .nochNicht := by decide +kernel
example : gemeinderatsberichtBgld true ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ .nein = .berichten := by decide +kernel
example : gemeinderatsberichtBgld true ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ .ja = .nein := by decide
example : gemeinderatsberichtBgld false ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ .nein = .nichtGeregelt := by decide

/-! ## Anträge von Beamtinnen und Beamten (§ 32 Abs 6 bis 9) -/

/-- Die Ansprüche des § 32 Abs 6 bis 9. -/
inductive BeamtenAnspruch where
  /-- Abs 6: §§ 23, 24, 25, 28 (Entgelt, Sozialleistungen, Ausbildung, Arbeitsbedingungen). -/
  | arbeitsbedingungen
  /-- Abs 7: § 27 (beruflicher Aufstieg). -/
  | aufstieg
  /-- Abs 8: Rechtsunwirksamkeit der Kündigung einer provisorischen Beamtin oder eines provisorischen Beamten. -/
  | kuendigungProvisorisch
  /-- Abs 9: (sexuelle) Belästigung (§ 30). -/
  | belaestigung
  deriving DecidableEq, Repr

/-- Letzter rechnerischer Tag ab `beginn`. `none`: das Gesetz nennt für die Frist keinen Beginn (Abs 6). -/
def beamtenEndeBgld : BeamtenAnspruch → Datum → Option Datum
  | .arbeitsbedingungen, _ => none
  | .aufstieg, beginn => some (Datum.plusMonate beginn 6)
  | .kuendigungProvisorisch, beginn => some (Datum.plusTage beginn 14)
  | .belaestigung, beginn => some (Datum.plusJahre beginn 3)

/-- `beginn` ist bei der Belästigung ihr Ende; dauert sie an, der Tag des Antrags. `nein` betrifft nur die Ansprüche nach diesem
Gesetz; andere Ansprüche prüft das Modul nicht.
@key 20001598/p32/abs6
@key 20001598/p32/abs7
@key 20001598/p32/abs8
@key 20001598/p32/abs9
@key 20001598/p32/abs11
`hemmung` nach § 32 Abs 11 (Schlichtungsverfahren oder Prüfungsantrag); steht sie nicht fest auf `nein`, bleibt ein Antrag nach
Fristende offen. Ohne genannten Beginn (Abs 6) `ja`, solange drei Jahre ab dem Vorfall laufen, danach `offen`. `none` auch, wenn die Frist einen Beginn hat und `beginn` vor dem Vorfall liegt (unmögliche Eingabe). -/
def beamtenRechtzeitigBgld (a : BeamtenAnspruch) (vorfall beginn antrag : Datum) (hemmung : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginn vorfall || ((beamtenEndeBgld a beginn).isSome && !Datum.le vorfall beginn) then none
  else some (match beamtenEndeBgld a beginn with
    | none =>
      match rechtzeitigAvgOderArt5 (Datum.plusJahre vorfall 3) antrag with
      | .ja => .ja
      | _ => .offen
    | some ende =>
      match rechtzeitigAvgOderArt5 ende antrag, hemmung with
      | .nein, .nein => .nein
      | .nein, _ => .offen
      | w, _ => w)

example : beamtenRechtzeitigBgld .aufstieg ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 5⟩ .nein = some .ja := by decide +kernel
example : beamtenRechtzeitigBgld .aufstieg ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 6⟩ .nein = some .nein := by
  decide +kernel
example : beamtenRechtzeitigBgld .kuendigungProvisorisch ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 16⟩ .nein = some .nein := by
  decide +kernel
example : beamtenRechtzeitigBgld .arbeitsbedingungen ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2035, 1, 1⟩ .nein = some .offen := by
  decide
example : beamtenRechtzeitigBgld .belaestigung ⟨2026, 9, 30⟩ ⟨2026, 9, 30⟩ ⟨2026, 10, 5⟩ .nein = none := by decide

/-- § 32 Abs 2: Vertraglich Bedienstete klagen den Ersatz für den nicht erreichten Aufstieg binnen sechs Monaten ab Ablauf des
Tages der Kenntnis bei Gericht ein; Hemmung nach Abs 11. Dauer und Beginn wie beim Antrag nach Abs 7.
@key 20001598/p32/abs2 -/
def vertragAufstiegRechtzeitigBgld (vorfall kenntnis klage : Datum) (hemmung : Wertung) : Option Wertung :=
  beamtenRechtzeitigBgld .aufstieg vorfall kenntnis klage hemmung

example : vertragAufstiegRechtzeitigBgld ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 5⟩ .nein = some .ja := by decide +kernel
example : vertragAufstiegRechtzeitigBgld ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 6⟩ .nein = some .nein := by decide +kernel
example : vertragAufstiegRechtzeitigBgld ⟨2026, 9, 30⟩ ⟨2026, 10, 5⟩ ⟨2026, 11, 5⟩ .nein = none := by decide

/-! ## Entgeltauskunft (§ 14) und Entgeltbericht (§ 15) -/

/-- @key 20001598/p14/abs2/satz1
@key 20001598/p14/abs2/satz4
§ 14 Abs 2: Auskunft „innerhalb einer angemessenen Frist und auf jeden Fall innerhalb von zwei Monaten ab dem Tag, an dem der
Antrag gestellt wird“; eine Klarstellung „binnen angemessener Frist, längstens binnen zwei Monaten“. Dieselbe Grenze für beide. -/
def auskunftRechtzeitigBgld (verlangt antwort : Datum) (angemessen : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginn verlangt then none
  else some (Wertung.und (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate verlangt 2) antwort) angemessen)

example : auskunftRechtzeitigBgld ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ .ja = some .ja := by decide +kernel
example : auskunftRechtzeitigBgld ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ .ja = some .nein := by decide +kernel
example : auskunftRechtzeitigBgld ⟨2027, 1, 4⟩ ⟨2027, 2, 1⟩ .offen = some .offen := by decide +kernel
example : auskunftRechtzeitigBgld ⟨2026, 9, 30⟩ ⟨2026, 10, 5⟩ .ja = none := by decide

/-- Wer berichtet: das Land Burgenland oder eine Gemeinde beziehungsweise ein Gemeindeverband. -/
inductive Traeger where
  | land
  | gemeinde (bedienstete : Nat)
  deriving DecidableEq, Repr

/-- § 15: `faellig`: bis zu diesem Tag an die Überwachungsstelle. `freiwillig`: keine Pflicht, der Bericht darf übermittelt werden
(unter 100 Bediensteten). `nichtGenannt`: der Text sagt zu diesem Fall nichts Klares. `keiner`: Jahr ohne Berichtspflicht. -/
inductive Bericht where
  | faellig (bis : Datum)
  | freiwillig
  | keiner
  | nichtGenannt
  deriving DecidableEq, Repr

/-- @key 20001598/p15/abs2/satz1
@key 20001598/p15/abs3
@key 20001598/p67/abs9
§ 15 Abs 2 und 3, § 67 Abs 9. Land: jedes Kalenderjahr, erstmals 2026. 150 bis 249: 2026, 2029, 2032 …; 100 bis 149: 2030,
2033 …; unter 100 frei. Gemeinden ab 250: erstmals 2026 (§ 67 Abs 9 Z 1), für spätere Jahre nennt § 15 Abs 3 sie nicht. -/
def berichtPflichtBgld (t : Traeger) (jahr : Nat) : Bericht :=
  if jahr < 2026 then .keiner
  else match t with
    | .land => .faellig ⟨jahr + 1, 6, 7⟩
    | .gemeinde n =>
      if n < 100 then .freiwillig
      else if 250 ≤ n then (if jahr == 2026 then .faellig ⟨2027, 6, 7⟩ else .nichtGenannt)
      else if 150 ≤ n then
        if (jahr - 2026) % 3 == 0 then .faellig ⟨jahr + 1, 6, 7⟩ else .keiner
      else
        if 2030 ≤ jahr && (jahr - 2030) % 3 == 0 then .faellig ⟨jahr + 1, 6, 7⟩ else .keiner

example : berichtPflichtBgld .land 2026 = .faellig ⟨2027, 6, 7⟩ ∧ berichtPflichtBgld .land 2027 = .faellig ⟨2028, 6, 7⟩ := by decide
example : berichtPflichtBgld (.gemeinde 99) 2030 = .freiwillig := by decide
example : berichtPflichtBgld (.gemeinde 100) 2026 = .keiner ∧ berichtPflichtBgld (.gemeinde 149) 2030 = .faellig ⟨2031, 6, 7⟩ := by
  decide
example : berichtPflichtBgld (.gemeinde 150) 2026 = .faellig ⟨2027, 6, 7⟩ ∧ berichtPflichtBgld (.gemeinde 249) 2027 = .keiner := by
  decide
example : berichtPflichtBgld (.gemeinde 250) 2026 = .faellig ⟨2027, 6, 7⟩ ∧
    berichtPflichtBgld (.gemeinde 250) 2027 = .nichtGenannt := by decide

/-- § 15 Abs 5: Zusätzliche Klarstellungen und Einzelheiten zu den Angaben des Berichts (Abs 1 Z 7) sind binnen vier Wochen
schriftlich zu beantworten. `none`: Verlangen vor dem 1. 10. 2026.
@key 20001598/p15/abs5/satz2 -/
def berichtKlarstellungRechtzeitigBgld (verlangt antwort : Datum) : Option Wertung :=
  if !Datum.le geltungsbeginn verlangt then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusTage verlangt 28) antwort)

example : berichtKlarstellungRechtzeitigBgld ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = some .ja := by decide +kernel
example : berichtKlarstellungRechtzeitigBgld ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = some .nein := by decide +kernel
example : berichtKlarstellungRechtzeitigBgld ⟨2026, 9, 30⟩ ⟨2026, 10, 1⟩ = none := by decide

/-- § 15 Abs 6: Ungerechtfertigte geschlechtsspezifische Entgeltunterschiede sind binnen sechs Monaten nach Berichterstellung zu
beheben.
@key 20001598/p15/abs6 -/
def abhilfePflichtBgld (unterschiede gerechtfertigt : Wertung) : Wertung :=
  Wertung.und unterschiede (Wertung.nicht gerechtfertigt)

example : abhilfePflichtBgld .ja .nein = .ja ∧ abhilfePflichtBgld .ja .ja = .nein := by decide

/-! ## Ränder -/

example : antragOhneHemmungBgld (.belaestigung none) ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2030, 1, 4⟩ = .ja := by decide +kernel
example : antragOhneHemmungBgld (.belaestigung (some ⟨2027, 6, 1⟩)) ⟨2027, 1, 4⟩ ⟨2027, 1, 4⟩ ⟨2030, 6, 3⟩ = .offen := by
  decide +kernel
example : berichtKlarstellungRechtzeitigBgld geltungsbeginn geltungsbeginn = some .ja := by decide +kernel
example : antragOhneHemmungBgld (.belaestigung (some ⟨2027, 1, 4⟩)) ⟨2027, 1, 4⟩ ⟨2027, 3, 1⟩ ⟨2030, 3, 1⟩ = .offen := by
  decide +kernel

end AustrianLawLean.BgldGlBG
