import AustrianLawLean.Grundlagen.Fristende

/-!
# Kärntner Parteienförderungsgesetz (K-PFG): Höchstsumme für die Wahlwerbung, Bericht, Verlust des Antragsrechts (§ 5)

Fassung: RIS, Landesrecht Kärnten, Kärntner Parteienförderungsgesetz - K-PFG (Gesetzesnummer `10000130`), konsolidierte Fassung vom
25. Dezember 2026. Dokumentnummer: § 5 (`LKT40021308`, seit 20. Oktober 2026; davor `LKT40008809`).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 5 Abs 1:** „Jede Wahlpartei darf für die Wahlwerbung zwischen dem Stichtag der Wahl und dem Wahltag zum Kärntner Landtag
  maximal 500.000 Euro aufwenden.“
* **§ 5 Abs 1 Satz 3 (Auszug):** „wobei Ausgaben eines Wahlwerbers für auf seine Person abgestimmte Wahlwerbung bis zu einem Betrag
  in der Höhe von 2.500 Euro für max. 36 Wahlwerber außer Betracht zu bleiben haben.“
* **§ 5 Abs 1a (Auszug):** „Als Ausgangswert ist der für Jänner 2013 verlautbarte Indexwert heranzuziehen. Die sich daraus
  ergebenden Beträge sind auf volle Euro aufzurunden.“
* **§ 5 Abs 3:** „Jede Landtagspartei, die an der Wahlwerbung teilgenommen hat, hat bis längstens drei Monate nach dem Wahltag der
  Kärntner Landesregierung einen detaillierten und durch einen Wirtschaftsprüfer beglaubigten Bericht über deren
  Wahlwerbungsausgaben vorzulegen.“
* **§ 5 Abs 4:** „Die Nichteinhaltung dieser Verpflichtung durch eine Landtagspartei führt zum Verlust des Antragsrechtes auf
  Gewährung der Landesförderung nach diesem Gesetz für die Dauer von einem Kalenderjahr.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Valorisierung nach Abs 1a gilt seit dem 20. Oktober 2026 (LGBl Nr 65/2026); für Ausschreibungen davor (ab 1. September 2013)
steht der Betrag von 500 000 Euro. Die Berichtspflicht trifft seit dem 1. September 2013 (`LKT40008809`) jede Landtagspartei
(davor, `LKT40008425`, jede Wahlpartei; nicht modelliert). Ob die
Novelle eine laufende Wahl erfasst, ist nicht geprüft; maßgeblich ist im Modell der Tag der Ausschreibung (Abs 1a) bzw. der Wahltag.
Frühere Ausschreibungen als 1. September 2013 sind nicht modelliert.

**Lesarten und Annahmen:**
* Der Verbraucherpreisindex ist eine Eingabe in Zehntelpunkten; „zum Zeitpunkt der Ausschreibung“ heißt der bei der Ausschreibung
  zuletzt verlautbarte Wert (Eingabe).
* Bei höchstens 36 Wahlwerbern mit eigener Werbung bleiben je Wahlwerber bis 2 500 Euro (valorisiert) außer Betracht. Bei mehr als
  36 sagt das Gesetz nicht, welche 36 es sind; dann gibt das Modell keinen Betrag.
* § 5 Abs 4 nennt nur „diese Verpflichtung“ (den Bericht nach Abs 3). Der VfGH liest ihn auch auf die Höchstsumme (siehe
  Spannungen); das Modell folgt dem VfGH.

## Rechtsprechung

Abfrage vom 25. Dezember 2026 (RIS, VfGH, VwGH, LVwG; ‚Parteienförderung Wahlwerbung‘).

* VfGH 11. 3. 2014, B 1302/2013 (ECLI:AT:VFGH:2014:B1302.2013), zu §§ 1 und 5 in der Fassung vor 2026: die Ausgabengrenze ist eine
  Bedingung der Förderung; »Werden höhere Ausgaben für die Wahlwerbung getätigt oder wird der beglaubigte Bericht nicht vorgelegt,
  besteht für die Dauer von einem Jahr kein Antragsrecht auf eine Parteienförderung (§5 Abs4).«

