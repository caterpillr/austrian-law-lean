import AustrianLawLean.TirGlBG.Entschaedigung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Tiroler Gleichbehandlungsgesetz: beruflicher Aufstieg, Gleichbehandlungskommission, Anträge von Beamtinnen und Beamten, Entgeltauskunft

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Fassung vom 29. Dezember 2026 (Gesetzesnummer 20001057). Quellen (RIS, Landesnormen, CC BY 4.0): § 11b
(LTI40056159), § 11c (LTI40056160), § 16 (LTI40054466), § 17 (LTI40054467), § 23 (LTI40056127; vorher LTI40054473), § 42
(LTI40056137; vorher LTI40054492), § 46 (LTI40056141; vorher LTI40054496, in Abs 1 noch ohne Eltern und pflegende Angehörige), § 56 (LTI40056147; die Literae b bis d kamen mit dem 12. 11. 2026, vorher LTI40054506), § 88 (LTI40056157).

## Geltungsbeginn

Das Gesetz gilt seit 1. 6. 2026 (§ 88 Abs 1). Funktionen mit dem Datum des Vorfalls ergeben davor `none`; das Vorgängergesetz ist nicht modelliert. § 11b
(Auskunft über Entgelthöhen) wird hier erst ab 12. 11. 2026 angewendet, dem Beginn der im RIS geführten Fassung; eine frühere
Fassung führt das RIS nicht. Seit 12. 11. 2026 nennt § 42 Abs 1 auch die Verletzung des Diskriminierungsverbotes für Eltern und
pflegende Angehörige (lit e); die frühere Fassung (LTI40054492) hatte diese Litera nicht.

Die Fristenunterbrechungen des Frühjahrs 2020 (COVID-19) spielen keine Rolle: Das Gesetz gilt erst ab dem 1. 6. 2026.

**Fristende am freien Tag:** Für den Antrag an die Kommission ordnet § 43 Abs 1 die §§ 32 und 33 AVG an: Das Ende rückt nach
§ 33 Abs 2 AVG (Samstag, Sonntag, Feiertag, Karfreitag, 24. Dezember), und die Tage des Postlaufs zählen nicht (§ 33 Abs 3);
der Tag `antrag` ist der danach maßgebende Tag. Für die übrigen Anträge und Klagen ist offen zwischen § 33 Abs 2 AVG und Art 5
EuFrÜb gerechnet (`rechtzeitigAvgOderArt5`, Annahme). Für Höchstfristen, die Dienstgeber, Kommission oder Organe binden, ist
es eine offene Lesart, ob sie sich verschieben: zwischen rechnerischem und verschobenem Ende `offen`
(`rechtzeitigMitOderOhneVerschiebung`).

## Anwendungsbereich (Annahme)

Lehrer an öffentlichen Pflichtschulen und an öffentlichen land- und forstwirtschaftlichen Berufs- und
Fachschulen fallen nicht unter das 1. Hauptstück (§ 1 Abs 2); für den Gemeindedienst gilt es sinngemäß mit den Abweichungen des
§ 56, von denen hier nur die zum Entgeltbericht gerechnet sind.

Funktionen ohne Datum des Vorfalls prüfen den Geltungsbeginn nicht; sie gelten nur für Vorgänge ab dem 1. 6. 2026.

## Befunde

* **Aufstieg: einmal Untergrenze, einmal Obergrenze.** Wer bei diskriminierungsfreier Auswahl aufgestiegen wäre, hat die
  Differenz „für mindestens drei Monate“; wer ohnehin schlechter geeignet war, „bis zu drei Monate“ (§§ 16 und 17 Abs 2).
* **Antrag an die Kommission: Belästigung drei Jahre, sonst sechs Monate (§ 42 Abs 2).** Die Frist für die Belästigung läuft ab der
  behaupteten Belästigung, die andere ab Kenntnis. Für diese Frist nennt das Gesetz keine Hemmung; § 23 Abs 11 hemmt nur die
  Fristen des § 23 Abs 1 bis 9.
* **Entgeltbericht: kleine Gemeinden sind ausgenommen (§ 56 lit c und d, § 88 Abs 4).** Unter 100 Bediensteten gilt § 11c nicht;
  100 bis 149 berichten erstmals für 2030, 150 bis 249 erstmals für 2026, beide dann alle drei Jahre.

