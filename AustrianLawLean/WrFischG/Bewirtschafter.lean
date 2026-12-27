import AustrianLawLean.Grundlagen.GrundverkehrFrist
import AustrianLawLean.Grundlagen.Fristende

/-!
# Wiener Fischereigesetz: Verpachtung durch Ausschreibung und Bewirtschafter

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung, abgerufen am 27. Dezember 2026, § 15 (`LWI40009782`), § 23 (`LWI40008653`), § 24
(`LWI40009791`), § 25 (`LWI40008655`); Gesetzesnummer `20000446`. Frühere Fassungen mit Stand 1. Februar 2014 gelesen: § 15
(`LWI40008645`), § 24 (`LWI40008654`).

Zitate (Wortlaut aus dem RIS-Text, gekürzt):
* **§ 15 Abs 1:** „Der Pächter hat über Aufforderung des Magistrates die Pachtbedingungen zu fertigen und binnen einer Frist von vier
  Wochen dem Magistrat vorzulegen.“ „Erfolgt die Vorlage der Pachtbedingungen nicht fristgerecht, sind diese sowie der Pachtzins und
  dessen jährlicher Fälligkeitstermin vom Magistrat festzulegen.“
* **§ 23:** „Wenn die Verpachtung eines Pachtrevieres nicht oder nicht zeitgerecht erzielt werden kann oder sonstige Umstände dies
  notwendig machen, hat der Magistrat bis zur Verpachtung zur Betreuung des Fischereirevieres einen geeigneten Bewirtschafter zu
  bestellen.“
* **§ 24 Abs 1:** „Der Bewirtschafter hat zu den vom Magistrat bestimmten Terminen, mindestens aber mit Schluß eines jeden
  Kalenderjahres oder bei vorheriger Beendigung seiner Tätigkeit, dem Magistrat eine Abrechung vorzulegen.“
* **§ 24 Abs 3:** „Letztere haben die Zahlung binnen zwei Wochen nach Rechtskraft des Zahlungsauftrages zu leisten.“
* **§ 25:** „Die Bestimmungen des § 24, Abs. 3 und 4, können in allen Fällen angewendet werden, in denen der Stadt bei der
  Verwaltung der Pachtreviere Kosten erwachsen, die aus Einnahmen dieser Verwaltung nicht gedeckt sind.“

## Geltungsbeginn

§ 15 in dieser Fassung gilt seit 16. April 2014; davor gab es die Pflicht zur Vorlage binnen vier Wochen nicht (Abs 1 Satz 1 und 2
lauteten gleich, `vergabeVorgabenEingehalten` antwortet daher ab 1. Jänner 2014). §§ 23 und 25
stehen im RIS ab 1. Jänner 2014. § 24 gilt seit 16. April 2014; davor verwies Abs 2 auf „§§ 21 und 22“ statt auf § 21, sonst war
der Text gleich, darum antworten die Funktionen zu § 24 ab 1. Jänner 2014.

## Lesarten

* **§ 15 Abs 1, Vorlagefrist:** vier Wochen nach der Aufforderung, § 32 AVG, ein freier Tag am Ende verschiebt auf den nächsten
  Werktag (§ 33 Abs 2 AVG). Der Tag der Vorlage ist der Tag, der für die Frist zählt: die persönliche Abgabe oder, wenn § 33 Abs 3 AVG
  auf diese Vorlage anzuwenden ist, die Übergabe an den Zustelldienst.
* **§ 15 Abs 1 Satz 1:** „in der Regel ohne Sonderung“: Eine Sonderung der Fischereizweige ist nicht ausgeschlossen, aber auch nicht
  als zulässig entschieden (offen).
* **§ 24 Abs 1, „mit Schluß eines jeden Kalenderjahres“:** der 31. Dezember oder das frühere Ende der Tätigkeit; ob ein freier Tag
  den Termin verschiebt, ist nicht entschieden. Vom Magistrat bestimmte frühere Termine sind nicht eingerechnet.
* **§ 24 Abs 3, Zahlungsfrist:** Die Verschieberegel ist ein Parameter (wie bei § 18 in `WrFischG.Pacht`).
* **COVID-19:** Berührt eine Frist die Zeit vom 22. März bis 30. April 2020, ist das Ergebnis `none`.

## Rechtsprechung

Abfragen am 27. Dezember 2026 wie in `WrFischG.Fischereirecht`; kein Rechtssatz zu diesen Bestimmungen.

## Befunde

