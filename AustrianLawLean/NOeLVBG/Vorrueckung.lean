import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Landes-Vertragsbedienstetengesetz (NÖ LVBG): Vorrückung, Höchststufenzulage, Überstellung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Niederösterreich, Landes-Vertragsbedienstetengesetz, Gesetzesnummer `20000667`,
§ 23 (`LNO40084196`), § 29 (`LNO40006127`), § 30 (`LNO40006128`), § 31 (`LNO40006129`). Quelle aller Zitate: RIS, CC BY 4.0.

Zitate:
* **§ 23 Abs 3:** „Einem Vertragsbediensteten, der die höchste Entlohnungsstufe erreicht hat, gebührt nach jeweils zwei Jahren, die er in
  der höchsten Entlohnungsstufe verbracht hat, eine dem Monatsentgelt zuzuzählende Höchststufenzulage. Diese beträgt jeweils den
  Unterschiedsbetrag zwischen dem Entgelt der letzten und vorletzten Entlohnungsstufe seiner Entlohnungsgruppe.“
* **§ 29 Abs 1:** „Der Vertragsbedienstete rückt nach drei Jahren in die Entlohnungsstufe 1, ansonsten nach zwei Jahren in die
  nächsthöhere für ihn vorgesehene Entlohnungsstufe vor“, „Davon abweichend rückt ein in einer Entlohnungsgruppe ohne Entlohnungsstufe 0
  eingereihter Vertragsbediensteter in die Entlohnungsstufe 2 nach 5 Jahren, ansonsten nach 2 Jahren“ vor, „sofern die Zeit für die
  Vorrückung in höhere Bezüge zu berücksichtigen ist.“
* **§ 29 Abs 3:** „Fällt der für die Vorrückung maßgebende Zeitpunkt in die Zeit zwischen den 2. Oktober und 1. April (beide Daten
  einschließlich), so findet die Vorrückung am 1. Jänner, sonst am 1. Juli statt.“
* **§ 30 Abs 2:** „Anläßlich einer außerordentlichen Vorrückung darf ein Vertragsbediensteter nur um drei Entlohnungsstufen (oder
  Höchststufenzulagen) höher gereiht werden.“ **§ 30 Abs 3:** „Die vorzeitige Einreihung in eine höhere Entlohnungsstufe ist mit
  1. Jänner oder 1. Juli vorzunehmen.“
* **§ 31 Abs 6:** „Ist das Monatsentgelt in der neuen Entlohnungsgruppe niedriger als das bisherige Monatsentgelt, so gebührt dem
  Vertragsbediensteten eine nach Maßgabe des Erreichens eines höheren Monatsentgeltes einzuziehende Ergänzungszulage auf das bisherige
  Monatsentgelt.“
* **§ 31 Abs 7:** „Abweichend vom Abs. 6 gebührt einem Vertragsbediensteten eine Ergänzungszulage auf das Monatsentgelt, das ihm jeweils
  in der bisherigen Entlohnungsgruppe zustünde, wenn er“ a) „aus dem Grunde des § 58 überstellt wird“, b) „eine Dienstzeit von mindestens
  20 Jahren aufweist“ und c) „in den letzten zwei Jahren eine mindestens durchschnittliche Dienstleistung erbracht hat.“
* **§ 31 Abs 8:** „Das Erfordernis nach Abs. 7 lit.b entfällt, wenn die Unfähigkeit zur bisherigen Tätigkeit durch einen Unfall im Dienst,
  den der Vertragsbedienstete nicht selbst vorsätzlich oder grob fahrlässig herbeigeführt hat, oder durch eine Berufskrankheit, soferne
  diese Ursachen vom zuständigen Unfallversicherungsträger anerkannt wurden, verursacht wurde.“

## Für wen

Das NÖ LVBG betrifft ältere Dienstverhältnisse (seit 1. Juli 2006 gilt für das Land das NÖ Landes-Bedienstetengesetz, siehe
`AustrianLawLean.NOeLVBG.Kuendigung`). **Nicht für Vertragslehrpersonen** an den Privatschulen des Landes: § 69 Abs 2 nimmt für sie § 29 (Vorrückung) und § 31 (Überstellung) aus und verweist auf das Vertragsbedienstetengesetz 1948. Das Modell prüft nicht,
ob das Gesetz auf eine Person anwendbar ist; Sonderverträge (§ 3) können abweichen.

## Geltungsbeginn

Fassungen laut RIS (Abruf 28. 12. 2026): §§ 29, 30, 31 seit 1. 1. 2015; § 23 seit 1. 7. 2026 (bis 31. 7. 2027; § 23 Abs 3 ist in der ab
1. 8. 2027 angekündigten Fassung gleich). Geändert haben sich dort die Entgelttabellen, die nicht modelliert sind.