## Rechtsprechung

Die Normsuche des VwGH zum Vorgängergesetz (Tiroler Landes-Gleichbehandlungsgesetz 2005, außer Kraft seit 1. 6. 2026, § 88 Abs 2)
ergab am 30. 12. 2026 sechs Rechtssätze zu drei Geschäftszahlen; ihre Paragraphenangaben meinen dieses Gesetz. Fünf sind gelesen;
keiner geht für die hier modellierten Regeln über den Gesetzestext hinaus, darum folgt daraus kein eigener Satz.

* VwGH 15. 9. 2025, Ra 2024/12/0055 (ECLI:AT:VWGH:2025:RA2024120055.L01), und VwGH 14. 5. 2025, Ra 2024/12/0082
  (ECLI:AT:VWGH:2025:RA2024120082.L04): Der Ersatz nach § 17 Abs 2 lit a setzt voraus, dass die Beamtin oder der Beamte bei
  diskriminierungsfreier Auswahl aufgestiegen wäre; die Dienstbehörde kann das auch mit Beweisen widerlegen, die erst im
  Schadenersatzverfahren gewonnen wurden. Im Modell ist das die Wahl des `Aufstiegsfall`.
* VwGH 24. 10. 2023, Ra 2022/12/0080 (ECLI:AT:VWGH:2023:RA2022120080.L01 und L02): Das Gutachten der Gleichbehandlungskommission
  ist ein Beweismittel; die Beweislastregel des § 24 gilt nur im ordentlichen Rechtsweg. Beides ist hier nicht modelliert.
* VwGH 14. 5. 2025, Ra 2024/12/0082 (erster Rechtssatz): zur Begründung der Entscheidung über die bessere Eignung
  (Verfahrensrecht, nicht modelliert).

## Spannungen

Keine bekannt.

## Nicht modelliert

* Die Länge der Hemmung nach § 23 Abs 11: Ist sie nicht ausgeschlossen, bleibt ein Antrag nach Fristende `offen`.
* Die Dienstrechtsgesetze, auf die § 42 Abs 1 lit e und § 46 Abs 1 verweisen; das Verfahren der Kommission (§§ 39 bis 41, 43);
  die Vertrauenspersonen (§ 47, § 88 Abs 6); die statistischen Erhebungen (§ 11e); der Bericht nach § 11c Abs 1 lit a bis g.
* Ob eine Auskunft vollständig und richtig ist (§ 11b Abs 2) und ob Entgeltunterschiede gerechtfertigt sind (§ 11c Abs 5):
  Wertungen.
-/

-- Modultabelle: §§ 11b, 11c, 16, 17, 23 Abs 6 bis 9, 42, 46, 56 lit c und d, 88 Abs 4 Tir. GlBG | `aufstiegErsatzTir`, `antragKommissionTir`, `beamtenRechtzeitigTir`, `berichtPflichtTir`

namespace AustrianLawLean.TirGlBG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-! ## Beruflicher Aufstieg (§§ 16 und 17) -/

/-- Der Fall des § 16 Abs 2 oder § 17 Abs 2 (Tatfrage). -/
inductive Aufstiegsfall where
  /-- lit a: bei diskriminierungsfreier Auswahl wäre die Person aufgestiegen oder betraut worden. -/
  | waereAufgestiegen
  /-- lit b: im Verfahren diskriminiert, aber wegen besserer Eignung auch sonst nicht zum Zug gekommen. -/
  | bessereEignungAnderer
  /-- Weder lit a noch lit b. -/
  | keinerDerBeiden
  deriving DecidableEq, Repr

/-- § 16 Abs 2 (vertraglich Bedienstete) und § 17 Abs 2 (Beamtinnen und Beamte) in Cent: die Differenz zwischen dem Monatsentgelt
oder -bezug nach dem Aufstieg (`erreichbar`) und dem tatsächlichen, mal drei. `none`, wenn der erreichbare Betrag unter dem
tatsächlichen liegt (dann gibt es keine Differenz, die das Gesetz meint). -/
def aufstiegErsatzTir (fall : Aufstiegsfall) (erreichbar tatsaechlich : Nat) : Option Ersatz :=
  if erreichbar < tatsaechlich then none
  else some (match fall with
    | .waereAufgestiegen => .mindestens (3 * (erreichbar - tatsaechlich))
    | .bessereEignungAnderer => .hoechstens (3 * (erreichbar - tatsaechlich))
    | .keinerDerBeiden => .nachAllgemeinem)