## Spannungen

### Der Verlust des Antragsrechts trifft nach dem VfGH auch die Überschreitung, der Wortlaut nennt nur eine Verpflichtung

**Art:** Höchstgericht

**Wortlaut:** § 5 Abs 4: „Die Nichteinhaltung dieser Verpflichtung durch eine Landtagspartei führt zum Verlust des Antragsrechtes“
(`LKT40021308`); Abs 4 folgt auf die Berichtspflicht des Abs 3.

**Rechtsprechung:** VfGH 11. 3. 2014, B 1302/2013: »Werden höhere Ausgaben für die Wahlwerbung getätigt oder wird der beglaubigte
Bericht nicht vorgelegt, besteht für die Dauer von einem Jahr kein Antragsrecht auf eine Parteienförderung (§5 Abs4).« (zur
damaligen Fassung)

**Modell:** `antragsrechtVerloren` folgt dem VfGH; `ktnUeberschreitung_nur_vfgh` zeigt, dass sich die Lesarten bei fristgerechtem
Bericht und überschrittener Summe unterscheiden.

## Befunde

* **Außer Betracht bleiben höchstens 2 500 Euro je Wahlwerber (`ktnPersonenwerbung_deckel`).**
* **Mit dem gleichen Index wie Jänner 2013 bleibt es bei 500 000 Euro (`ktnGrenze_basisindex`), mit höherem Index wird aufgerundet.**

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 K-PFG: Höchstsumme samt Valorisierung, Wahlwerbung einzelner Wahlwerber, Bericht, Verlust des Antragsrechts | `ktnPersonenwerbung_deckel`, `ktnUeberschreitung_nur_vfgh`

namespace AustrianLawLean.KtnPFG.Wahlwerbung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 5 Abs 1a: Betrag in Euro, `basis` mit dem Index bei Ausschreibung (`index`) gegenüber Jänner 2013 (`index2013`), auf volle
Euro aufgerundet. Indexwerte in Zehntelpunkten. -/
def valorisiertEuro (basis index2013 index : Nat) : Nat :=
  (basis * index + index2013 - 1) / index2013

/-- Ab diesem Tag rechnet das Modell § 5. -/
def geltungsbeginn : Datum := ⟨2013, 9, 1⟩

/-- § 5 Abs 1 und 1a: die Betragsgrenzen in Cent bei Ausschreibung am `ausschreibung`, hier für den Grundbetrag `basisEuro`
(500 000 oder 2 500). `none`: vor dem 1. September 2013 oder ohne Indexwert. -/
def grenzeCent (basisEuro : Nat) (ausschreibung : Datum) (index2013 index : Nat) : Option Nat :=
  if Datum.lt ausschreibung geltungsbeginn then none
  else if Datum.lt ausschreibung ⟨2026, 10, 20⟩ then some (100 * basisEuro)
  else if index2013 = 0 then none
  else some (100 * valorisiertEuro basisEuro index2013 index)

/-- Summe einer Liste von Beträgen. -/
def summe : List Nat → Nat
  | [] => 0
  | x :: xs => x + summe xs

/-- Ausgaben einer Wahlpartei (oder mehrerer Parteien mit demselben Wahlvorschlag). -/
structure Ausgaben where
  /-- § 5 Abs 1 Satz 2: Wahlwerbungsausgaben der unterstützenden Parteien, je Partei in Cent (ohne Personenwerbung der Wahlwerber; sonstige
      Ausgaben einzelner Wahlwerber sind hier mitzuzählen). -/
  parteien : List Nat
  /-- § 5 Abs 1 Satz 3: je Wahlwerber die Ausgaben für auf seine Person abgestimmte Wahlwerbung in Cent. -/
  personenwerbung : List Nat

/-- § 5 Abs 1 Satz 3: in die Höchstsumme einzurechnender Betrag der Personenwerbung. Je Wahlwerber bleiben bis `freiCent` außer
Betracht. `none`: mehr als 36 Wahlwerber mit eigenen Ausgaben; welche 36 gemeint sind, ist nicht geregelt. -/
def personenAnrechnung (freiCent : Nat) (werbung : List Nat) : Option Nat :=
  if (werbung.filter (· != 0)).length ≤ 36 then some (summe (werbung.map (· - freiCent))) else none