Nach § 71 Abs 8 ist § 29 Abs 2 für bestimmte vor dem 1. Mai 1995 Eingetretene in der alten Fassung anzuwenden (Ermittlung des
Stichtags; der Stichtag ist hier Eingabe), nach § 71 Abs 14 gab es bis 31. Dezember 2012 Anträge auf Neufestsetzung.

## Lesarten

* **Zielstufe und Jahre:** `jahre` sind die vollen Jahre ab dem Stichtag, die für die Vorrückung zu berücksichtigen sind (Eingabe).
  Gehemmte oder nicht zu berücksichtigende Zeiten gehören nicht dazu.
* **„In die Entlohnungsstufe 2 nach 5 Jahren“:** In Gruppen ohne Stufe 0 beginnt man in Stufe 1 (§ 23 Abs 2), Stufe 2 nach fünf Jahren,
  jede weitere nach je zwei.
* **§ 29 Abs 3:** Für 2. Oktober bis 31. Dezember ist es der 1. Jänner des Folgejahres, für 1. Jänner bis 1. April der 1. Jänner
  desselben Jahres, also vor dem maßgebenden Tag.
* **§ 30 Abs 3** nennt für den 1. Jänner oder 1. Juli nur die höhere Entlohnungsstufe; dass die Tage auch für eine
  Höchststufenzulage gelten, ist eine Lesart.
* **§ 24 Abs 2** (Schema II) ordnet die Höchststufenzulage gleichlautend an; `hoechststufenzulage` rechnet beide.
* **§ 23 Abs 3:** Die Zulage wächst nach je zwei Jahren um einen weiteren Unterschiedsbetrag (§ 30 Abs 2 spricht von
  ‚Höchststufenzulagen‘ in der Mehrzahl).
* **§ 31 Abs 6:** Die Zulage ist die Differenz der Monatsentgelte (einschließlich Teuerungszulage, Satz 2), solange das neue Entgelt
  darunter liegt.

## Rechtsprechung

Keine zu den modellierten Bestimmungen. Abgefragt am 28. 12. 2026 in den Entscheidungstexten (Justiz und Vwgh) mit ‚NÖ LVBG‘ (Justiz 28 Treffer beim OGH und 5 beim OLG Wien, Vwgh 1 Treffer) und mit ‚LVBG UND
Niederösterreich‘ samt Stichwort (Vorrückung 0, Sonderurlaub 1 je Gericht, befristet 1, Sonderzahlung 1 Justiz).

## Befunde

* Fällt der maßgebende Zeitpunkt auf den 1. April, wird rückwirkend zum 1. Jänner vorgerückt, fällt er auf den 2. April, erst zum
  1. Juli.
* Wer wegen eines anerkannten Dienstunfalls in eine niedrigere Gruppe überstellt wird, braucht die 20 Dienstjahre nicht.

## Nicht modelliert

* § 23 Abs 1 und § 24 Abs 1 (Entgelttabellen), § 29 Abs 2 (Ermittlung des Stichtags nach der DPL 1972).
* § 30 Abs 1 (ob außerordentlich vorgerückt wird: Ermessen).
* § 31 Abs 1 bis 5 (Einstufung bei Überstellung: Eingaben bzw. Stichtag).
-/

-- Modultabelle: §§ 23 Abs 3, 29, 30, 31 Abs 6 bis 8 NÖ LVBG (Vorrückung, Höchststufenzulage, Ergänzungszulage) | `noe_stufe_monoton`, `termin_nach_vortag`

namespace AustrianLawLean.NOeLVBG.Vorrueckung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die hier modellierten Fassungen gelten ab diesem Tag (siehe Geltungsbeginn). -/
def seit2015 : Datum := ⟨2015, 1, 1⟩

/-! ## Vorrückung (§ 29) -/

/-- § 29 Abs 1: Die Entlohnungsstufe, die nach `jahre` berücksichtigten Jahren erreicht ist, ohne Rücksicht auf die höchste Stufe der
Gruppe. `stufeNull`: Die Gruppe hat eine Entlohnungsstufe 0. -/
def stufeNachJahren (stufeNull : Bool) (jahre : Nat) : Nat :=
  if stufeNull then (if jahre < 3 then 0 else 1 + (jahre - 3) / 2)
  else (if jahre < 5 then 1 else 2 + (jahre - 5) / 2)

/-- § 29 Abs 1 mit der höchsten Stufe `hoechst` der Gruppe. -/
def stufe (stufeNull : Bool) (hoechst jahre : Nat) : Nat := min (stufeNachJahren stufeNull jahre) hoechst

