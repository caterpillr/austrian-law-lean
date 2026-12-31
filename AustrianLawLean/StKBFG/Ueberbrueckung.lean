import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# StKBFG 2019 – Überbrückungshilfe für Tagesmütter und Tagesväter (§ 3 Abs 5 und 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Gesetzesnummer `20001504`, abgerufen am 29. Dezember 2026. § 3 (`LST40031022`, ab 1. 1. 2024).

§ 3 Abs 5 (Wortlaut, Auszug): „unter folgenden Voraussetzungen einen Förderungsbeitrag für die Gewährung einer Überbrückungshilfe in der
Höhe von € 5,69 pro Stunde“. Z 1: „befindet sich zum Zeitpunkt der Antragstellung in einem aufrechten Beschäftigungsverhältnis und
besitzt eine gültige Betreuungsbewilligung“. Z 2: „ist durchgehend mindestens sechs Kalendermonate vor der Antragstellung bei der
Förderungsnehmerin/beim Förderungsnehmer zum Mindestlohntarif beschäftigt und erreicht in den letzten drei Monaten vor
Antragstellung jeweils mindestens 100 monatlich vertraglich vereinbarte Betreuungsstunden.“ Z 4: „für den jeweiligen Kalendermonat der
Überbrückungshilfe sind mindestens 100 und höchstens 407 Betreuungsstunden vertraglich vereinbart“. Z 6: „bekannt, dass sie/er den
Vormonat für die Gewährung der Überbrückungshilfe wählt“ (jeweils bis zum 20. des Folgemonats). Z 7: „spätestens im zweitfolgenden
Monat“.

§ 3 Abs 6 (Wortlaut, Auszug): „ergibt sich je Kalendermonat aus der Differenz zwischen den vertraglich vereinbarten Betreuungsstunden im
Monat der Überbrückungshilfe und 407 Monatsstunden. Der Förderungsbeitrag ist nur für volle Stunden und für mindestens drei
Kalendermonate zu gewähren.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 3 Abs 5 und 6 traten laut § 29a Abs 1 Z 2 am 1. Jänner 2024 in Kraft (LGBl. Nr. 71/2023). `foerderungBetrag` gibt für Monate davor `none`.
Die 5,69 Euro sind jährlich anzupassen (Abs 6 letzter Satz); die angepassten Beträge stehen nicht im Gesetz. Das Ergebnis ist daher
der Grundbetrag nach dem Gesetzestext, ein anderer Stundensatz ist als Eingabe möglich.

## Rechtsprechung

Die RIS-Suche vom 30. Dezember 2026 (VwGH: ‚Überbrückungshilfe Tagesmütter‘; LVwG Steiermark: ‚Überbrückungshilfe‘) ergab keine
Treffer.

## Lesarten

* **Fristende am freien Tag:** Ob die Frist des Z 6 (bis zum 20.) sich verschiebt, wenn der 20. auf einen Samstag, Sonntag oder Feiertag
  fällt, sagt das Gesetz nicht. Der Aufrufer nennt den nächsten Werktag; zwischen beiden Tagen ist die Antwort `offen`.

## Befunde

* **Je mehr Stunden vereinbart sind, desto weniger Förderung** (§ 3 Abs 6: die Differenz zu 407 Stunden, `stunden_antiton`); bei
  407 vereinbarten Stunden ist sie null (`stkbfg_stunden_grenzen`).

## Nicht modelliert

* Die Verordnung über Antrag, Nachweise, Aus- und Rückzahlung (§ 3 Abs 6 dritter Satz; StKBFG-Durchführungsverordnung 2023
  §§ 6a bis 6d), die Anpassung des Betrags.
* § 3 Abs 5 Z 7: die Mindesthöhe der Überbrückungshilfe nach dem Mindestlohntarif.
* Die mindestens drei Monate des Abs 6 zweiter Satz sind nur als Bedingung der Eingabe geführt.
* § 3 Abs 1 bis 4 (`Betreuung`).

Keine Rechtsauskunft. Siehe README.

@nicht-modelliert p3/abs1: in `StKBFG.Betreuung`
@nicht-modelliert p3/abs2: in `StKBFG.Betreuung`
@nicht-modelliert p3/abs3: in `StKBFG.Betreuung`
@nicht-modelliert p3/abs4: Verfahren, Förderungsjahr und Auszahlungstermine
@nicht-modelliert p3/abs6/satz3: Verordnungsauftrag
@nicht-modelliert p3/abs6/satz4: Anpassung nach dem Mindestlohntarif, den der Text nicht zahlenmäßig nennt
@nicht-modelliert p3/abs6/satz5: Anmerkung der Fassung, keine Regel
-/

