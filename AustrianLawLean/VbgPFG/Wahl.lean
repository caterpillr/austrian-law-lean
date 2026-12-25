import AustrianLawLean.VbgPFG.Foerderung

/-!
# Vorarlberger Parteienförderungsgesetz (PFG): Zurechnung, Aufteilung, Wahljahr, Fraktionenförderung (§§ 2, 3, 5 bis 7)

Fassung: RIS, Landesrecht Vorarlberg, Parteienförderungsgesetz - PFG (Gesetzesnummer `20000031`), konsolidierte Fassung vom
25. Dezember 2026. Dokumentnummern: § 2 (`LVB40000453`), § 3 (`LVB40042917`), § 5 (`LVB40000456`), § 6 (`LVB40000457`),
§ 7 (`LVB40042918`, Fassung LGBl.Nr. 69/2022).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 2 Abs 2 (Auszug):** „Die Zurechnung endet, wenn die Person aus der Landtagsfraktion ihrer Partei (§ 6 Abs. 1 der
  Geschäftsordnung für den Vorarlberger Landtag) durch schriftliche Erklärung gegenüber dem Landtagspräsidenten oder der
  Landtagspräsidentin austritt. Ein Austritt kann auf gleiche Weise widerrufen werden.“
* **§ 3 Abs 3 (Auszug):** „unterlässt eine Partei eine Antragstellung nach § 4 Abs. 1, so ist bei der Aufteilung der Beträge dennoch
  so vorzugehen, als ob die Partei fristgerecht einen Antrag gestellt hätte.“
* **§ 5 Abs 1 (Auszug):** „so ist der Parteienförderung bis Ende des Monats, in dem sich der neue Landtag konstituiert, das alte und
  ab Beginn des Folgemonats das neue Wahlergebnis zu Grunde zu legen.“
* **§ 5 Abs 2:** „Bei der Neuberechnung nach Abs. 1 ist der § 3 Abs. 2 und 3 mit der Maßgabe anzuwenden, dass für jeden Monat ein
  Zwölftel gebührt.“
* **§ 6 Abs 1 (Auszug):** „so ist sie ab dem auf das Ausscheiden folgenden Monat bei der Berechnung der Förderung an diese Partei
  gemäß § 3 Abs. 2 (Sockelbetrag) nicht mehr zu berücksichtigen.“
* **§ 7 Abs 2 (Auszug):** „Eine Landtagsfraktion mit einem oder zwei Mitgliedern erhält für jedes ihr zugehörige Mitglied monatlich
  im Vorhinein 27 % der Berechnungsgrundlage. Einer Landtagsfraktion mit drei oder mehr Mitgliedern gebühren 360 % der
  Berechnungsgrundlage.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§§ 5 und 6 gelten in der modellierten Fassung seit 1. Jänner 2013 (§ 2 ebenso). § 7 Abs 2 nennt dieselben Prozentsätze schon vor
dem 1. Jänner 2023; die Berechnungsgrundlage (‚Gehaltsklasse 17, Gehaltsstufe 3‘ des Schemas alt) ist eine Eingabe.

**Lesarten und Annahmen:**
* § 2 Abs 2: Ein widerrufener Austritt wirkt wie kein Austritt; ab wann, ist nicht geregelt (eine Momentaufnahme).
* § 5: Monate sind 1 bis 12; `monat` ist der Monat der Konstituierung. Der Jahresbetrag wird in Zwölfteln aus altem und neuem
  Jahresbetrag gemischt und auf ganze Cent abgerundet (die Rundung ist nicht geregelt). § 5 Abs 1 Satz 2 (unveränderte Bemessung
  des Stimmenanteils) ist Sache des neuen Jahresbetrags, den der Aufrufer angibt.
* § 7 Abs 2: Die Erhöhung auf 370 % für nicht in der Landesregierung vertretene Fraktionen gilt nur dem Grundbetrag für drei oder
  mehr Mitglieder. Zur Verfügung gestellte Bedienstete mindern um 100 % der Grundlage je Vollbeschäftigten (Summe der
  Beschäftigungsausmaße in Prozent); mehr als den Betrag zu mindern, ist nicht geregelt, das Modell schneidet bei null ab.
* § 5 Abs 4 Satz 2: Die Rückzahlung, wenn eine Verrechnung nicht möglich ist, ist nicht modelliert (`abrechnung` gibt dann
  `verrechnung`).

## Befunde