/-- Mehr berücksichtigte Jahre ergeben nie eine niedrigere Stufe. -/
theorem noe_stufe_monoton (n : Bool) (h : Nat) {a b : Nat} (hab : a ≤ b) : stufe n h a ≤ stufe n h b := by
  unfold stufe stufeNachJahren
  cases n <;> simp <;> split <;> split <;> omega

example : stufe true 20 2 = 0 ∧ stufe true 20 3 = 1 ∧ stufe true 20 4 = 1 ∧ stufe true 20 5 = 2 := by decide
example : stufe false 20 0 = 1 ∧ stufe false 20 4 = 1 ∧ stufe false 20 5 = 2 ∧ stufe false 20 7 = 3 := by decide
example : stufe true 4 40 = 4 := by decide
example : stufe true 20 3 ≤ stufe true 20 11 := noe_stufe_monoton _ _ (by decide)

/-- § 29 Abs 3: Der Tag der Vorrückung zum maßgebenden Zeitpunkt `d`. `none` vor dem Geltungsbeginn. -/
def vorrueckungsTermin (d : Datum) : Option Datum :=
  if Datum.lt d seit2015 then none
  else if decide (10 < d.monat) || (d.monat == 10 && decide (2 ≤ d.tag)) then some ⟨d.jahr + 1, 1, 1⟩
  else if decide (d.monat < 4) || (d.monat == 4 && d.tag == 1) then some ⟨d.jahr, 1, 1⟩
  else some ⟨d.jahr, 7, 1⟩

/-- Der Termin ist immer ein 1. Jänner oder 1. Juli im Kalenderjahr des maßgebenden Tages oder im folgenden. -/
theorem termin_nach_vortag (d t : Datum) (h : vorrueckungsTermin d = some t) :
    t.tag = 1 ∧ (t.monat = 1 ∨ t.monat = 7) ∧ (t.jahr = d.jahr ∨ t.jahr = d.jahr + 1) := by
  unfold vorrueckungsTermin at h
  split at h
  · simp at h
  · split at h
    · injection h with h; subst h; simp
    · split at h
      · injection h with h; subst h; simp
      · injection h with h; subst h; simp

example : vorrueckungsTermin ⟨2027, 10, 2⟩ = some ⟨2028, 1, 1⟩ := by decide
example : vorrueckungsTermin ⟨2027, 10, 1⟩ = some ⟨2027, 7, 1⟩ := by decide
example : vorrueckungsTermin ⟨2027, 4, 1⟩ = some ⟨2027, 1, 1⟩ := by decide
example : vorrueckungsTermin ⟨2027, 4, 2⟩ = some ⟨2027, 7, 1⟩ := by decide
example : vorrueckungsTermin ⟨2027, 12, 31⟩ = some ⟨2028, 1, 1⟩ := by decide
example : vorrueckungsTermin ⟨2028, 1, 1⟩ = some ⟨2028, 1, 1⟩ := by decide
example : vorrueckungsTermin ⟨2014, 12, 31⟩ = none := by decide
example : (⟨2028, 1, 1⟩ : Datum).tag = 1 ∧ ((⟨2028, 1, 1⟩ : Datum).monat = 1 ∨ (⟨2028, 1, 1⟩ : Datum).monat = 7) ∧
    ((⟨2028, 1, 1⟩ : Datum).jahr = 2027 ∨ (⟨2028, 1, 1⟩ : Datum).jahr = 2027 + 1) :=
  termin_nach_vortag ⟨2027, 10, 2⟩ _ (by decide)

/-! ## Außerordentliche Vorrückung (§ 30) -/

/-- § 30 Abs 2: höchstens drei Stufen (oder Höchststufenzulagen) auf einmal. -/
def ausserordentlichStufenZulaessig (stufen : Nat) : Bool := decide (stufen ≤ 3)

/-- § 30 Abs 3: nur zum 1. Jänner oder 1. Juli. Der Satz nennt die höhere Entlohnungsstufe; das Modell wendet ihn auch auf die
Höchststufenzulage an (Lesart nach Abs 1, der beide zusammen nennt). -/
def ausserordentlichTagZulaessig (d : Datum) : Bool := d.tag == 1 && (d.monat == 1 || d.monat == 7)

/-- § 30 Abs 2 und 3: Steht § 30 einer außerordentlichen Vorrückung mit dieser Stufenzahl zu diesem Tag entgegen? `true` heißt nur, dass
die Grenzen eingehalten sind (ob vorgerückt wird, ist Ermessen). -/
def ausserordentlichImRahmen (stufen : Nat) (d : Datum) : Bool :=
  ausserordentlichStufenZulaessig stufen && ausserordentlichTagZulaessig d