namespace AustrianLawLean.StKBFG.Ueberbrueckung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Voraussetzungen des § 3 Abs 5 Z 1 bis 5. -/
structure Antrag where
  /-- Z 1: aufrechtes Beschäftigungsverhältnis bei Antragstellung. -/
  beschaeftigt : Bool
  /-- Z 1: gültige Betreuungsbewilligung. -/
  bewilligung : Bool
  /-- Erster Satz: bei der antragstellenden Seite beschäftigt und im eigenen Haushalt tätig. -/
  imEigenenHaushalt : Bool
  /-- Z 2: durchgehend beschäftigt zum Mindestlohntarif, volle Kalendermonate vor Antragstellung. -/
  monateBeschaeftigt : Nat
  /-- Z 2: vereinbarte Betreuungsstunden im schwächsten der letzten drei Monate (bei Karenz die vor ihr). -/
  kleinsteStundenLetzteDrei : Nat
  /-- Z 3: die Voraussetzungen der Personalförderung (Abs 1 bis 4 und § 4) liegen vor. -/
  personalfoerderung : Bool
  /-- Z 5: die jährliche Option mit Zuweisungsrecht ist bekannt gegeben. -/
  optiert : Bool
  deriving DecidableEq

/-- § 3 Abs 5 Z 1 bis 3 und 5.
@key p3/abs5/satz1 p3/abs5/z1 p3/abs5/z2 p3/abs5/z3 p3/abs5/z5 -/
def Antrag.erfuellt (a : Antrag) : Bool :=
  a.beschaeftigt && a.bewilligung && a.imEigenenHaushalt && decide (6 ≤ a.monateBeschaeftigt) && decide (100 ≤ a.kleinsteStundenLetzteDrei) &&
    a.personalfoerderung && a.optiert

/-- § 3 Abs 5 Z 4: die vereinbarten Stunden des Monats liegen zwischen 100 und 407.
@key p3/abs5/z4 -/
def stundenRahmen (stunden : Nat) : Bool := decide (100 ≤ stunden ∧ stunden ≤ 407)

/-- § 3 Abs 6 erster Satz: die geförderten Stunden eines Monats, die Differenz zu 407, nur im Rahmen des Abs 5 Z 4.
@key p3/abs6/satz1 -/
def foerderStunden (vereinbart : Nat) : Option Nat :=
  if stundenRahmen vereinbart then some (407 - vereinbart) else none

/-- Der Grundbetrag des § 3 Abs 5 in Cent je Stunde (ohne die Anpassung nach Abs 6). -/
def grundSatzCent : Nat := 569

/-- Beginn: 1. Jänner 2024. -/
def inkraft2024 : Datum := ⟨2024, 1, 1⟩

/-- § 3 Abs 5 und 6: der Förderbetrag eines Monats in Cent zum Stundensatz `satzCent`; `monatsbeginn` ist der erste Tag des Monats,
`monateDerHilfe` die Kalendermonate, für die die Hilfe gewährt wird (mindestens drei, Abs 6 zweiter Satz). Vor 2024 `none`;
bei weniger als drei Monaten, fehlenden Voraussetzungen oder außerhalb des Stundenrahmens (Z 4) `some 0`. Die Wahl (Z 6) und
die Auszahlung (Z 7) gehen nicht ein (`wahlRechtzeitig`, `auszahlungRechtzeitig`).
@key p3/abs6/satz2 -/
def foerderungBetrag (a : Antrag) (satzCent : Nat) (monatsbeginn : Datum) (vereinbart monateDerHilfe : Nat) : Option Nat :=
  if Datum.lt monatsbeginn inkraft2024 then none
  else if monateDerHilfe < 3 then some 0
  else if !a.erfuellt then some 0
  else some (((foerderStunden vereinbart).getD 0) * satzCent)

/-- § 3 Abs 5 Z 6: die Wahl des Vormonats bis zum 20. des Folgemonats. `tag` ist der Tag im Folgemonat, `naechsterWerktag` der
nächste Werktag ab dem 20. (20, wenn dieser ein Werktag ist).
@key p3/abs5/z6 -/
def wahlRechtzeitig (tag naechsterWerktag : Nat) : Wertung :=
  if tag ≤ 20 then .ja else if tag ≤ naechsterWerktag then .offen else .nein