/-- § 5 Abs 1: die anzurechnende Gesamtsumme in Cent. -/
def angerechnet (freiCent : Nat) (a : Ausgaben) : Option Nat :=
  (personenAnrechnung freiCent a.personenwerbung).map (summe a.parteien + ·)

/-- § 5 Abs 1 und 1a: ist die Höchstsumme eingehalten? -/
def eingehalten (ausschreibung : Datum) (index2013 index : Nat) (a : Ausgaben) : Option Bool :=
  match grenzeCent 500000 ausschreibung index2013 index, grenzeCent 2500 ausschreibung index2013 index with
  | some g, some f => (angerechnet f a).map (fun x => decide (x ≤ g))
  | _, _ => none

/-- § 5 Abs 3: muss die Partei berichten? Jede Landtagspartei, die an der Wahlwerbung teilgenommen hat. `none`: Wahltag vor
dem 1. September 2013. -/
def berichtspflichtig (wahltag : Datum) (teilgenommen landtagspartei : Bool) : Option Bool :=
  if Datum.lt wahltag geltungsbeginn then none else some (teilgenommen && landtagspartei)

/-- § 5 Abs 3: ist der beglaubigte Bericht, der am `einlangen` einlangt, rechtzeitig (binnen drei Monaten nach dem Wahltag)? -/
def berichtRechtzeitig (wahltag einlangen : Datum) : Option Wertung :=
  if Datum.lt wahltag geltungsbeginn then none
  else some (rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate wahltag 3) einlangen)

/-- § 5 Abs 4 in der Lesart des VfGH (B 1302/2013): Verlust des Antragsrechts, wenn die Höchstsumme überschritten oder der Bericht
nicht (rechtzeitig) vorgelegt ist. **Annahme:** Es geht um eine Landtagspartei, die an der Wahlwerbung teilgenommen hat (§ 5 Abs 3, siehe `berichtspflichtig`). -/
def antragsrechtVerloren (ueberschritten : Bool) (berichtOk : Wertung) : Wertung :=
  if ueberschritten then .ja else berichtOk.nicht

/-- Die reine Wortlautlesart des § 5 Abs 4: nur der Bericht. **Annahme** wie bei `antragsrechtVerloren`: berichtspflichtige Landtagspartei. -/
def antragsrechtVerlorenWortlaut (berichtOk : Wertung) : Wertung :=
  berichtOk.nicht

/-! ## Sätze -/

/-- § 5 Abs 1: mit einem Index wie im Jänner 2013 bleibt es bei 500 000 Euro; mit 140 statt 100 Punkten sind es 700 000. -/
theorem ktnGrenze_basisindex :
    grenzeCent 500000 ⟨2028, 1, 1⟩ 1000 1000 = some 50000000 ∧ grenzeCent 500000 ⟨2028, 1, 1⟩ 1000 1400 = some 70000000 := by
  decide +kernel

/-- § 5 Abs 1a: auf volle Euro aufgerundet (2 500 Euro, Index 1 006 statt 1 000: 2 515 Euro; 1 001 statt 1 000: 2 502,50 → 2 503). -/
theorem ktnGrenze_aufrunden :
    valorisiertEuro 2500 1000 1006 = 2515 ∧ valorisiertEuro 2500 1000 1001 = 2503 := by
  decide

/-- § 5 Abs 1a: die Valorisierung gilt erst ab dem 20. Oktober 2026; davor bleibt es beim Grundbetrag, auch mit höherem Index. -/
theorem ktnGrenze_geltungsbeginn :
    grenzeCent 500000 ⟨2026, 10, 19⟩ 1000 1400 = some 50000000 ∧
    grenzeCent 500000 ⟨2026, 10, 20⟩ 1000 1400 = some 70000000 ∧
    grenzeCent 500000 ⟨2013, 8, 31⟩ 1000 1400 = none := by
  decide +kernel