* **Vier Wochen für die Unterschrift (`nach_fristablauf_legt_magistrat_fest`):** Wer die Pachtbedingungen nach Aufforderung nicht
  binnen vier Wochen zurückbringt, bekommt Bedingungen, Pachtzins und Fälligkeit vom Magistrat vorgeschrieben.
* **Die Stadt schießt nur den Rest vor (`vorschuss_deckt_luecke`):** Einnahmen, Sicherstellung und auferlegbare Beträge gehen vor.

## Nicht modelliert

* @nicht-modelliert 20000446/p15/abs1/satz2: Bekanntgabe des höchstzulässigen Pachtzinses in der Ausschreibung (Höhe nach Güte und
  Ertragswert, keine Zahl).
* @nicht-modelliert 20000446/p15/abs1/satz4: Erlassung des Genehmigungsbescheides nach Vorlage.
* @nicht-modelliert 20000446/p15/abs2: Verordnungsermächtigung und Rückgabe des Reviers in gutem Zustand (Wertung).
* @nicht-modelliert 20000446/p24/abs2: Verteilung eines Reingewinns sinngemäß nach § 21 (dort: Ausdehnung oder Billigkeit).
* @nicht-modelliert 20000446/p24/abs4: Einbringung rückständiger Beträge im Verwaltungsweg.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 15, 23 bis 25 Wiener Fischereigesetz: Ausschreibung, Vorlagefrist, Bewirtschafter, Abrechnung, Kosten | `nach_fristablauf_legt_magistrat_fest`, `vorschuss_deckt_luecke`, `abgang_vollstaendig_verteilt`

namespace AustrianLawLean.WrFischG.Bewirtschafter

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende

def giltAb : Datum := ⟨2014, 1, 1⟩
def giltAb15 : Datum := ⟨2014, 4, 16⟩

/-! ## Verpachtung der Pachtreviere (§ 15) -/

/-- § 15 Abs 1 Satz 1: Entspricht die Vergabe den Vorgaben (öffentliche Ausschreibung, ungeteilt, in der Regel ohne Sonderung)?

@key p15/abs1/satz1 -/
def vergabeVorgabenEingehalten (tag : Datum) (ausgeschrieben ungeteilt ohneSonderung : Bool) : Option Wertung :=
  if Datum.lt tag giltAb then none else
    some (und (ofBool (ausgeschrieben && ungeteilt)) (if ohneSonderung then ja else offen))

example : vergabeVorgabenEingehalten ⟨2026, 1, 1⟩ true true true = some ja ∧
    vergabeVorgabenEingehalten ⟨2026, 1, 1⟩ false true true = some nein ∧
    vergabeVorgabenEingehalten ⟨2026, 1, 1⟩ true false true = some nein ∧
    vergabeVorgabenEingehalten ⟨2026, 1, 1⟩ true true false = some offen ∧
    vergabeVorgabenEingehalten ⟨2026, 1, 1⟩ false true false = some nein ∧
    vergabeVorgabenEingehalten ⟨2013, 12, 31⟩ true true true = none := by decide +kernel

/-- § 15 Abs 1 Satz 3: letzter Tag für die Vorlage der gefertigten Pachtbedingungen.

@key p15/abs1/satz3 -/
def vorlageEnde (k : Fristkalender) (aufforderung : Datum) : Option Ende :=
  if Datum.lt aufforderung giltAb15 || GrundverkehrFrist.beruehrt2020 aufforderung (Datum.plusTage aufforderung 28) then none
  else some (Regel.avg33.ende k (Datum.toTag (Datum.plusTage aufforderung 28)))

/-- § 15 Abs 1 Satz 5: Hat der Magistrat am Tag `heute` Bedingungen, Pachtzins und Fälligkeitstermin festzulegen? `vorlage` ist der
Tag der Vorlage, der für die Frist zählt (§ 33 Abs 3 AVG: Übergabe an den Zustelldienst; `none`: noch nicht). `none` als Ergebnis auch, wenn `heute` vor der Aufforderung liegt.

@key p15/abs1/satz5 -/
def magistratLegtFest (k : Fristkalender) (aufforderung : Datum) (vorlage : Option Datum) (heute : Datum) : Option Wertung :=
  if Datum.lt heute aufforderung then none else (vorlageEnde k aufforderung).map fun e =>
    match vorlage.filter (fun v => Datum.le aufforderung v && Datum.le v heute) with
    | some v => nicht (e.rechtzeitig (Datum.toTag v))
    | none => nicht (e.rechtzeitig (Datum.toTag heute))