/-- § 3 Abs 5 Z 7: die Überbrückungshilfe wird ‚spätestens im zweitfolgenden Monat‘ nach dem gewählten ausgezahlt, also vor
dem Ersten des dritten Folgemonats. `gewaehlterMonatsErster` ist der erste Tag des gewählten Monats.
@key p3/abs5/z7 -/
def auszahlungRechtzeitig (gewaehlterMonatsErster zahlung : Datum) : Bool :=
  Datum.lt zahlung (gewaehlterMonatsErster.plusMonate 3)

/-! ## Sätze -/

/-- **Mehr vereinbarte Stunden, weniger geförderte Stunden** (im Rahmen 100 bis 407). -/
theorem stunden_antiton {a b x y : Nat} (h : a ≤ b) (hx : foerderStunden a = some x) (hy : foerderStunden b = some y) :
    y ≤ x := by
  unfold foerderStunden at hx hy
  split at hx <;> split at hy <;> simp_all <;> omega

/-- § 3 Abs 5 Z 4 und Abs 6: die Grenzen. Unter 100 und über 407 keine Antwort; 100 vereinbarte Stunden ergeben 307,
407 ergeben null. -/
theorem stkbfg_stunden_grenzen :
    foerderStunden 99 = none ∧ foerderStunden 100 = some 307 ∧ foerderStunden 407 = some 0 ∧
      foerderStunden 408 = none := by decide

/-! ## Beispiele -/

/-- Ein Antrag, der alle Voraussetzungen erfüllt. -/
def musterAntrag : Antrag := ⟨true, true, true, 6, 100, true, true⟩

/-- Jede Voraussetzung zählt: fünf Monate Beschäftigung oder 99 Stunden in einem der letzten drei Monate genügen nicht. -/
theorem stkbfg_antrag_grenzen :
    musterAntrag.erfuellt = true ∧ ({ musterAntrag with monateBeschaeftigt := 5 }).erfuellt = false ∧
    ({ musterAntrag with kleinsteStundenLetzteDrei := 99 }).erfuellt = false ∧
    ({ musterAntrag with bewilligung := false }).erfuellt = false ∧
    ({ musterAntrag with beschaeftigt := false }).erfuellt = false ∧
    ({ musterAntrag with personalfoerderung := false }).erfuellt = false ∧
    ({ musterAntrag with optiert := false }).erfuellt = false ∧
    ({ musterAntrag with imEigenenHaushalt := false }).erfuellt = false := by decide

/-- 120 vereinbarte Stunden im Monat: 287 Stunden zu 5,69 Euro sind 1 633,03 Euro. -/
example : foerderungBetrag musterAntrag grundSatzCent ⟨2027, 3, 1⟩ 120 3 = some 163303 ∧
    foerderungBetrag musterAntrag grundSatzCent ⟨2023, 12, 1⟩ 120 3 = none ∧
    foerderungBetrag musterAntrag grundSatzCent ⟨2024, 1, 1⟩ 120 2 = some 0 ∧
    foerderungBetrag { musterAntrag with optiert := false } grundSatzCent ⟨2027, 3, 1⟩ 120 3 = some 0 ∧
    foerderungBetrag musterAntrag grundSatzCent ⟨2027, 3, 1⟩ 99 3 = some 0 := by decide

/-- Bis zum 20. rechtzeitig; ist der 20. ein Samstag (nächster Werktag der 22.), sind 21. und 22. offen, der 23. zu spät. -/
example : wahlRechtzeitig 20 20 = .ja ∧ wahlRechtzeitig 21 20 = .nein ∧ wahlRechtzeitig 22 22 = .offen ∧
    wahlRechtzeitig 23 22 = .nein := by decide

/-- Gewählt ist der November 2026: der 31. Jänner 2027 ist rechtzeitig, der 1. Februar 2027 nicht mehr. -/
example : auszahlungRechtzeitig ⟨2026, 11, 1⟩ ⟨2027, 1, 31⟩ = true ∧
    auszahlungRechtzeitig ⟨2026, 11, 1⟩ ⟨2027, 2, 1⟩ = false := by decide

end AustrianLawLean.StKBFG.Ueberbrueckung

-- Modultabelle: § 3 Abs 5 und 6 StKBFG 2019 (Überbrückungshilfe für Tageseltern) | `stunden_antiton`, `stkbfg_stunden_grenzen`
