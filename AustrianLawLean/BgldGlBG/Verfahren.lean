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
  sagt der Satz nicht (der erste Satz nennt für die übrigen Fälle die Kenntnis). Das Modell antwortet `ja`, wenn die drei Jahre ab der
  Belästigung noch laufen, `nein`, wenn sie auch ab der Kenntnis abgelaufen sind, dazwischen `offen`.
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

-- Modultabelle: §§ 14, 15, 26, 27, 32 Abs 6 bis 9, 50, 67 Abs 9 Bgld. GADG | `aufstiegErsatzBgld`, `antragKommissionBgld`, `beamtenRechtzeitigBgld`, `berichtPflichtBgld`

namespace AustrianLawLean.BgldGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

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
erreichbare Betrag liegt unter dem tatsächlichen. -/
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
  | belaestigung
  deriving DecidableEq, Repr

/-- Die Antwort ohne Hemmung. Für die Belästigung nennt § 50 Abs 4 keinen Beginn: `ja`, wenn die drei Jahre schon ab dem Tag der
Belästigung nicht abgelaufen sind, `nein`, wenn sie auch ab der Kenntnis abgelaufen sind, sonst `offen`. -/
def antragOhneHemmungBgld (g : Gegenstand) (vorfall kenntnis antrag : Datum) : Wertung :=
  match g with
  | .gebot => Wertung.ofBool (Datum.le antrag (fristendeAvg33 (Datum.plusMonate kenntnis 6)))
  | .belaestigung =>
    match Wertung.ofBool (Datum.le antrag (fristendeAvg33 (Datum.plusJahre vorfall 3))),
          Wertung.ofBool (Datum.le antrag (fristendeAvg33 (Datum.plusJahre kenntnis 3))) with
    | .ja, _ => .ja
    | _, .nein => .nein
    | _, _ => .offen

/-- § 50 Abs 4: Ist der Antrag am Tag `antrag` zulässig, was die Frist betrifft? `hemmung`: Wurde ein Schlichtungsverfahren
oder eine Prüfung beantragt oder eine Kontaktperson befasst? `none`: Vorfall vor dem 1. 10. 2026 oder Kenntnis vor dem Vorfall. -/
def antragKommissionBgld (g : Gegenstand) (vorfall kenntnis antrag : Datum) (hemmung : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginn vorfall || !Datum.le vorfall kenntnis then none
  else some (match antragOhneHemmungBgld g vorfall kenntnis antrag, hemmung with
    | .nein, .nein => .nein
    | .nein, _ => .offen
    | w, _ => w)

/-- Kenntnis am 5. 10. 2026: sechs Monate bis Montag, 5. 4. 2027. -/
example : antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 5⟩ .nein = some .ja := by decide +kernel
example : antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 6⟩ .nein = some .nein := by decide +kernel
example : antragKommissionBgld .gebot ⟨2026, 10, 5⟩ ⟨2026, 10, 5⟩ ⟨2027, 4, 6⟩ .offen = some .offen := by decide +kernel
/-- Belästigung am 5. 10. 2026, Kenntnis erst am 5. 1. 2027: nach dem 5. 10. 2029 offen, nach dem 5. 1. 2030 zu spät. -/
example : antragKommissionBgld .belaestigung ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2029, 10, 5⟩ .nein = some .ja := by
  decide +kernel
example : antragKommissionBgld .belaestigung ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2029, 11, 5⟩ .nein = some .offen := by
  decide +kernel
example : antragKommissionBgld .belaestigung ⟨2026, 10, 5⟩ ⟨2027, 1, 5⟩ ⟨2030, 1, 8⟩ .nein = some .nein := by
  decide +kernel
example : antragKommissionBgld .gebot ⟨2026, 9, 30⟩ ⟨2026, 10, 5⟩ ⟨2026, 11, 5⟩ .nein = none := by decide

/-- § 50 Abs 7: Das Gutachten ist innerhalb von sechs Monaten ab Einlangen des Antrags zu erstatten. -/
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
Vorschlags (Lesart, der Text nennt den Beginn nicht). -/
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

/-- `hemmung` nach § 32 Abs 11 (Schlichtungsverfahren oder Prüfungsantrag); steht sie nicht fest auf `nein`, bleibt ein Antrag nach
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

/-! ## Entgeltauskunft (§ 14) und Entgeltbericht (§ 15) -/

/-- § 14 Abs 2: Auskunft „innerhalb einer angemessenen Frist und auf jeden Fall innerhalb von zwei Monaten ab dem Tag, an dem der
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

/-- § 15 Abs 2 und 3, § 67 Abs 9. Land: jedes Kalenderjahr, erstmals 2026. 150 bis 249: 2026, 2029, 2032 …; 100 bis 149: 2030,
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

/-- § 15 Abs 6: Ungerechtfertigte geschlechtsspezifische Entgeltunterschiede sind binnen sechs Monaten nach Berichterstellung zu
beheben. -/
def abhilfePflichtBgld (unterschiede gerechtfertigt : Wertung) : Wertung :=
  Wertung.und unterschiede (Wertung.nicht gerechtfertigt)

example : abhilfePflichtBgld .ja .nein = .ja ∧ abhilfePflichtBgld .ja .ja = .nein := by decide

end AustrianLawLean.BgldGlBG
