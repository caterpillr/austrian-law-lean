import AustrianLawLean.KtnFischG.Fischkarte
import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Fischereigesetz: Eignung, Verlässlichkeit, Gastkarte, Abgaben, Geldstrafen

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 25. Dezember 2026, § 25 (`LKT40011424`), § 26 (`LKT40016969`), § 27
(`LKT40001754`), § 28 (`LKT40016970`), § 29 (`LKT40016971`), § 30 (`LKT40016972`), § 31 (`LKT40016973`), § 32
(`LKT40011425`), § 63 (`LKT40016982`); Gesetzesnummer 20000023. Kärntner Fischerkartenabgabeverordnung 2024 (K-FV 2024,
LGBl Nr 98/2023): § 1 (`LKT40018717`), § 2 (`LKT40018718`), § 3 (`LKT40018719`); Gesetzesnummer 20000702.

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 25 Abs 2b:** Personen, die wegen einer Behinderung die fachliche Eignung nicht aufweisen, „dürfen den Fischfang ohne
  Jahresfischerkarte (Fischergastkarte) in Begleitung einer voll handlungsfähigen Person, die Inhaber einer gültigen
  Jahresfischerkarte oder Fischergastkarte und eines Fischereierlaubnisscheines ist, ausüben, wenn sie einen
  Fischereierlaubnisschein haben.“
* **§ 26 Abs 3 lit a bis c:** „Eine Person ist keinesfalls als verläßlich anzusehen“, wenn sie wegen bestimmter Wilderei-Delikte
  verurteilt ist (lit a), wegen einer Übertretung bestraft wurde, „sofern durch diese Übertretung gegen die Weidgerechtigkeit
  verstoßen worden ist“ (lit b), oder „wiederholt wegen anderer Übertretungen“ bestraft wurde und die neuerliche Begehung
  zu befürchten ist (lit c).
* **§ 26 Abs 5:** Die Eignung gilt als erbracht mit Bestätigung über eine „mindestens achtstündige“ Unterweisung (lit a),
  wenn man „während der letzten zehn Jahre vor der Antragstellung durch drei Jahre eine im Land Kärnten ausgestellte
  Jahresfischerkarte besessen hat“ (lit b), mit drei aufeinanderfolgenden Jahren einer anderen Karte und mindestens
  vierstündiger Unterweisung über Kärntner Recht (lit c), mit einer Berufsausbildung (lit d) oder einschlägigen Studien
  (lit e).
* **§ 29:** Die Karte ist zu entziehen, wenn die Verlässlichkeit „nachträglich“ wegfällt oder ein Verweigerungsgrund nach
  § 27 lit a oder b hervorkommt; Personen, denen sie entzogen worden ist, „können für die Dauer der Entziehung keine gültige
  Jahresfischerkarte oder Fischergastkarte erwerben“ (Satz 2, seit 23. September 2022).
* **§ 30 Abs 1 und 2:** Gastkarten dürfen an Gäste weitergegeben werden, bei denen kein Verweigerungsgrund nach § 27 lit a oder
  b vorliegt; sie gelten „für die Dauer einer Woche oder für die Dauer von vier Wochen gerechnet vom Tag der Weitergabe“.
* **§ 30 Abs 5:** Die ausgegebenen Gastkarten sind „innerhalb von vier Wochen nach Ablauf des Kalenderjahres“ zu melden.
* **§ 30 Abs 6:** Die Weitergabe kann „für einen Zeitraum von bis zu drei Jahren“ untersagt werden.
* **§ 28 Abs 3, § 31 Abs 2:** Jahresabgabe 39 Euro; Gastabgabe 7 Euro (eine Woche) und 15 Euro (vier Wochen).
* **K-FV 2024 §§ 1, 2:** „Die Höhe der Jahresfischerkartenabgabe beträgt jährlich € 43,--.“; Gastkarten „einer Woche € 8,--“
  und „vier Wochen € 17,--“ (Verordnung nach § 28 Abs 5 und § 31 Abs 4, in Kraft seit 1. Jänner 2024).
* **§ 63 Abs 3 bis 6:** Geldstrafe bis zu 4 000 Euro (Abs 1) und bis zu 2 000 Euro (Abs 2); keine Ersatzfreiheitsstrafe; bei
  erschwerenden Umständen Entziehung der Karte bis zu drei Jahren; „Der Versuch ist strafbar.“

## Geltungsbeginn

Die gelesenen Fassungen: §§ 26, 29, 30, 63 seit 23. September 2022, §§ 28, 31 seit 1. Jänner 2023, § 25 seit 14. April 2017.
§ 26 Abs 3 und 5 in der Vorfassung (zum 22. September 2022 abgerufen) lauten in den hier modellierten Teilen gleich (nur die
Verweise auf die Berufsausbildungsordnung in lit d Z 4 und 6 unterscheiden sich); `eignung` rechnet deshalb ab dem 3. August 2010
(Stand von § 27). § 29 Satz 2 gab es vorher nicht (`erwerbGesperrt` gibt für frühere Tage `none`). Die Höchststrafen waren zum
22. September 2022 gleich hoch; die frühere Liste der Tatbestände ist nicht verglichen, `hoechststrafeCent` gibt davor `none`.
Die Abgabensätze: `jahresabgabeCent` kennt 2023 (Gesetz) sowie 2024 bis 2027 (Verordnung, Stand 25. Dezember 2026); davor und
danach `none` (die Verordnung von 2020 ist nicht gelesen, eine neue Verordnung kann die Sätze ändern).