example : aufstiegErsatzTir .waereAufgestiegen 450000 400000 = some (.mindestens 150000) := by decide
example : aufstiegErsatzTir .bessereEignungAnderer 450000 400000 = some (.hoechstens 150000) := by decide
example : aufstiegErsatzTir .keinerDerBeiden 450000 400000 = some .nachAllgemeinem := by decide
example : aufstiegErsatzTir .waereAufgestiegen 400000 400001 = none := by decide

/-- **Satz (Aufstieg, Untergrenze und Obergrenze treffen sich):** Bei denselben Beträgen ist die Untergrenze nach lit a genau die
Obergrenze nach lit b. -/
theorem aufstieg_grenzen_gleich_tirol (e t : Nat) (h : ¬ e < t) :
    ∃ n, aufstiegErsatzTir .waereAufgestiegen e t = some (.mindestens n) ∧
      aufstiegErsatzTir .bessereEignungAnderer e t = some (.hoechstens n) :=
  ⟨3 * (e - t), by simp [aufstiegErsatzTir, h], by simp [aufstiegErsatzTir, h]⟩

example : ∃ n, aufstiegErsatzTir .waereAufgestiegen 500000 420000 = some (.mindestens n) ∧
    aufstiegErsatzTir .bessereEignungAnderer 500000 420000 = some (.hoechstens n) :=
  aufstieg_grenzen_gleich_tirol 500000 420000 (by decide)

/-! ## Antrag an die Gleichbehandlungskommission (§ 42) -/

/-- Womit sich der Antrag befasst (§ 42 Abs 1). -/
inductive Gegenstand where
  /-- lit b: Belästigung (§§ 9, 10, 34). -/
  | belaestigung
  /-- lit a, c, d: Gleichbehandlungs-, Frauenförderungs- oder Behindertenförderungsgebot. -/
  | gebot
  /-- lit e: Diskriminierungsverbot für Eltern und pflegende Angehörige (seit 12. 11. 2026). -/
  | elternPflege
  deriving DecidableEq, Repr

/-- § 42 Abs 2: letzter rechnerischer Tag. `beginn` ist bei Belästigung der Tag der behaupteten Belästigung, sonst der Tag der
Kenntnis. -/
def antragKommissionEndeTir (g : Gegenstand) (beginn : Datum) : Datum :=
  match g with
  | .belaestigung => Datum.plusJahre beginn 3
  | _ => Datum.plusMonate beginn 6

/-- § 42 Abs 2 und Abs 3: Ist der Antrag am Tag `antrag` zulässig, was die Frist betrifft? `vorfall` ist der Tag der behaupteten
Verletzung; `beginn` der Tag, ab dem die Frist läuft. `none`: Vorfall vor dem Geltungsbeginn, bei lit e vor dem 12. 11. 2026, oder
die Kenntnis liegt vor dem Vorfall (unmögliche Eingabe), oder bei Belästigung ist `beginn` nicht der Tag der Belästigung. -/
def antragKommissionTir (g : Gegenstand) (vorfall beginn antrag : Datum) : Option Wertung :=
  if !Datum.le geltungsbeginn vorfall || (g == .elternPflege && !Datum.le pflichtverletzungBeginn vorfall)
      || !Datum.le vorfall beginn || (g == .belaestigung && beginn != vorfall) then none
  else some (Wertung.ofBool (Datum.le antrag (fristendeAvg33 (antragKommissionEndeTir g beginn))))

/-- § 42 Abs 3: Ein Antrag der oder des Gleichbehandlungsbeauftragten für eine einzelne Person braucht deren nachweisliche
Zustimmung; bei einer Personengruppe nicht. -/
def zustimmungNoetigTir (vomBeauftragten einzelperson : Bool) : Bool :=
  vomBeauftragten && einzelperson