/-- § 5 Abs 1 Satz 3: von der Personenwerbung eines Wahlwerbers bleiben höchstens 2 500 Euro (hier als `f` Cent) außer Betracht. -/
theorem ktnPersonenwerbung_deckel (f x : Nat) : personenAnrechnung f [x] = some (x - f) := by
  have h : ([x].filter (· != 0)).length ≤ 36 := Nat.le_trans (List.length_filter_le _ _) (by simp)
  simp only [personenAnrechnung, ite_eq_left h, List.map_cons, List.map_nil, summe, Nat.add_zero]

example : personenAnrechnung 250000 [250000] = some 0 ∧ personenAnrechnung 250000 [250001] = some 1 := by decide

/-- § 5 Abs 1 Satz 3: bei 36 Wahlwerbern wird gerechnet, bei 37 nicht. -/
theorem ktnPersonenwerbung_36 :
    personenAnrechnung 250000 (List.replicate 36 250000) = some 0 ∧
    personenAnrechnung 250000 (List.replicate 37 250000) = none := by
  decide

/-- § 5 Abs 1: die Grenze ist am Betrag von 500 000 Euro eingehalten, einen Cent darüber nicht; zwei Parteien mit demselben
Wahlvorschlag werden zusammengerechnet. -/
theorem ktnSumme_grenze :
    eingehalten ⟨2023, 1, 1⟩ 1000 1000 ⟨[50000000], []⟩ = some true ∧
    eingehalten ⟨2023, 1, 1⟩ 1000 1000 ⟨[50000001], []⟩ = some false ∧
    eingehalten ⟨2023, 1, 1⟩ 1000 1000 ⟨[30000000, 30000000], []⟩ = some false ∧
    eingehalten ⟨2023, 1, 1⟩ 1000 1000 ⟨[49900000], [350000]⟩ = some true ∧
    eingehalten ⟨2023, 1, 1⟩ 1000 1000 ⟨[49900001], [350000]⟩ = some false := by
  decide +kernel

/-- § 5 Abs 3: die drei Monate laufen bis zum selben Monatstag (Wahltag 5. März 2028: 5. Juni 2028, Pfingstmontag, also bis
6. Juni offen). -/
theorem ktnBericht_dreiMonate :
    berichtRechtzeitig ⟨2023, 3, 5⟩ ⟨2023, 6, 5⟩ = some .ja ∧ berichtRechtzeitig ⟨2023, 3, 5⟩ ⟨2023, 6, 6⟩ = some .nein ∧
    berichtRechtzeitig ⟨2028, 3, 5⟩ ⟨2028, 6, 6⟩ = some .offen ∧ berichtRechtzeitig ⟨2013, 3, 3⟩ ⟨2013, 4, 1⟩ = none := by
  decide +kernel

/-- § 5 Abs 3: die Pflicht trifft Landtagsparteien, die an der Wahlwerbung teilgenommen haben. -/
theorem ktnBerichtspflicht_geltungsbeginn :
    berichtspflichtig ⟨2023, 3, 5⟩ true false = some false ∧ berichtspflichtig ⟨2023, 3, 5⟩ true true = some true ∧
    berichtspflichtig ⟨2028, 3, 5⟩ false true = some false ∧ berichtspflichtig ⟨2013, 3, 3⟩ true true = none := by
  decide +kernel

/-- § 5 Abs 4: nach der Lesart des VfGH verliert die überschreitende Partei das Antragsrecht trotz fristgerechten Berichts;
nach dem reinen Wortlaut nicht. -/
theorem ktnUeberschreitung_nur_vfgh :
    antragsrechtVerloren true .ja = .ja ∧ antragsrechtVerlorenWortlaut .ja = .nein := by
  decide

/-- § 5 Abs 4: ohne Überschreitung stimmen beide Lesarten überein. -/
theorem ktnVerlust_ohne_ueberschreitung (b : Wertung) : antragsrechtVerloren false b = antragsrechtVerlorenWortlaut b := by
  rfl

example : antragsrechtVerloren false .nein = .ja ∧ antragsrechtVerloren false .offen = .offen := by decide

end AustrianLawLean.KtnPFG.Wahlwerbung