## Rechtsprechung

Abfragen am 25. Dezember 2026 (Norm ‚Kärntner FischereiG 2000‘ §§ 26, 29, 30, 63 bei VwGH und LVwG; Volltext
‚Fischergastkarte‘, ‚Jahresfischerkarte UND Verläßlichkeit‘, ‚Fischerkarte UND Entziehung‘): keine Entscheidung zu den hier
modellierten Regeln.

## Befunde

* **Die Abgaben stehen nicht mehr im Gesetz (`abgaben_verordnung`):** §§ 28 und 31 nennen 39, 7 und 15 Euro, seit 2024 gelten nach
  der Verordnung 43, 8 und 17 Euro.
* **Drei aufeinanderfolgende Jahre genügen auch für lit b (`litC_folgt_litB`):** Wer die Voraussetzung der Folge in lit c
  sicher erfüllt, erfüllt die Zahl in lit b sicher (lit b zählt aber nur Kärntner Karten, lit c nur andere).
* **Das Zehnjahresfenster am Rand (`litB_rand`):** Ein Kalenderjahr, das nur teilweise in die letzten zehn Jahre fällt (das
  Antragsjahr und das zehnte davor), zählt `offen`, nicht „nein“.
* **Gastkarte: der letzte Tag ist offen (`gastGueltigKtn_letzter_tag`):** § 30 Abs 2 sagt nur „gerechnet vom Tag der
  Weitergabe“; ob der gleichnamige Wochentag noch gedeckt ist, bleibt `offen` (in Tirol steht „beginnend mit“,
  `TirFischG.gastGueltig_gdw`).

**Lesarten:** ‚Jahre‘ in lit b und c sind Kalenderjahre (die Jahresfischerkarte gilt je Jahr in Verbindung mit der Abgabe,
§ 26 Abs 9). ‚Letzte zehn Jahre vor der Antragstellung‘: die neun vollen Jahre vor dem Antragsjahr zählen sicher, das zehnte davor
und das Antragsjahr nur teilweise. Für die Meldefrist ist offen, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb die Verschiebung an freien
Tagen trägt (`Grundlagen.Fristende.endeAvgOderArt5`).

## Nicht modelliert

* Der Geltungsbereich (§ 2): Für die ausgenommenen künstlichen Wasseransammlungen gelten die Regeln nicht; das Modell setzt ein
  Fischgewässer im Geltungsbereich voraus.
* § 26 Abs 1 Lichtbild und Abs 2 Zuständigkeit; Abs 4 (Kenntnisse), Abs 6, 6a (nur die vierstündige Unterweisung),
  Abs 7 bis 8b (Verordnung, Fernunterricht), Abs 9 (Gültigkeit mit Abgabennachweis, hier Tatsache).
* § 28 Abs 2 und 4, § 31 Abs 1 und 3 (Zahlung, Abfuhr), § 30 Abs 3 und 4 (Formulare), Abs 6 Einziehung von Formularen.
* Die Tatbestände des § 63 außer den in `Uebertretung` genannten, Verfall (§ 64), Verwaltungsstrafrecht (VStG, etwa
  Verfolgungsverjährung und Strafmündigkeit) und anhängige Verfahren nach Art II LGBl Nr 55/2010.
-/

-- Modultabelle: K-FG §§ 25, 26, 29, 30, 63 und K-FV 2024 (Eignung, Verlässlichkeit, Gastkarte, Abgaben, Strafen) | `eignung`, `litC_folgt_litB`, `gastGueltigKtn`

namespace AustrianLawLean.KtnFischG

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigAvgOderArt5)

/-! ## § 26 Abs 5: Nachweis der fachlichen Eignung -/