example : zustimmungNoetigTir true true = true ∧ zustimmungNoetigTir true false = false ∧
    zustimmungNoetigTir false true = false := by decide

/-- Sechs Monate ab Kenntnis am 2. 7. 2026 enden am Samstag, 2. 1. 2027: § 33 Abs 2 AVG rückt auf Montag, 4. 1. 2027. -/
example : antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2027, 1, 4⟩ = some .ja := by decide +kernel
example : antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2027, 1, 5⟩ = some .nein := by decide +kernel
/-- Sechs Monate ab Kenntnis am 24. 6. 2027 enden am 24. Dezember; nach § 33 Abs 2 AVG zählt noch Montag, 27. 12. 2027. -/
example : antragKommissionTir .gebot ⟨2027, 6, 24⟩ ⟨2027, 6, 24⟩ ⟨2027, 12, 27⟩ = some .ja := by decide +kernel
example : antragKommissionTir .gebot ⟨2027, 6, 24⟩ ⟨2027, 6, 24⟩ ⟨2027, 12, 28⟩ = some .nein := by decide +kernel
/-- Belästigung: drei Jahre ab der Belästigung. -/
example : antragKommissionTir .belaestigung ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2029, 7, 2⟩ = some .ja := by decide +kernel
example : antragKommissionTir .belaestigung ⟨2026, 7, 2⟩ ⟨2026, 7, 2⟩ ⟨2029, 7, 3⟩ = some .nein := by decide +kernel
/-- lit e gibt es erst für Vorfälle ab dem 12. 11. 2026. -/
example : antragKommissionTir .elternPflege ⟨2026, 11, 11⟩ ⟨2026, 11, 11⟩ ⟨2026, 12, 1⟩ = none := by decide
example : antragKommissionTir .elternPflege ⟨2026, 11, 12⟩ ⟨2026, 11, 12⟩ ⟨2026, 12, 1⟩ = some .ja := by decide +kernel
/-- Belästigung mit einem anderen Fristbeginn als dem Tag der Belästigung, oder Beamtenfrist mit Beginn vor dem Vorfall: kein
Ergebnis. -/
example : antragKommissionTir .belaestigung ⟨2026, 7, 2⟩ ⟨2026, 8, 1⟩ ⟨2026, 9, 1⟩ = none := by decide
/-- Vor dem 1. 6. 2026 und bei Kenntnis vor dem Vorfall: kein Ergebnis. -/
example : antragKommissionTir .gebot ⟨2026, 5, 31⟩ ⟨2026, 6, 1⟩ ⟨2026, 7, 1⟩ = none := by decide
example : antragKommissionTir .gebot ⟨2026, 7, 2⟩ ⟨2026, 7, 1⟩ ⟨2026, 8, 1⟩ = none := by decide

/-- § 42 Abs 5: Die Mitteilung zum Vorschlag der Kommission ist binnen angemessener Frist, „längstens jedoch binnen drei
Monaten“, zu erstatten. `angemessen` wird nur innerhalb der drei Monate gebraucht; der Beginn ist der Zugang des Vorschlags
(Lesart, der Text nennt ihn nicht). -/
def mitteilungRechtzeitigTir (vorschlag mitteilung : Datum) (angemessen : Wertung) : Wertung :=
  Wertung.und (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate vorschlag 3) mitteilung) angemessen

example : mitteilungRechtzeitigTir ⟨2027, 1, 4⟩ ⟨2027, 4, 6⟩ .ja = .nein := by decide +kernel
example : mitteilungRechtzeitigTir ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ .offen = .offen := by decide +kernel
example : mitteilungRechtzeitigTir ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ .ja = .ja := by decide +kernel

/-! ## Schlichtungsverfahren (§ 46) -/

/-- § 46 Abs 1: Das erste Schlichtungsgespräch ist binnen vier Wochen ab Antragstellung durchzuführen. -/
def erstesGespraechRechtzeitigTir (antrag gespraech : Datum) : Wertung :=
  rechtzeitigMitOderOhneVerschiebung (Datum.plusTage antrag 28) gespraech