/-- Aufforderung am 27. November 2026: das rechnerische Ende ist der 25. Dezember, die Frist endet am 28. Dezember 2026. Ohne Vorlage
legt ab dem 29. Dezember der Magistrat fest; eine Vorlage am 28. Dezember ist noch rechtzeitig. -/
theorem nach_fristablauf_legt_magistrat_fest :
    magistratLegtFest argKalender ⟨2026, 11, 27⟩ none ⟨2026, 12, 28⟩ = some nein ∧
    magistratLegtFest argKalender ⟨2026, 11, 27⟩ none ⟨2026, 12, 29⟩ = some ja ∧
    magistratLegtFest argKalender ⟨2026, 11, 27⟩ (some ⟨2026, 12, 28⟩) ⟨2027, 3, 1⟩ = some nein ∧
    magistratLegtFest argKalender ⟨2026, 11, 27⟩ (some ⟨2026, 12, 29⟩) ⟨2027, 3, 1⟩ = some ja ∧
    magistratLegtFest argKalender ⟨2019, 1, 1⟩ none ⟨2019, 1, 29⟩ = some nein ∧
    magistratLegtFest argKalender ⟨2014, 4, 15⟩ none ⟨2014, 6, 1⟩ = none ∧
    magistratLegtFest argKalender ⟨2026, 11, 27⟩ none ⟨2026, 11, 26⟩ = none := by decide +kernel

example : vorlageEnde argKalender ⟨2026, 4, 7⟩ = some (.am (Datum.toTag ⟨2026, 5, 5⟩)) ∧
    vorlageEnde argKalender ⟨2020, 3, 1⟩ = none := by decide +kernel

/-! ## Bestellung eines Bewirtschafters (§ 23) -/

/-- § 23: Hat der Magistrat einen Bewirtschafter zu bestellen?

@key p23 -/
def bewirtschafterZuBestellen (tag : Datum) (verpachtet : Bool) (nichtZeitgerechtErzielbar sonstigeUmstaende : Wertung) :
    Option Wertung :=
  if Datum.lt tag giltAb then none else
    some (und (ofBool (!verpachtet)) (oder nichtZeitgerechtErzielbar sonstigeUmstaende))

example : bewirtschafterZuBestellen ⟨2026, 1, 1⟩ false ja nein = some ja ∧
    bewirtschafterZuBestellen ⟨2026, 1, 1⟩ false nein ja = some ja ∧
    bewirtschafterZuBestellen ⟨2026, 1, 1⟩ false nein nein = some nein ∧
    bewirtschafterZuBestellen ⟨2026, 1, 1⟩ true ja ja = some nein ∧
    bewirtschafterZuBestellen ⟨2026, 1, 1⟩ false offen nein = some offen := by decide +kernel

/-! ## Kosten, Abrechnung, Abgang (§ 24) -/

/-- § 24 Abs 1 Satz 1: Was die Stadt Wien vorschussweise bestreitet, in Cent: die Kosten samt Entschädigung des Bewirtschafters,
soweit Einnahmen, Sicherstellung (§ 18) und auferlegbare Beträge sie nicht decken.

@key p24/abs1/satz1 -/
def vorschuss (tag : Datum) (kosten einnahmen sicherstellung auferlegbar : Nat) : Option Nat :=
  if Datum.lt tag giltAb then none else some (kosten - (einnahmen + sicherstellung + auferlegbar))

/-- Deckung und Vorschuss reichen zusammen immer für die Kosten; sind sie gedeckt, schießt die Stadt nichts vor. -/
theorem vorschuss_deckt_luecke (k e s a v : Nat) (h : vorschuss ⟨2026, 1, 1⟩ k e s a = some v) :
    k ≤ v + (e + s + a) ∧ (k ≤ e + s + a → v = 0) := by
  have : Datum.lt ⟨2026, 1, 1⟩ giltAb = false := by decide +kernel
  simp [vorschuss, this] at h
  omega

example : vorschuss ⟨2026, 1, 1⟩ 100000 30000 20000 10000 = some 40000 ∧ vorschuss ⟨2026, 1, 1⟩ 100000 80000 30000 0 = some 0 := by
  decide +kernel

/-- § 24 Abs 1 Satz 2: spätester Tag für die Abrechnung des Jahres `jahr`: Jahresschluss oder früheres Ende der Tätigkeit.
`none` auch, wenn die Tätigkeit schon in einem früheren Jahr geendet hat.

@key p24/abs1/satz2 -/
def abrechnungSpaetestens (jahr : Nat) (taetigkeitsEnde : Option Datum) : Option Datum :=
  if jahr < 2014 || taetigkeitsEnde.any (fun e => decide (e.jahr < jahr)) then none else
    some (match taetigkeitsEnde with
      | some e => if e.jahr = jahr && Datum.lt e ⟨jahr, 12, 31⟩ then e else ⟨jahr, 12, 31⟩
      | none => ⟨jahr, 12, 31⟩)