* **Eine Fraktion mit drei Mitgliedern bekommt mehr als das Sechsfache einer mit zweien (`vbgFraktion_sprung`):** 360 % statt 54 %.
* **Mehr Mitglieder senken den Anspruch nie, wenn sonst alles gleich bleibt (`vbgFraktion_monoton`).**
* **Wer keinen Antrag stellt, mindert die Anteile der anderen nicht und erhöht sie auch nicht (`vbgAnteil_unabhaengig_vom_antrag`).**

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 5, 6, 7 PFG Vorarlberg: Zurechnung, Aufteilung ohne Antrag, Wahljahr, Fraktionenförderung | `vbgFraktion_monoton`, `vbgFraktion_sprung`

namespace AustrianLawLean.VbgPFG.Wahl

open AustrianLawLean.VbgPFG.Foerderung (Partei anspruch)

/-! ## § 2 Abs 2 Zurechnung -/

/-- § 2 Abs 2: wird die abgeordnete Person der Partei zugerechnet? Sie hat auf dem Wahlvorschlag kandidiert und ist nicht
(ohne Widerruf) aus der Fraktion ausgetreten. -/
def zugerechnet (kandidiert ausgetreten widerrufen : Bool) : Bool :=
  kandidiert && (!ausgetreten || widerrufen)

/-! ## § 3 Abs 3 Aufteilung -/

/-- Eine nach § 2 anspruchsberechtigte Partei mit ihrem Antrag. -/
structure Antragslage where
  partei : Partei
  /-- § 4 Abs 1: fristgerechter Antrag. -/
  beantragt : Bool

/-- Summe der gültigen Stimmen aller Parteien nach § 2, gleich ob sie beantragt haben. -/
def stimmenNenner : List Antragslage → Nat
  | [] => 0
  | a :: rest => (if anspruch a.partei then a.partei.stimmen else 0) + stimmenNenner rest

/-- § 3 Abs 3: der Anteil am Rest (in Cent, abgerundet) einer Partei in der Liste. `none`: keine Stimmen. Eine Partei ohne
Antrag erhält nichts, zählt aber im Nenner. -/
def anteilCent (rest : Nat) (alle : List Antragslage) (a : Antragslage) : Option Nat :=
  if stimmenNenner alle = 0 then none
  else if a.beantragt && anspruch a.partei then some (rest * a.partei.stimmen / stimmenNenner alle)
  else some 0

/-! ## §§ 5 und 6 Wahljahr und Austritt -/

/-- §§ 5, 6 und die Prozentsätze des § 7 Abs 2 werden seit dem 1. Jänner 2013 gerechnet. -/
def geltungsbeginn : AustrianLawLean.Grundlagen.Datum := ⟨2013, 1, 1⟩

/-- § 5 Abs 1 und 2: Jahresbetrag im Wahljahr in Cent: bis Ende des Konstituierungsmonats (1 bis 12) das alte, danach das neue
Ergebnis, je Monat ein Zwölftel. `none`: kein gültiger Monat. -/
def wahljahrBetragCent (jahr alt neu monat : Nat) : Option Nat :=
  if jahr < geltungsbeginn.jahr ∨ monat = 0 ∨ 12 < monat then none else some ((alt * monat + neu * (12 - monat)) / 12)

/-- § 5 Abs 4: was geschieht mit dem Übergenuss? -/
inductive Uebergenuss where
  /-- Kein Übergenuss. -/
  | keiner
  /-- Die Partei scheidet aus und erhält keine Förderung mehr: Rückzahlung (Abs 4 Satz 1). -/
  | rueckzahlung (cent : Nat)
  /-- Verrechnung mit der Förderung folgender Jahre (Satz 2). -/
  | verrechnung (cent : Nat)
  /-- Nachzahlung der fehlenden Förderung (Satz 3). -/
  | nachzahlung (cent : Nat)
  deriving DecidableEq

/-- § 5 Abs 4: aus dem bereits Erhaltenen, dem neu festgesetzten Betrag und der Frage, ob noch eine Förderung zusteht
(`weiterGefoerdert`). -/
def abrechnung (erhalten neu : Nat) (weiterGefoerdert : Bool) : Uebergenuss :=
  if neu < erhalten then
    if weiterGefoerdert then .verrechnung (erhalten - neu) else .rueckzahlung (erhalten - neu)
  else if erhalten < neu then .nachzahlung (neu - erhalten)
  else .keiner