example : erstesGespraechRechtzeitigTir ⟨2027, 2, 1⟩ ⟨2027, 3, 1⟩ = .ja := by decide +kernel
example : erstesGespraechRechtzeitigTir ⟨2027, 2, 1⟩ ⟨2027, 3, 2⟩ = .nein := by decide +kernel

/-- § 46 Abs 5 und 7: Das Verfahren endet mit Zurückziehung oder Einigung, spätestens mit dem Ende des zweiten Gesprächs.
`informationspflicht`: nach dem zweiten Gespräch ohne Einigung ist über die Geltendmachung von Ansprüchen zu informieren. -/
inductive Schlichtung where
  | laeuft
  | beendet (informationspflicht : Bool)
  deriving DecidableEq, Repr

/-- `beendeteGespraeche` zählt die abgehaltenen Gespräche. `none` bei mehr als zwei (§ 46 Abs 5 lässt kein drittes zu). -/
def schlichtungTir (zurueckgezogen einigung : Bool) (beendeteGespraeche : Nat) : Option Schlichtung :=
  if 2 < beendeteGespraeche then none
  else if einigung then some (.beendet false)
  else if beendeteGespraeche == 2 then some (.beendet true)
  else if zurueckgezogen then some (.beendet false)
  else some .laeuft

example : schlichtungTir false false 1 = some .laeuft := by decide
example : schlichtungTir false false 2 = some (.beendet true) := by decide
example : schlichtungTir true false 1 = some (.beendet false) := by decide
example : schlichtungTir true false 2 = some (.beendet true) := by decide
example : schlichtungTir false false 3 = none := by decide

/-! ## Anträge von Beamtinnen und Beamten (§ 23 Abs 6 bis 9) -/

/-- Die Ansprüche des § 23 Abs 6 bis 9. -/
inductive BeamtenAnspruch where
  /-- Abs 6: §§ 13, 14, 15, 18 (Entgelt, Sozialleistungen, Ausbildung, Arbeitsbedingungen). -/
  | arbeitsbedingungen
  /-- Abs 7: § 17 (beruflicher Aufstieg). -/
  | aufstieg
  /-- Abs 8: Rechtsunwirksamkeit der Kündigung einer provisorischen Beamtin oder eines provisorischen Beamten (§ 19 erster Satz). -/
  | kuendigungProvisorisch
  /-- Abs 9: Belästigung (§ 20), gegen das Land bei der Dienstbehörde oder gegen den Belästiger bei Gericht. -/
  | belaestigung
  deriving DecidableEq, Repr

/-- Letzter rechnerischer Tag ab `beginn` (Kenntnis bei Aufstieg und Kündigung, Ende der Belästigung). `none`: das Gesetz nennt
für die Frist keinen Beginn (Abs 6). -/
def beamtenEndeTir : BeamtenAnspruch → Datum → Option Datum
  | .arbeitsbedingungen, _ => none
  | .aufstieg, beginn => some (Datum.plusMonate beginn 6)
  | .kuendigungProvisorisch, beginn => some (Datum.plusTage beginn 14)
  | .belaestigung, beginn => some (Datum.plusJahre beginn 3)

/-- Ist der Antrag rechtzeitig? `vorfall` begrenzt die Geltung (ab 1. 6. 2026). `hemmung`: Wurde ein Schlichtungsverfahren oder
eine Prüfung durch die Kommission beantragt (§ 23 Abs 11)? Steht das nicht fest auf `nein`, ist ein Antrag nach Fristende offen
(die Länge der Hemmung wird nicht gerechnet). Beim Anspruch ohne genannten Beginn (Abs 6) `ja`, solange drei Jahre ab dem Vorfall laufen (früher kann die Frist nicht
beginnen), danach `offen`. `none` auch, wenn die Frist einen Beginn hat und `beginn` vor dem Vorfall liegt (unmögliche Eingabe). -/
def beamtenRechtzeitigTir (a : BeamtenAnspruch) (vorfall beginn antrag : Datum) (hemmung : Wertung) : Option Wertung :=
  if !Datum.le geltungsbeginn vorfall || ((beamtenEndeTir a beginn).isSome && !Datum.le vorfall beginn) then none
  else some (match beamtenEndeTir a beginn with
    | none =>
      match rechtzeitigAvgOderArt5 (Datum.plusJahre vorfall 3) antrag with
      | .ja => .ja
      | _ => .offen
    | some ende =>
      match rechtzeitigAvgOderArt5 ende antrag, hemmung with
      | .nein, .nein => .nein
      | .nein, _ => .offen
      | w, _ => w)