example : abrechnungSpaetestens 2026 none = some ⟨2026, 12, 31⟩ ∧
    abrechnungSpaetestens 2026 (some ⟨2026, 5, 31⟩) = some ⟨2026, 5, 31⟩ ∧
    abrechnungSpaetestens 2026 (some ⟨2027, 5, 31⟩) = some ⟨2026, 12, 31⟩ ∧ abrechnungSpaetestens 2013 none = none ∧
    abrechnungSpaetestens 2026 (some ⟨2025, 5, 31⟩) = none := by decide +kernel

/-- § 24 Abs 1 Satz 3: Die Abrechnung liegt zwei Wochen zur Einsicht auf; rechnerisch letzter Tag.

@key p24/abs1/satz3 -/
def einsichtEnde (auflage : Datum) : Option Datum :=
  if Datum.lt auflage giltAb then none else some (Datum.plusTage auflage 14)

example : einsichtEnde ⟨2026, 3, 1⟩ = some ⟨2026, 3, 15⟩ := by decide +kernel

/-- § 24 Abs 3 Satz 2: letzter Tag der Zahlung (zwei Wochen nach Rechtskraft des Zahlungsauftrags).

@key p24/abs3/satz2 -/
def zahlungEnde (k : Fristkalender) (r : Regel) (rechtskraft : Datum) : Option Ende :=
  if Datum.lt rechtskraft giltAb || GrundverkehrFrist.beruehrt2020 rechtskraft (Datum.plusTage rechtskraft 14) then none
  else some (r.ende k (Datum.toTag (Datum.plusTage rechtskraft 14)))

/-- Rechtskraft am 1. März 2026: das rechnerische Ende ist Sonntag, der 15. März. -/
example : zahlungEnde argKalender .avg33 ⟨2026, 3, 1⟩ = some (.am (Datum.toTag ⟨2026, 3, 16⟩)) ∧
    zahlungEnde argKalender .keine ⟨2026, 3, 1⟩ = some (.am (Datum.toTag ⟨2026, 3, 15⟩)) := by decide +kernel

/-- § 24 Abs 3 Satz 1: Entspricht der Anteil eines Berechtigten am Abgang seinem Gewicht nach dem Maßstab des Pachtzinses?

@key p24/abs3/satz1 -/
def anteilNachMassstab (anteil abgang gewicht gesamtgewicht : Nat) : Bool :=
  decide (anteil * gesamtgewicht = abgang * gewicht)

/-- Verteilt man nach dem Maßstab auf zwei Berechtigte, die zusammen das ganze Gewicht haben, ist der Abgang gedeckt und nicht
mehr. -/
theorem abgang_vollstaendig_verteilt (a b g w₁ w₂ : Nat) (h₁ : anteilNachMassstab a g w₁ (w₁ + w₂) = true)
    (h₂ : anteilNachMassstab b g w₂ (w₁ + w₂) = true) (hpos : 0 < w₁ + w₂) : a + b = g := by
  simp only [anteilNachMassstab, decide_eq_true_eq] at h₁ h₂
  have h : (a + b) * (w₁ + w₂) = g * (w₁ + w₂) := by
    rw [Nat.add_mul, h₁, h₂, ← Nat.mul_add]
  exact Nat.eq_of_mul_eq_mul_right hpos h

example : anteilNachMassstab 7500 10000 3 4 = true ∧ anteilNachMassstab 2500 10000 1 4 = true ∧
    anteilNachMassstab 5000 10000 3 4 = false := by decide +kernel

/-! ## Andere ungedeckte Kosten (§ 25) -/

/-- § 25: Können § 24 Abs 3 und 4 angewendet werden? Ja, wenn der Stadt bei der Verwaltung der Pachtreviere Kosten erwachsen, die
die Einnahmen dieser Verwaltung nicht decken (eine Befugnis, keine Pflicht).

@key p25 -/
def umlegbar (tag : Datum) (kosten einnahmen : Nat) : Option Bool :=
  if Datum.lt tag giltAb then none else some (decide (einnahmen < kosten))

example : umlegbar ⟨2026, 1, 1⟩ 100 99 = some true ∧ umlegbar ⟨2026, 1, 1⟩ 100 100 = some false ∧
    umlegbar ⟨2013, 1, 1⟩ 100 99 = none := by decide +kernel

end AustrianLawLean.WrFischG.Bewirtschafter