example : ausserordentlichImRahmen 3 ⟨2027, 7, 1⟩ = true ∧ ausserordentlichImRahmen 4 ⟨2027, 7, 1⟩ = false ∧
    ausserordentlichImRahmen 1 ⟨2027, 2, 1⟩ = false ∧ ausserordentlichImRahmen 1 ⟨2027, 1, 2⟩ = false := by decide

/-! ## Höchststufenzulage (§ 23 Abs 3) -/

/-- § 23 Abs 3: Höchststufenzulage in Cent nach `jahre` in der höchsten Stufe; `letzte` und `vorletzte` sind die Entgelte dieser Stufen
in Cent. -/
def hoechststufenzulage (letzte vorletzte jahre : Nat) : Nat := jahre / 2 * (letzte - vorletzte)

example : hoechststufenzulage 300000 290000 1 = 0 ∧ hoechststufenzulage 300000 290000 2 = 10000 ∧
    hoechststufenzulage 300000 290000 5 = 20000 := by decide

/-! ## Ergänzungszulage (§ 31 Abs 6 bis 8) -/

/-- § 31 Abs 7 und 8: Voraussetzungen der besonderen Ergänzungszulage. -/
structure Ueberstellung where
  /-- lit a: Die Überstellung erfolgt aus dem Grunde des § 58. -/
  wegenParagraph58 : Bool
  /-- lit b: volle Dienstjahre nach § 31 Abs 8 Satz 1 (nur zur Gänze angerechnete Zeiten). -/
  dienstjahre : Nat
  /-- § 31 Abs 8 Satz 2: anerkannter Dienstunfall ohne Vorsatz oder grobe Fahrlässigkeit oder anerkannte Berufskrankheit, durch die die
  Unfähigkeit zur bisherigen Tätigkeit verursacht wurde. -/
  unfallOderBerufskrankheit : Bool
  /-- lit c: mindestens durchschnittliche Dienstleistung in den letzten zwei Jahren. -/
  durchschnittlich : Wertung := .offen

/-- § 31 Abs 7 und 8: Gebührt die Ergänzung auf das Entgelt der bisherigen Gruppe? -/
def besondereErgaenzung (u : Ueberstellung) : Wertung :=
  (Wertung.ofBool (u.wegenParagraph58 && (decide (20 ≤ u.dienstjahre) || u.unfallOderBerufskrankheit))).und u.durchschnittlich

/-- § 31 Abs 6 und 7: Ergänzungszulage in Cent bei bisherigem Entgelt `bisher` (bei der Überstellung), dem Entgelt `neu` in der neuen
Gruppe und dem `jeweilig`, das in der bisherigen Gruppe jetzt zustünde (alle einschließlich Teuerungszulage). Bei offener Wertung nach
Abs 7 ist der Betrag offen (`none`), wenn er davon abhängt. -/
def ergaenzungszulage (u : Ueberstellung) (bisher jeweilig neu : Nat) : Option Nat :=
  match besondereErgaenzung u with
  | .ja => some (jeweilig - neu)
  | .nein => some (bisher - neu)
  | .offen => if jeweilig - neu = bisher - neu then some (bisher - neu) else none

/-- Ohne Überstellung aus dem Grunde des § 58 bleibt es beim Vergleich mit dem bisherigen Entgelt (§ 31 Abs 6). -/
theorem ohne_paragraph58 (u : Ueberstellung) (h : u.wegenParagraph58 = false) (b j n : Nat) :
    ergaenzungszulage u b j n = some (b - n) := by
  have : besondereErgaenzung u = .nein := by
    unfold besondereErgaenzung
    rw [h]
    cases u.durchschnittlich <;> rfl
  simp [ergaenzungszulage, this]

example : ergaenzungszulage ⟨true, 20, false, .ja⟩ 250000 270000 240000 = some 30000 := by decide
example : ergaenzungszulage ⟨true, 19, false, .ja⟩ 250000 270000 240000 = some 10000 := by decide
example : ergaenzungszulage ⟨true, 3, true, .ja⟩ 250000 270000 240000 = some 30000 := by decide
example : ergaenzungszulage ⟨true, 20, false, .offen⟩ 250000 270000 240000 = none := by decide
example : ergaenzungszulage ⟨true, 20, false, .offen⟩ 250000 250000 240000 = some 10000 := by decide
example : ergaenzungszulage ⟨true, 20, false, .nein⟩ 250000 270000 260000 = some 0 := by decide
example : ergaenzungszulage ⟨false, 30, true, .ja⟩ 250000 270000 240000 = some 10000 := ohne_paragraph58 _ rfl _ _ _

end AustrianLawLean.NOeLVBG.Vorrueckung