/-- Ablehnung am Dienstag, 1. 9. 2026 bekannt: sechs Monate bis Montag, 1. 3. 2027. -/
example : beamtenRechtzeitigTir .aufstieg ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ .nein = some .ja := by decide +kernel
example : beamtenRechtzeitigTir .aufstieg ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ .nein = some .nein := by decide +kernel
example : beamtenRechtzeitigTir .aufstieg ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ .offen = some .offen := by decide +kernel
/-- 14 Tage für die Kündigung einer provisorischen Beamtin. -/
example : beamtenRechtzeitigTir .kuendigungProvisorisch ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 15⟩ .nein = some .ja := by
  decide +kernel
example : beamtenRechtzeitigTir .kuendigungProvisorisch ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 16⟩ .nein = some .nein := by
  decide +kernel
example : beamtenRechtzeitigTir .arbeitsbedingungen ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 2, 2⟩ .nein = some .ja := by
  decide +kernel
example : beamtenRechtzeitigTir .arbeitsbedingungen ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ ⟨2035, 1, 1⟩ .nein = some .offen := by decide
example : beamtenRechtzeitigTir .aufstieg ⟨2026, 9, 2⟩ ⟨2026, 9, 1⟩ ⟨2026, 9, 3⟩ .nein = none := by decide
example : beamtenRechtzeitigTir .belaestigung ⟨2026, 5, 31⟩ ⟨2026, 5, 31⟩ ⟨2026, 7, 1⟩ .nein = none := by decide

/-! ## Entgeltauskunft (§ 11b) und Entgeltbericht (§ 11c, § 56, § 88 Abs 4) -/

/-- § 11b Abs 2: erste Auskunft binnen vier Wochen, die Klarstellung binnen 14 Tagen nach dem Verlangen. -/
inductive Verlangen where
  | auskunft
  | klarstellung
  deriving DecidableEq, Repr

/-- Der letzte rechnerische Tag für die schriftliche Antwort. -/
def auskunftEndeTir (v : Verlangen) (verlangt : Datum) : Datum :=
  match v with
  | .auskunft => Datum.plusTage verlangt 28
  | .klarstellung => Datum.plusTage verlangt 14

/-- Ist die Antwort am Tag `antwort` rechtzeitig? `none`: Verlangen vor dem 12. 11. 2026. -/
def auskunftRechtzeitigTir (v : Verlangen) (verlangt antwort : Datum) : Option Wertung :=
  if !Datum.le pflichtverletzungBeginn verlangt then none
  else some (rechtzeitigMitOderOhneVerschiebung (auskunftEndeTir v verlangt) antwort)

example : auskunftRechtzeitigTir .auskunft ⟨2027, 1, 11⟩ ⟨2027, 2, 8⟩ = some .ja := by decide +kernel
example : auskunftRechtzeitigTir .auskunft ⟨2027, 1, 11⟩ ⟨2027, 2, 9⟩ = some .nein := by decide +kernel
example : auskunftRechtzeitigTir .klarstellung ⟨2027, 1, 11⟩ ⟨2027, 1, 25⟩ = some .ja := by decide +kernel
example : auskunftRechtzeitigTir .klarstellung ⟨2027, 1, 11⟩ ⟨2027, 1, 26⟩ = some .nein := by decide +kernel
example : auskunftRechtzeitigTir .auskunft ⟨2026, 11, 11⟩ ⟨2026, 11, 20⟩ = none := by decide

/-- Wer berichten muss: das Land Tirol oder eine Gemeinde beziehungsweise ein Gemeindeverband mit `bedienstete` Bediensteten. -/
inductive Traeger where
  | land
  | gemeinde (bedienstete : Nat)
  deriving DecidableEq, Repr