/-- § 6 Abs 1: Abgeordnete, die im Monat `monat` noch für den Sockelbetrag zählen; `austritte` sind die Austrittsmonate
(`m < monat` heißt, der Austritt wirkt: ab dem folgenden Monat). `none`: mehr Austritte als Mandate. -/
def sockelAbgeordnete (mandate : Nat) (austritte : List Nat) (monat : Nat) : Option Nat :=
  if mandate < austritte.length then none else some (mandate - (austritte.filter (fun m => decide (m < monat))).length)

/-! ## § 7 Abs 2 Fraktionenförderung -/

/-- § 7 Abs 2: Prozentsatz der Berechnungsgrundlage für die Fraktion, ohne Abzug. `none`: keine Mitglieder. -/
def prozent (mitglieder : Nat) (inLandesregierung : Bool) : Option Nat :=
  if mitglieder = 0 then none
  else if mitglieder ≤ 2 then some (27 * mitglieder)
  else some ((if inLandesregierung then 360 else 370) + 27 * (mitglieder - 8))

/-- § 7 Abs 2: Monatsbetrag in Hundertstel Cent: Prozentsatz abzüglich der zur Verfügung gestellten Bediensteten (Summe ihrer
Beschäftigungsausmaße in Prozent), mal Grundlage in Cent. **Annahme:** Die Fraktion hat nicht nach § 9 Abs 3 auf ihre Ansprüche verzichtet. -/
def fraktionBetragHundertstelCent (stichtag : AustrianLawLean.Grundlagen.Datum) (grundlageCent mitglieder : Nat)
    (inLandesregierung : Bool) (bedienstetenProzent : Nat) : Option Nat :=
  if AustrianLawLean.Grundlagen.Datum.lt stichtag geltungsbeginn then none else
  (prozent mitglieder inLandesregierung).map (fun p => (p - bedienstetenProzent) * grundlageCent)

/-! ## Sätze -/

/-- § 2 Abs 2: Austritt beendet die Zurechnung, der Widerruf stellt sie wieder her; ohne Kandidatur nie. -/
theorem vbgZurechnung :
    zugerechnet true false false = true ∧ zugerechnet true true false = false ∧ zugerechnet true true true = true ∧
    zugerechnet false false false = false := by
  decide

/-- § 3 Abs 3 zweiter Halbsatz: der Nenner hängt nicht davon ab, wer beantragt hat. -/
theorem vbgNenner_unabhaengig_vom_antrag (l : List Antragslage) :
    stimmenNenner (l.map fun a => { a with beantragt := true }) = stimmenNenner l := by
  induction l with
  | nil => rfl
  | cons a t ih => simp [stimmenNenner, ih]

/-- § 3 Abs 3: der Anteil einer Partei hängt nicht davon ab, wer in der Liste beantragt hat, für jede Liste. -/
theorem vbgAnteil_unabhaengig_vom_antrag (rest : Nat) (l : List Antragslage) (a : Antragslage) (f : Antragslage → Bool) :
    anteilCent rest (l.map fun x => { x with beantragt := f x }) a = anteilCent rest l a := by
  have h : stimmenNenner (l.map fun x => { x with beantragt := f x }) = stimmenNenner l := by
    induction l with
    | nil => rfl
    | cons b t ih => simp [stimmenNenner, ih]
  unfold anteilCent
  rw [h]

example : anteilCent 1000 (([⟨⟨true, 3, 60⟩, true⟩, ⟨⟨true, 3, 40⟩, false⟩] : List Antragslage).map fun x => { x with beantragt := true })
    ⟨⟨true, 3, 60⟩, true⟩ = some 600 := by decide

/-- § 3 Abs 3: ob die zweite Partei beantragt, ändert den Anteil der ersten nicht. -/
theorem vbgAnteil_ohne_antrag :
    anteilCent 1000 [⟨⟨true, 3, 60⟩, true⟩, ⟨⟨true, 3, 40⟩, false⟩] ⟨⟨true, 3, 60⟩, true⟩ = some 600 ∧
    anteilCent 1000 [⟨⟨true, 3, 60⟩, true⟩, ⟨⟨true, 3, 40⟩, true⟩] ⟨⟨true, 3, 60⟩, true⟩ = some 600 ∧
    anteilCent 1000 [⟨⟨true, 3, 60⟩, true⟩, ⟨⟨true, 3, 40⟩, false⟩] ⟨⟨true, 3, 40⟩, false⟩ = some 0 := by
  decide