/-- Zahl der Kalenderjahre aus `ab`, `ab + 1`, …, `ab + n - 1`, für die eine Karte bestand. -/
def jahreMitKarte (jahre : List Nat) (ab n : Nat) : Nat := (List.range' ab n).countP (fun j => jahre.contains j)

/-- § 26 Abs 5 lit b: eine Kärntner Jahresfischerkarte durch drei Jahre während der letzten zehn Jahre vor der Antragstellung.
`jahre` sind die Kalenderjahre mit Karte, `antragsjahr` das Jahr des Antrags. `ja`: drei in den neun vollen Jahren davor;
`nein`: nicht einmal mit dem zehnten Jahr davor und dem Antragsjahr drei; sonst `offen`. -/
def litB (jahre : List Nat) (antragsjahr : Nat) : Wertung :=
  if 3 ≤ jahreMitKarte jahre (antragsjahr - 9) 9 then ja
  else if 3 ≤ jahreMitKarte jahre (antragsjahr - 10) 11 then offen
  else nein

/-- Gibt es unter den Anfangsjahren `ab, …, ab + n - 1` eines mit drei aufeinanderfolgenden Kartenjahren? -/
def dreiInFolge (jahre : List Nat) (ab n : Nat) : Bool :=
  (List.range' ab n).any (fun s => jahre.contains s && jahre.contains (s + 1) && jahre.contains (s + 2))

/-- § 26 Abs 5 lit c, erster Teil: drei aufeinanderfolgende Jahre mit Karte eines anderen Landes oder gleichartiger
Berechtigung eines EU- oder EWR-Staates während der letzten zehn Jahre. Sicher, wenn alle drei in den neun vollen Jahren liegen;
`offen`, wenn die Folge nur mit einem der beiden Randjahre im Fenster liegt. -/
def litCKarten (jahre : List Nat) (antragsjahr : Nat) : Wertung :=
  if dreiInFolge jahre (antragsjahr - 9) 7 then ja
  else if dreiInFolge jahre (antragsjahr - 10) 9 then offen
  else nein

/-- § 26 Abs 5 lit d: die abschließend aufgezählten Berufsausbildungen. -/
inductive Beruf where
  /-- Z 1. -/
  | forstwirt
  /-- Z 2. -/
  | foerster
  /-- Z 3. -/
  | berufsjaeger
  /-- Z 4. -/
  | fischereifacharbeiter
  /-- Z 5: land- und forstwirtschaftlicher Facharbeiter mit Zusatzprüfung über die Fischereiwirtschaft. -/
  | facharbeiterMitZusatzpruefung
  /-- Z 6. -/
  | fischereimeister
  deriving DecidableEq, Repr

/-- Die Nachweise eines Antrags (§ 26 Abs 5 und 6). -/
structure Nachweis where
  /-- lit a: Dauer der bestätigten Unterweisung in Stunden (0 ohne Bestätigung). -/
  unterweisungStunden : Nat
  /-- lit b: Kalenderjahre mit einer im Land Kärnten ausgestellten Jahresfischerkarte. -/
  kaerntnerJahre : List Nat
  /-- lit c: Kalenderjahre mit einer Karte eines anderen Landes oder gleichartiger Berechtigung. -/
  andereJahre : List Nat
  /-- lit c, Abs 6: bestätigte Unterweisung über die Kärntner Vorschriften in Stunden. -/
  kaerntenRechtStunden : Nat
  /-- lit d: abgeschlossene Berufsausbildung, falls eine der aufgezählten vorliegt. -/
  beruf : Option Beruf
  /-- lit e: einschlägige Studien, in denen die Kenntnisse nach Abs 4 vermittelt werden. -/
  studium : Bool

/-- § 26 Abs 5: Gilt der Nachweis der fachlichen Eignung als erbracht? Die litterae sind Alternativen („oder“). `tag` ist der
Antragstag; vor dem 3. August 2010 `offen`. -/
def eignung (n : Nachweis) (tag : Datum) : Wertung :=
  if ktnVorStand tag then offen
  else oder (ofBool (decide (8 ≤ n.unterweisungStunden) || n.beruf.isSome || n.studium))
    (oder (litB n.kaerntnerJahre tag.jahr)
      (und (litCKarten n.andereJahre tag.jahr) (ofBool (decide (4 ≤ n.kaerntenRechtStunden)))))

/-- § 26 Abs 5 lit a: eine mindestens achtstündige Unterweisung genügt allein, gleich was sonst vorliegt. -/
theorem eignung_unterweisung (n : Nachweis) (tag : Datum) (h0 : ktnVorStand tag = false) (h : 8 ≤ n.unterweisungStunden) :
    eignung n tag = ja := by
  have h8 : decide (8 ≤ n.unterweisungStunden) = true := decide_eq_true h
  simp only [eignung, h0, h8, Bool.true_or, Bool.false_eq_true, ↓reduceIte, ofBool]
  cases oder (litB n.kaerntnerJahre tag.jahr)
    (und (litCKarten n.andereJahre tag.jahr) (ofBool (decide (4 ≤ n.kaerntenRechtStunden)))) <;> rfl

/-- Die Folge von drei Jahren in den neun vollen Jahren enthält drei Kartenjahre. -/
theorem dreiInFolge_zaehlt (jahre : List Nat) (a : Nat) (h : dreiInFolge jahre a 7 = true) :
    3 ≤ jahreMitKarte jahre a 9 := by
  simp only [dreiInFolge, List.any_eq_true, List.mem_range'_1, Bool.and_eq_true] at h
  obtain ⟨s, ⟨hs1, hs2⟩, ⟨h0, h1⟩, h2⟩ := h
  have hsplit : List.range' a 9 = List.range' a (s - a) ++ (List.range' s 3 ++ List.range' (s + 3) (a + 6 - s)) := by
    have e1 : List.range' s 3 ++ List.range' (s + 3) (a + 6 - s) = List.range' s (3 + (a + 6 - s)) := by
      rw [List.range'_append_1]
    have e2 : List.range' a (s - a) ++ List.range' s (3 + (a + 6 - s)) = List.range' a ((s - a) + (3 + (a + 6 - s))) := by
      have e := @List.range'_append_1 a (s - a) (3 + (a + 6 - s))
      rwa [show a + (s - a) = s by omega] at e
    rw [e1, e2]
    congr 1
    omega
  have hmitte : (List.range' s 3).countP (fun j => jahre.contains j) = 3 := by
    have h : (List.range' s 3).countP (fun j => jahre.contains j) = (List.range' s 3).length := by
      rw [List.countP_eq_length]
      intro x hx
      rw [List.mem_range'_1] at hx
      have : x = s ∨ x = s + 1 ∨ x = s + 2 := by omega
      rcases this with rfl | rfl | rfl <;> assumption
    simpa using h
  unfold jahreMitKarte
  rw [hsplit, List.countP_append, List.countP_append, hmitte]
  omega

/-- § 26 Abs 5 lit b und c: Wer die Folge nach lit c sicher hat, erfüllt mit denselben Jahren auch die Zahl nach lit b. -/
theorem litC_folgt_litB (jahre : List Nat) (antragsjahr : Nat)
    (hc : litCKarten jahre antragsjahr = ja) : litB jahre antragsjahr = ja := by
  have hd : dreiInFolge jahre (antragsjahr - 9) 7 = true := by
    unfold litCKarten at hc
    split at hc
    · assumption
    · split at hc <;> exact absurd hc (by simp)
  simp [litB, dreiInFolge_zaehlt jahre _ hd]

/-- Antrag 2026: die Jahre 2016 und 2026 liegen nur teilweise im Fenster, deshalb `offen`; 2017 bis 2019 zählen sicher,
2015 gar nicht. -/
theorem litB_rand :
    litB [2016, 2017, 2018] 2026 = offen ∧ litB [2017, 2018, 2019] 2026 = ja ∧ litB [2015, 2017, 2018] 2026 = nein ∧
    litB [2017, 2018, 2026] 2026 = offen := by
  decide

example : litCKarten [2017, 2018, 2019] 2026 = ja := by decide
example : litCKarten [2016, 2017, 2018] 2026 = offen := by decide
example : litCKarten [2017, 2019, 2021] 2026 = nein := by decide
example : litB [2017, 2019, 2021] 2026 = ja := by decide
example : litB [2017, 2018, 2019] 2026 = ja := litC_folgt_litB _ _ (by decide)

/-- Antrag ohne jeden Nachweis. -/
def musterNachweis : Nachweis :=
  { unterweisungStunden := 0, kaerntnerJahre := [], andereJahre := [], kaerntenRechtStunden := 0, beruf := none,
    studium := false }

example : eignung musterNachweis ⟨2026, 5, 1⟩ = nein := by decide
example : eignung { musterNachweis with unterweisungStunden := 8 } ⟨2026, 5, 1⟩ = ja := by decide
example : eignung { musterNachweis with unterweisungStunden := 7 } ⟨2026, 5, 1⟩ = nein := by decide
example : eignung { musterNachweis with andereJahre := [2020, 2021, 2022], kaerntenRechtStunden := 4 } ⟨2026, 5, 1⟩ = ja := by
  decide
example : eignung { musterNachweis with andereJahre := [2020, 2021, 2022], kaerntenRechtStunden := 3 } ⟨2026, 5, 1⟩ = nein := by
  decide
example : eignung { musterNachweis with beruf := some .foerster } ⟨2026, 5, 1⟩ = ja := by decide
example : eignung { musterNachweis with unterweisungStunden := 8 } ⟨2010, 8, 2⟩ = offen := by decide
example : eignung { musterNachweis with unterweisungStunden := 8 } ⟨2026, 5, 1⟩ = ja :=
  eignung_unterweisung _ _ (by decide) (by decide)

/-! ## § 26 Abs 3, § 29: Verlässlichkeit und Entziehung -/

/-- Die Tatsachen zu den drei Ausschlussgründen des § 26 Abs 3. -/
structure Vorleben where
  /-- lit a: rechtskräftige Verurteilung nach § 137, § 138 oder § 140 StGB. -/
  verurteilt137bis140 : Bool
  /-- lit a: die Verurteilung ist getilgt. -/
  getilgt : Bool
  /-- lit a: sie unterliegt der beschränkten Auskunft nach § 6 Tilgungsgesetz. -/
  beschraenkteAuskunft : Bool
  /-- lit b: bestraft wegen einer Übertretung fischerei-, naturschutz- oder tierschutzrechtlicher Vorschriften, durch die gegen
  die Weidgerechtigkeit verstoßen wurde. -/
  bestraftGegenWeidgerechtigkeit : Bool
  /-- lit c: wiederholt wegen anderer solcher Übertretungen bestraft. -/
  wiederholtBestraft : Bool
  /-- lit a und c: die neuerliche Begehung ist nach Eigenart und Persönlichkeit zu befürchten. -/
  rueckfallBefuerchtet : Wertung := .offen

/-- § 26 Abs 3: Ist die Person „keinesfalls“ als verlässlich anzusehen? `nein` heißt nur, dass keiner der drei Gründe vorliegt,
nicht, dass die Verlässlichkeit bejaht ist. -/
def keinesfallsVerlaesslich (v : Vorleben) : Wertung :=
  oder (und (ofBool (v.verurteilt137bis140 && !v.getilgt && !v.beschraenkteAuskunft)) v.rueckfallBefuerchtet)
    (oder (ofBool v.bestraftGegenWeidgerechtigkeit) (und (ofBool v.wiederholtBestraft) v.rueckfallBefuerchtet))

/-- § 26 Abs 3 lit b braucht keine Befürchtung: Eine Bestrafung mit Verstoß gegen die Weidgerechtigkeit schließt immer aus. -/
theorem keinesfallsVerlaesslich_litB (v : Vorleben) (h : v.bestraftGegenWeidgerechtigkeit = true) :
    keinesfallsVerlaesslich v = ja := by
  obtain ⟨a, g, b, c, d, w⟩ := v
  subst h
  cases a <;> cases g <;> cases b <;> cases d <;> cases w <;> rfl

/-- § 26 Abs 3 lit a: Ist die Verurteilung getilgt, trägt lit a nichts mehr bei. -/
theorem keinesfallsVerlaesslich_getilgt (v : Vorleben) (hb : v.bestraftGegenWeidgerechtigkeit = false)
    (hw : v.wiederholtBestraft = false) (hg : v.getilgt = true) : keinesfallsVerlaesslich v = nein := by
  obtain ⟨a, g, b, c, d, w⟩ := v
  subst hb hw hg
  cases a <;> cases b <;> cases w <;> rfl

/-- Unbescholten. -/
def musterVorleben : Vorleben :=
  { verurteilt137bis140 := false, getilgt := false, beschraenkteAuskunft := false, bestraftGegenWeidgerechtigkeit := false,
    wiederholtBestraft := false }

example : keinesfallsVerlaesslich musterVorleben = nein := by decide
example : keinesfallsVerlaesslich { musterVorleben with verurteilt137bis140 := true } = offen := by decide
example : keinesfallsVerlaesslich { musterVorleben with verurteilt137bis140 := true, rueckfallBefuerchtet := ja } = ja := by
  decide
example : keinesfallsVerlaesslich
    { musterVorleben with verurteilt137bis140 := true, beschraenkteAuskunft := true, rueckfallBefuerchtet := ja } = nein := by
  decide
example : keinesfallsVerlaesslich { musterVorleben with wiederholtBestraft := true, rueckfallBefuerchtet := nein } = nein := by
  decide

/-- § 29 Satz 1: Muss die Karte entzogen werden? `verlaesslichkeitWeggefallen` (nachträglich, § 26 Abs 3 und die
Verlässlichkeit nach Abs 1) ist eine Wertung, `grundLitAB` das nachträgliche Hervorkommen eines Verweigerungsgrundes nach § 27
lit a oder b. -/
def mussEntziehen (verlaesslichkeitWeggefallen : Wertung) (grundLitAB : Bool) : Wertung :=
  oder verlaesslichkeitWeggefallen (ofBool grundLitAB)

/-- § 29: Ein nachträglich hervorgekommener Grund nach § 27 lit a oder b verpflichtet zur Entziehung, gleich wie die
Verlässlichkeit bewertet ist. -/
theorem mussEntziehen_litAB (w : Wertung) : mussEntziehen w true = ja := by cases w <;> rfl

/-- § 29 Satz 2: Ist der Erwerb einer Jahres- oder Gastkarte während der Entziehung gesperrt? `tag` ist der Tag des Erwerbs,
`entzogenBis` der letzte Tag der Entziehung (`none`: nicht entzogen). Vor dem 23. September 2022 `none`. -/
def erwerbGesperrt (entzogenBis : Option Datum) (tag : Datum) : Option Bool :=
  if Datum.lt tag ⟨2022, 9, 23⟩ then none
  else some (match entzogenBis with
    | none => false
    | some ende => Datum.le tag ende)

/-- § 29 Satz 2: Ohne Entziehung keine Sperre nach dieser Regel. -/
theorem erwerbGesperrt_ohne (tag : Datum) (h : Datum.lt tag ⟨2022, 9, 23⟩ = false) :
    erwerbGesperrt none tag = some false := by
  simp [erwerbGesperrt, h]

example : erwerbGesperrt (some ⟨2027, 3, 31⟩) ⟨2027, 3, 31⟩ = some true := by decide
example : erwerbGesperrt (some ⟨2027, 3, 31⟩) ⟨2027, 4, 1⟩ = some false := by decide
example : erwerbGesperrt (some ⟨2027, 3, 31⟩) ⟨2022, 9, 22⟩ = none := by decide
example : mussEntziehen nein false = nein := by decide
example : mussEntziehen offen false = offen := by decide

/-! ## § 30: Fischergastkarte -/

/-- § 30 Abs 2: die beiden Geltungsdauern. -/
inductive Dauer where
  /-- Eine Woche. -/
  | eineWoche
  /-- Vier Wochen. -/
  | vierWochen
  deriving DecidableEq, Repr

/-- Die Dauer in Tagen. -/
def Dauer.tage : Dauer → Nat
  | .eineWoche => 7
  | .vierWochen => 28

/-- § 30 Abs 2: Gilt die Gastkarte am Tag `tag`, weitergegeben am Tag `weitergabe`? Die ersten `tage` Kalendertage ab der
Weitergabe `ja`; der Tag genau eine bzw. vier Wochen danach `offen`; sonst `nein`. Vor dem 3. August 2010 `offen`. -/
def gastGueltigKtn (d : Dauer) (weitergabe tag : Datum) : Wertung :=
  if ktnVorStand weitergabe then offen
  else if Datum.lt tag weitergabe then nein
  else if Datum.lt tag (Datum.plusTage weitergabe d.tage) then ja
  else if tag == Datum.plusTage weitergabe d.tage then offen
  else nein

/-- § 30 Abs 2: Vor der Weitergabe gilt die Karte nicht. -/
theorem gastGueltigKtn_vorher (d : Dauer) (w t : Datum) (h0 : ktnVorStand w = false) (h : Datum.lt t w = true) :
    gastGueltigKtn d w t = nein := by
  simp [gastGueltigKtn, h0, h]

/-- § 30 Abs 2: eine Woche ab 1. Juni 2026: der 7. Juni ist gedeckt, der 8. (gleicher Wochentag) offen, der 9. nicht. -/
theorem gastGueltigKtn_letzter_tag :
    gastGueltigKtn .eineWoche ⟨2026, 6, 1⟩ ⟨2026, 6, 7⟩ = ja ∧
    gastGueltigKtn .eineWoche ⟨2026, 6, 1⟩ ⟨2026, 6, 8⟩ = offen ∧
    gastGueltigKtn .eineWoche ⟨2026, 6, 1⟩ ⟨2026, 6, 9⟩ = nein := by
  decide +kernel

example : gastGueltigKtn .vierWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 28⟩ = ja := by decide +kernel
example : gastGueltigKtn .vierWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 29⟩ = offen := by decide +kernel
example : gastGueltigKtn .vierWochen ⟨2026, 6, 1⟩ ⟨2026, 6, 30⟩ = nein := by decide +kernel
example : gastGueltigKtn .eineWoche ⟨2026, 6, 1⟩ ⟨2026, 6, 1⟩ = ja := by decide +kernel
example : gastGueltigKtn .eineWoche ⟨2026, 6, 1⟩ ⟨2026, 5, 31⟩ = nein :=
  gastGueltigKtn_vorher _ _ _ (by decide) (by decide)

/-- § 30 Abs 1: Darf die Gastkarte weitergegeben werden? Das Gesetz verweist auf die Verweigerungsgründe des § 27 lit a und b
(Alter und Zustimmung des gesetzlichen Vertreters). -/
def gastWeitergabeW (geb tag : Datum) (zustimmung : Bool) : Wertung := nicht (litABVerweigernW geb tag zustimmung)

/-- § 30 Abs 1 und § 27 lit a, b: Die Gastkarte darf genau dann weitergegeben werden, wenn die Jahreskarte aus diesen Gründen
nicht zu verweigern wäre; offen bleibt offen. -/
theorem gastWeitergabeW_ja_gdw (geb tag : Datum) (z : Bool) :
    gastWeitergabeW geb tag z = ja ↔ litABVerweigernW geb tag z = nein := by
  unfold gastWeitergabeW
  cases litABVerweigernW geb tag z <;> simp [nicht]

example : gastWeitergabeW ⟨2017, 5, 15⟩ ⟨2026, 6, 1⟩ true = nein := by decide
example : gastWeitergabeW ⟨2014, 5, 15⟩ ⟨2026, 6, 1⟩ true = ja := by decide
example : gastWeitergabeW ⟨2014, 5, 15⟩ ⟨2026, 6, 1⟩ false = nein := by decide

/-- § 30 Abs 6: Ist eine Untersagung von `monate` Monaten zulässig? Sie setzt eine rechtskräftige Bestrafung wegen
Übertretung der Vorschriften über die Gastkarten voraus und darf drei Jahre nicht übersteigen (sie ist Ermessen, „kann“). -/
def untersagungZulaessig (rechtskraeftigBestraft : Bool) (monate : Nat) : Bool :=
  rechtskraeftigBestraft && decide (monate ≤ 36)

/-- § 30 Abs 6: Ohne rechtskräftige Bestrafung ist keine Untersagung zulässig, mit ihr höchstens 36 Monate. -/
theorem untersagungZulaessig_gdw (b : Bool) (m : Nat) : untersagungZulaessig b m = true ↔ b = true ∧ m ≤ 36 := by
  simp [untersagungZulaessig]

example : untersagungZulaessig true 36 = true := by decide
example : untersagungZulaessig true 37 = false := by decide
example : untersagungZulaessig false 1 = false := by decide

/-- § 30 Abs 5: Meldung der im Jahr `jahr` ausgegebenen Gastkarten, „innerhalb von vier Wochen nach Ablauf des
Kalenderjahres“: rechnerisch bis 28. Jänner; ob ein freier Tag verschiebt, ist offen, wenn die Regeln auseinandergehen. -/
def meldungRechtzeitig (jahr : Nat) (eingang : Datum) : Wertung := rechtzeitigAvgOderArt5 ⟨jahr + 1, 1, 28⟩ eingang

example : meldungRechtzeitig 2026 ⟨2027, 1, 28⟩ = ja := by decide +kernel
example : meldungRechtzeitig 2026 ⟨2027, 1, 29⟩ = nein := by decide +kernel
-- 28. Jänner 2024 ist ein Sonntag: der Montag ist noch rechtzeitig.
example : meldungRechtzeitig 2023 ⟨2024, 1, 29⟩ = ja := by decide +kernel
example : meldungRechtzeitig 2023 ⟨2024, 1, 30⟩ = nein := by decide +kernel

/-! ## §§ 28, 31 und die Verordnung: Abgaben -/

/-- Höhe der Jahresfischerkartenabgabe in Cent für das Kalenderjahr: 2023 nach § 28 Abs 3, 2024 bis 2027 nach § 1 K-FV 2024
(Stand 25. Dezember 2026). -/
def jahresabgabeCent (jahr : Nat) : Option Nat :=
  if jahr == 2023 then some 3900
  else if 2024 ≤ jahr && jahr ≤ 2027 then some 4300
  else none

/-- Höhe der Fischergastkartenabgabe in Cent: 2023 nach § 31 Abs 2, 2024 bis 2027 nach § 2 K-FV 2024. -/
def gastabgabeCent (d : Dauer) (jahr : Nat) : Option Nat :=
  if jahr == 2023 then some (match d with | .eineWoche => 700 | .vierWochen => 1500)
  else if 2024 ≤ jahr && jahr ≤ 2027 then some (match d with | .eineWoche => 800 | .vierWochen => 1700)
  else none

/-- Seit 2024 gelten nach der Verordnung höhere Sätze als im Gesetz genannt. -/
theorem abgaben_verordnung :
    jahresabgabeCent 2023 = some 3900 ∧ jahresabgabeCent 2024 = some 4300 ∧
    gastabgabeCent .eineWoche 2024 = some 800 ∧ gastabgabeCent .vierWochen 2024 = some 1700 ∧
    gastabgabeCent .vierWochen 2023 = some 1500 := by
  decide

/-- Die Gastabgabe für vier Wochen ist in jedem Jahr, für das beide bekannt sind, mindestens das Doppelte der für eine
Woche und weniger als das Vierfache. -/
theorem gastabgabe_staffel (jahr a b : Nat) (ha : gastabgabeCent .eineWoche jahr = some a)
    (hb : gastabgabeCent .vierWochen jahr = some b) : 2 * a ≤ b ∧ b < 4 * a := by
  unfold gastabgabeCent at ha hb
  split at ha
  · simp_all; omega
  · split at ha
    · simp_all; omega
    · exact absurd ha (by simp)

example : jahresabgabeCent 2022 = none := by decide
example : jahresabgabeCent 2028 = none := by decide
example : gastabgabeCent .eineWoche 2028 = none := by decide
example : 2 * 800 ≤ 1700 ∧ 1700 < 4 * 800 := gastabgabe_staffel 2026 800 1700 (by decide) (by decide)

/-! ## § 25 Abs 2b, § 32: Fischen mit Behinderung, Erlaubnisschein -/

/-- § 25 Abs 2b: ohne eigene Karte in Begleitung. `keineEignungWegenBehinderung` ist die Voraussetzung in der Person,
`eigenerErlaubnisschein` ihr Fischereierlaubnisschein, `begleiterHandlungsfaehig` und `begleiterPapiere` (gültige Karte und
Erlaubnisschein) die Begleitperson. `nein` heißt nur, dass diese Ausnahme nicht greift. -/
def behinderungAusnahme (keineEignungWegenBehinderung eigenerErlaubnisschein begleiterHandlungsfaehig begleiterPapiere : Bool) :
    Bool :=
  keineEignungWegenBehinderung && eigenerErlaubnisschein && begleiterHandlungsfaehig && begleiterPapiere

/-- § 25 Abs 2b: Ohne eigenen Erlaubnisschein greift die Ausnahme nie. -/
theorem behinderungAusnahme_ohne_erlaubnisschein (b h p : Bool) : behinderungAusnahme b false h p = false := by
  cases b <;> simp [behinderungAusnahme]

/-- § 32 Abs 1: Darf der Fischereiausübungsberechtigte dieser Person die Erlaubnis erteilen? Nur Personen mit gültiger Karte
(lit a), Kinder von 7 bis unter 10 unter Aufsicht (lit b) und Personen nach Abs 1 lit c in Begleitung. -/
def erlaubnisErteilbar (alter : Nat) (gueltigeKarte unterAufsicht behinderungInBegleitung : Bool) : Bool :=
  gueltigeKarte || (decide (7 ≤ alter) && decide (alter < 10) && unterAufsicht) || behinderungInBegleitung

/-- § 32 Abs 1 lit b: Ohne Karte und ohne Behinderung bekommt nur ein Kind von 7 bis unter 10 unter Aufsicht die Erlaubnis. -/
theorem erlaubnisErteilbar_ohne_karte (alter : Nat) (a : Bool) :
    erlaubnisErteilbar alter false a false = true ↔ 7 ≤ alter ∧ alter < 10 ∧ a = true := by
  simp [erlaubnisErteilbar, and_assoc]

example : erlaubnisErteilbar 8 false true false = true := by decide
example : erlaubnisErteilbar 10 false true false = false := by decide
example : erlaubnisErteilbar 6 false true false = false := by decide
example : erlaubnisErteilbar 40 true false false = true := by decide
example : behinderungAusnahme true true true true = true := by decide
example : behinderungAusnahme true true true false = false := by decide

/-! ## § 63: Geldstrafen -/

/-- Ausgewählte Übertretungen nach § 63 Abs 1 und 2. -/
inductive Uebertretung where
  /-- Abs 1 lit l: Fischfang ohne gültige Jahres- oder Gastkarte. -/
  | ohneKarte
  /-- Abs 1 lit m: Gastkarte an eine Person weitergeben, bei der § 27 lit a oder b vorliegt. -/
  | gastkarteAnAusgeschlossene
  /-- Abs 1 lit o: Fang in der Schonzeit oder unter dem Mindestmaß ohne Ausnahmebewilligung. -/
  | schonzeit
  /-- Abs 1 lit v: während der Entziehung eine Karte erwerben. -/
  | erwerbTrotzEntzug
  /-- Abs 2 lit d: Karte oder Erlaubnisschein nicht mitführen oder nicht vorweisen. -/
  | nichtMitfuehren
  deriving DecidableEq, Repr

/-- § 63 Abs 3: Höchstbetrag der Geldstrafe in Cent. -/
def Uebertretung.hoechststrafeCent : Uebertretung → Nat
  | .ohneKarte | .gastkarteAnAusgeschlossene | .schonzeit | .erwerbTrotzEntzug => 400000
  | .nichtMitfuehren => 200000

/-- § 63: Höchststrafe am Tattag in Cent; `none` vor dem 23. September 2022 (frühere Tatbestände nicht verglichen).
Verjährung und Strafmündigkeit sind nicht geprüft. -/
def hoechststrafeCent (u : Uebertretung) (tattag : Datum) : Option Nat :=
  if Datum.lt tattag ⟨2022, 9, 23⟩ then none else some u.hoechststrafeCent

/-- § 63 Abs 5: Entziehung der Karte im Straferkenntnis, nur bei erschwerenden Umständen (Wertung) und höchstens drei Jahre
(„darf“, Ermessen). `nein` heißt unzulässig; `ja` heißt nur, dass die Grenzen eingehalten sind. -/
def entzugImStraferkenntnisZulaessig (erschwerend : Wertung) (monate : Nat) : Wertung :=
  und (ofBool (decide (monate ≤ 36))) erschwerend

/-- § 63 Abs 5: Mehr als 36 Monate sind nie zulässig. -/
theorem entzugImStraferkenntnis_ueber_drei_jahre (w : Wertung) (m : Nat) (h : 36 < m) :
    entzugImStraferkenntnisZulaessig w m = nein := by
  have h2 : ¬ m ≤ 36 := by omega
  cases w <;> simp [entzugImStraferkenntnisZulaessig, h2, ofBool, und]

example : hoechststrafeCent .ohneKarte ⟨2026, 6, 1⟩ = some 400000 := by decide
example : hoechststrafeCent .nichtMitfuehren ⟨2026, 6, 1⟩ = some 200000 := by decide
example : hoechststrafeCent .ohneKarte ⟨2022, 9, 22⟩ = none := by decide
example : entzugImStraferkenntnisZulaessig ja 36 = ja := by decide
example : entzugImStraferkenntnisZulaessig offen 12 = offen := by decide
example : entzugImStraferkenntnisZulaessig ja 37 = nein := entzugImStraferkenntnis_ueber_drei_jahre _ _ (by decide)

end AustrianLawLean.KtnFischG