/-- Ergebnis der Berichtspflicht für ein Kalenderjahr. `faellig`: der Bericht ist bis zu diesem Tag der Überwachungsstelle zu
übermitteln (§ 11c Abs 2). `keiner`: für dieses Jahr verlangt das Gesetz keinen Bericht. -/
inductive Bericht where
  | faellig (bis : Datum)
  | keiner
  deriving DecidableEq, Repr

/-- § 11c Abs 2, § 56 lit c und d, § 88 Abs 4. Gemeinden ab 250 Bediensteten berichten jährlich (§ 56 Einleitung in Verbindung
mit § 11c Abs 2), 150 bis 249 für 2026, 2029, 2032 und so weiter, 100 bis 149 für 2030, 2033 und so weiter; unter 100 nie. Die
Zahl der Bediensteten ist eine Eingabe (das Gesetz nennt keinen Stichtag der Zählung). -/
def berichtPflichtTir (t : Traeger) (jahr : Nat) : Bericht :=
  if jahr < 2026 then .keiner
  else match t with
    | .land => .faellig ⟨jahr + 1, 6, 7⟩
    | .gemeinde n =>
      if n < 100 then .keiner
      else if 250 ≤ n then .faellig ⟨jahr + 1, 6, 7⟩
      else if 150 ≤ n then
        if (jahr - 2026) % 3 == 0 then .faellig ⟨jahr + 1, 6, 7⟩ else .keiner
      else
        if 2030 ≤ jahr && (jahr - 2030) % 3 == 0 then .faellig ⟨jahr + 1, 6, 7⟩ else .keiner

example : berichtPflichtTir .land 2026 = .faellig ⟨2027, 6, 7⟩ := by decide
example : berichtPflichtTir .land 2025 = .keiner := by decide
example : berichtPflichtTir (.gemeinde 99) 2030 = .keiner := by decide
example : berichtPflichtTir (.gemeinde 100) 2026 = .keiner ∧ berichtPflichtTir (.gemeinde 100) 2030 = .faellig ⟨2031, 6, 7⟩ ∧
    berichtPflichtTir (.gemeinde 149) 2031 = .keiner ∧ berichtPflichtTir (.gemeinde 149) 2033 = .faellig ⟨2034, 6, 7⟩ := by
  decide
example : berichtPflichtTir (.gemeinde 150) 2026 = .faellig ⟨2027, 6, 7⟩ ∧ berichtPflichtTir (.gemeinde 249) 2028 = .keiner ∧
    berichtPflichtTir (.gemeinde 249) 2029 = .faellig ⟨2030, 6, 7⟩ := by decide
example : berichtPflichtTir (.gemeinde 250) 2027 = .faellig ⟨2028, 6, 7⟩ := by decide

/-- **Satz (kleine Gemeinden):** Eine Gemeinde mit weniger als 100 Bediensteten muss für kein Jahr berichten. -/
theorem kein_bericht_unter_100_tirol (n jahr : Nat) (h : n < 100) : berichtPflichtTir (.gemeinde n) jahr = .keiner := by
  by_cases hj : jahr < 2026
  · simp [berichtPflichtTir, hj]
  · simp [berichtPflichtTir, hj, h]

example : berichtPflichtTir (.gemeinde 40) 2040 = .keiner := kein_bericht_unter_100_tirol 40 2040 (by decide)

/-- § 11c Abs 5: Ungerechtfertigte geschlechtsspezifische Entgeltunterschiede sind binnen sechs Monaten nach Berichtserstellung
zu beheben. `ja` heißt: die Abhilfepflicht besteht. -/
def abhilfePflichtTir (unterschiede gerechtfertigt : Wertung) : Wertung :=
  Wertung.und unterschiede (Wertung.nicht gerechtfertigt)

/-- Der letzte rechnerische Tag der sechs Monate. -/
def abhilfeEndeTir (erstellt : Datum) : Datum := Datum.plusMonate erstellt 6

example : abhilfePflichtTir .ja .nein = .ja ∧ abhilfePflichtTir .ja .ja = .nein ∧ abhilfePflichtTir .nein .offen = .nein := by
  decide
example : abhilfeEndeTir ⟨2027, 5, 31⟩ = ⟨2027, 11, 30⟩ := by decide

end AustrianLawLean.TirGlBG