/-- § 5 Abs 2: bei Konstituierung im Oktober zählen zehn Zwölftel alt und zwei neu; im Dezember alles alt. -/
theorem vbgWahljahr_monate :
    wahljahrBetragCent 2024 1200 600 10 = some 1100 ∧ wahljahrBetragCent 2024 1200 600 12 = some 1200 ∧
    wahljahrBetragCent 2024 1200 600 0 = none ∧ wahljahrBetragCent 2024 1200 600 13 = none ∧
    wahljahrBetragCent 2009 1200 600 10 = none := by
  decide

/-- § 5 Abs 1: bleibt das Ergebnis gleich, bleibt der Jahresbetrag gleich, in welchem Monat auch immer. -/
theorem vbgWahljahr_gleich (j x m : Nat) (hj : 2013 ≤ j) (h0 : 0 < m) (h : m ≤ 12) :
    wahljahrBetragCent j x x m = some x := by
  have hg : geltungsbeginn.jahr = 2013 := rfl
  unfold wahljahrBetragCent
  split
  · omega
  · have : x * m + x * (12 - m) = x * 12 := by rw [← Nat.mul_add, Nat.add_sub_cancel' h]
    simp [this]

example : wahljahrBetragCent 2024 700 700 5 = some 700 := vbgWahljahr_gleich 2024 700 5 (by decide) (by decide) (by decide)

/-- § 5 Abs 4: wer ausscheidet, zahlt zurück; wer weiter gefördert wird, bekommt den Übergenuss verrechnet; wer zu wenig
erhalten hat, bekommt nachgezahlt. -/
theorem vbgAbrechnung :
    abrechnung 900 0 false = .rueckzahlung 900 ∧ abrechnung 900 700 true = .verrechnung 200 ∧
    abrechnung 500 700 true = .nachzahlung 200 ∧ abrechnung 700 700 true = .keiner := by
  decide

/-- § 6 Abs 1: ein Austritt im März zählt bis einschließlich März, ab April nicht mehr (Sockel ab drei Abgeordneten). -/
theorem vbgSockelmonat :
    sockelAbgeordnete 3 [3] 3 = some 3 ∧ sockelAbgeordnete 3 [3] 4 = some 2 ∧
    sockelAbgeordnete 1 [3] 4 = some 0 ∧ sockelAbgeordnete 1 [3, 5] 4 = none := by
  decide

/-- § 7 Abs 2: Sprung von zwei auf drei Mitglieder (54 % auf 360 % in der Regierung). -/
theorem vbgFraktion_sprung : prozent 2 true = some 54 ∧ prozent 3 true = some 360 ∧ prozent 3 false = some 370 := by
  decide

/-- § 7 Abs 2: ab dem neunten Mitglied je 27 % mehr. -/
theorem vbgFraktion_neun : prozent 8 true = some 360 ∧ prozent 9 true = some 387 ∧ prozent 9 false = some 397 := by
  decide

/-- § 7 Abs 2: mehr Mitglieder senken den Prozentsatz nicht (gleiche Regierungsbeteiligung). -/
theorem vbgFraktion_monoton (r : Bool) (n m : Nat) (hn : 0 < n) (h : n ≤ m) :
    ∃ p q, prozent n r = some p ∧ prozent m r = some q ∧ p ≤ q := by
  unfold prozent
  have h0 : n ≠ 0 := by omega
  have h1 : m ≠ 0 := by omega
  simp only [h0, h1, ite_false]
  by_cases a : n ≤ 2 <;> by_cases b : m ≤ 2 <;> simp only [a, b, ite_true, ite_false] <;> refine ⟨_, _, rfl, rfl, ?_⟩ <;>
    cases r <;> (try simp only [Bool.false_eq_true, ite_true, ite_false]) <;> omega

example : ∃ p q, prozent 2 false = some p ∧ prozent 12 false = some q ∧ p ≤ q := vbgFraktion_monoton false 2 12 (by decide) (by decide)

/-- § 7 Abs 2: zur Verfügung gestellte Bedienstete mindern um 100 % der Grundlage je Vollbeschäftigten, höchstens bis null. -/
theorem vbgFraktion_bedienstete :
    fraktionBetragHundertstelCent ⟨2024, 1, 1⟩ 1000 3 true 100 = some 260000 ∧
    fraktionBetragHundertstelCent ⟨2024, 1, 1⟩ 1000 1 true 100 = some 0 ∧
    fraktionBetragHundertstelCent ⟨2024, 1, 1⟩ 1000 0 true 0 = none ∧
    fraktionBetragHundertstelCent ⟨2012, 12, 31⟩ 1000 3 true 0 = none := by
  decide +kernel

end AustrianLawLean.VbgPFG.Wahl
