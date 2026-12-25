import AustrianLawLean.Grundlagen.Fristende

/-!
# Salzburger Parteienförderungsgesetz: Unterstützung der Landtagsarbeit (§§ 8 bis 11)

Fassung: RIS, Landesrecht Salzburg, Salzburger Parteienförderungsgesetz (Gesetzesnummer `10000389`), konsolidierte Fassung vom
25. Dezember 2026. Dokumentnummern: § 9 (`LSB40020714`, seit 13. Juni 2018), § 10 (`LSB40030176`, bis 31. Dezember 2026; ab 1. Jänner
2027 `LSB40030178`), § 11 (`LSB40017481`, seit 1. August 2015).

Zitate (wörtlich, RIS, CC BY 4.0):
* **§ 9 Abs 2:** „Die Unterstützung gebührt erstmals für den Monat, in den die erste Sitzung des Landtages nach der Landtagswahl fällt,
  und endet mit dem Monat vor der ersten Sitzung des neugewählten Landtages.“
* **§ 9 Abs 2 Satz 2:** „Wird der Antrag auf Unterstützung nicht binnen drei Monaten ab dem Wahltag bei der Landesregierung gestellt,
  gebührt die Unterstützung erst ab dem darauffolgenden Monat.“
* **§ 10 Abs 2 Satz 1:** „Die Höhe der Leistungen nach Abs 1 lit a beträgt 2.553,80 € je Mitglied der Landtagspartei bzw des
  Landtagsklubs, ausgenommen aufgenommene Mitglieder (§ 8 Abs 4 GO-LT).“
* **§ 11 Abs 5 (Auszug):** „Spenden (§ 2 Z 5) einer Person, deren Gesamtbetrag im Berichtsjahr 500 € übersteigt, sind in einer Anlage
  zum Rechenschaftsbericht im Berichtsjahr folgendermaßen auszuweisen“
* **§ 11 Abs 2 (Auszug):** „Rechenschaftsbericht und Prüfungsergebnisse einschließlich der nach Abs 1 sind dem Landesrechnungshof bis
  30. September des folgenden Jahres mitzuteilen“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

§ 9 in der modellierten Fassung seit 13. Juni 2018 (§ 16 Abs 6: §§ 4 Abs 3, 9 Abs 3, 10 Abs 2 und 3 mit Beginn der 16. Gesetzgebungsperiode).
§ 10 Abs 2 nennt 2 553,80 € seit 1. Jänner 2025 (§ 16 Abs 9); bis dahin 2 190 € wertgesichert. Die Wertsicherung (§ 10 Abs 2 Satz 2)
ist nach § 16 Abs 10 für 2026 und nach Abs 11 für 2027 und 2028 nicht anzuwenden. Ob eine Anpassung aus den übrigen Jahren in
diesen Jahren fortwirkt, sagt der Text nicht ausdrücklich (wie beim Sockelbetrag in `SbgPFG.Foerderung`). Der für ein Jahr
maßgebliche Betrag ist deshalb eine Eingabe; `gesetzestextBetragCent` ist der Betrag des Gesetzestexts ohne frühere
Anpassungen. Für Jahre vor 2025 rechnet das Modell nicht.

**Lesarten und Annahmen:**
* § 9 Abs 2: Der „darauffolgende Monat“ ist der Monat nach dem Monat, in dem der Antrag gestellt wird (die Frist ist dann schon
  versäumt). Ob ein freier Tag die Dreimonatsfrist verschiebt, ist offen.
* Monate sind als Jahr mal 12 plus Monatsindex (Jänner 0) gezählt.
* § 10 Abs 3: Die durchschnittlichen Bruttopersonalkosten je Entlohnungsgruppe sind Eingaben in Cent; die Stärke zählt ohne
  aufgenommene Mitglieder. Zur Verfügung gestellte Bedienstete mindern den Betrag um ihre Kosten; mehr als den ganzen Betrag zu
  mindern, ist nicht geregelt, das Modell schneidet bei null ab.

## Rechtsprechung

Abfrage vom 25. Dezember 2026 (RIS, VfGH, VwGH, LVwG; ‚Fraktionsförderung Klubförderung Parteienförderung‘): 0 Treffer.

## Befunde

* **Der Jahresbetrag für Personal und Sachaufwand sinkt mit wachsender Stärke nicht, wenn die Kosten der Gruppe c höchstens das
  Doppelte der Gruppe a betragen (`sbgStaffel_monoton`); sonst kann er sinken:** Beim Übergang von acht auf neun Mitglieder kommt eine Stelle a hinzu, eine halbe
  Stelle c fällt weg.
* **Ein nach dem Ende der Dreimonatsfrist (samt möglicher Verschiebung) gestellter Antrag kann den Beginn
  verschieben (Beispiel `sbgBeginn_spaeter_antrag`).**

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 11 Salzburger Parteienförderungsgesetz: Beginn, Monatsbetrag, Personalstaffel, Spendenausweis | `sbgStaffel_monoton`, `sbgBeginn_spaeter_antrag`

namespace AustrianLawLean.SbgPFG.Fraktionen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 9 und § 10 Abs 3 in der gerechneten Fassung seit dem 13. Juni 2018 (§ 16 Abs 6, Beginn der 16. Gesetzgebungsperiode). -/
def geltungsbeginn : Datum := ⟨2018, 6, 13⟩

/-! ## § 9 Beginn, Ende, Fälligkeit -/

/-- Monatszähler: Jahr mal 12 plus Monat minus 1. -/
def monatIndex (d : Datum) : Nat := d.jahr * 12 + (d.monat - 1)

/-- § 9 Abs 2: der erste Monat, für den die Unterstützung gebührt. `sitzung`: erste Sitzung des Landtages nach der Wahl;
`antrag`: Tag des Einlangens. `none`: offen, weil der Antrag zwischen den beiden möglichen Enden der Dreimonatsfrist liegt, oder
die erste Sitzung vor dem 13. Juni 2018 liegt. -/
def beginnMonat (wahltag sitzung antrag : Datum) : Option Nat :=
  if Datum.lt sitzung geltungsbeginn then none else
    match rechtzeitigMitOderOhneVerschiebung (Datum.plusMonate wahltag 3) antrag with
    | .ja => some (monatIndex sitzung)
    | .nein => some (Nat.max (monatIndex sitzung) (monatIndex antrag + 1))
    | .offen => none

/-- § 9 Abs 2: der letzte Monat, für den die Unterstützung gebührt: der Monat vor der ersten Sitzung des neugewählten
Landtages. -/
def endeMonat (neueSitzung : Datum) : Nat := monatIndex neueSitzung - 1

/-- § 9 Abs 4: Fälligkeitsmonate (1 bis 12) der vierteljährlichen Leistungen nach § 10 Abs 1 lit b. -/
def quartalsFaelligkeiten : List Nat := [2, 5, 8, 11]

/-- § 9 Abs 4: beginnt die Unterstützung nicht am Beginn eines Kalendervierteljahres, werden die Beträge bis zum Ende dieses
Vierteljahres zum nächsten Fälligkeitsmonat entrichtet. `monat` 1 bis 12. -/
def nachzahlungNoetig (monat : Nat) : Bool :=
  decide (monat ≠ 1 ∧ monat ≠ 4 ∧ monat ≠ 7 ∧ monat ≠ 10)

/-! ## § 10 Abs 2: Monatsbetrag -/

/-- § 10 Abs 2: Betrag je Mitglied in Cent nach dem Gesetzestext, ohne frühere Anpassungen (Wertsicherung). -/
def gesetzestextBetragCent : Nat := 255380

/-- § 10 Abs 2: Monatsbetrag einer Landtagspartei oder eines Klubs mit `mitglieder` Mitgliedern, davon `aufgenommene`, beim
für das `jahr` maßgeblichen Betrag je Mitglied `jeMitgliedCent`. `none`: Jahr vor 2025 oder mehr aufgenommene als Mitglieder. -/
def monatsbetragCent (jahr jeMitgliedCent mitglieder aufgenommene : Nat) : Option Nat :=
  if jahr < 2025 ∨ mitglieder < aufgenommene then none else some (jeMitgliedCent * (mitglieder - aufgenommene))

/-! ## § 10 Abs 3 und 4: Staffel der Personalkosten -/

/-- Posten der Staffel: Stellen der Gruppen a, b und c; `cHalbe` zählt halbe Stellen der Gruppe c. -/
structure Stellen where
  a : Nat
  b : Nat
  cHalbe : Nat
  deriving DecidableEq

/-- § 10 Abs 3: die Stellen nach der Zahl der Abgeordneten ohne aufgenommene. „1b 1c“ bis zwei, „1a 1b 1c“ bei drei oder vier,
„2a 1b 1,5c“ bei fünf bis acht, „3a 1b 1c“ bei neun bis zwölf, „3a 1b 1,5c“ darüber. `none`: keine Abgeordneten. -/
def stellenRegel (n : Nat) : Option Stellen :=
  if n = 0 then none
  else if n ≤ 2 then some ⟨0, 1, 2⟩
  else if n ≤ 4 then some ⟨1, 1, 2⟩
  else if n ≤ 8 then some ⟨2, 1, 3⟩
  else if n ≤ 12 then some ⟨3, 1, 2⟩
  else some ⟨3, 1, 3⟩

/-- § 10 Abs 3 am `stichtag`; `none` vor dem Geltungsbeginn. -/
def stellen (stichtag : Datum) (n : Nat) : Option Stellen :=
  if Datum.lt stichtag geltungsbeginn then none else stellenRegel n

/-- Durchschnittliche jährliche Bruttopersonalkosten je Gruppe in Cent. -/
structure Kosten where
  a : Nat
  b : Nat
  c : Nat

/-- § 10 Abs 3: Jahresbetrag in halben Cent (Stellen mal Kosten), damit 1,5 c ohne Rundung bleibt. -/
def jahresbetragHalbeCent (k : Kosten) (s : Stellen) : Nat :=
  2 * (s.a * k.a) + 2 * (s.b * k.b) + s.cHalbe * k.c

/-- § 10 Abs 4: Jahresbetrag nach Abzug der Kosten zur Verfügung gestellter Bediensteter (`bereitgestellt`, halbe Cent). Wird an
Stelle von b oder c eine a- oder b-Kraft gestellt, gibt der Aufrufer deren Kosten ein. -/
def nachAbzugHalbeCent (k : Kosten) (stichtag : Datum) (n bereitgestellt : Nat) : Option Nat :=
  (stellen stichtag n).map (fun s => jahresbetragHalbeCent k s - bereitgestellt)

/-! ## § 11 Rechenschaft -/

/-- § 11 Abs 5: Spenden einer Person, deren Jahresgesamtbetrag 500 € übersteigt, sind auszuweisen (Betrag in Cent). Vor dem Geltungsbeginn des Moduls (13. Juni 2018) antwortet die Funktion nicht, auch wenn § 11 früher galt. -/
def spendeAuszuweisen (berichtsjahr betragCent : Nat) : Option Bool :=
  if Datum.lt ⟨berichtsjahr, 12, 31⟩ geltungsbeginn then none else some (decide (50000 < betragCent))

/-- § 11 Abs 3 Z 7: sonstige Einnahmen von mehr als 5 % der Jahreseinnahmen gesondert. -/
def sonstigeEinnahmeGesondert (betragCent jahreseinnahmenCent : Nat) : Bool :=
  decide (5 * jahreseinnahmenCent < 100 * betragCent)

/-- § 11 Abs 4 Z 10: sonstige Aufwände über 10 000 € gesondert. -/
def sonstigerAufwandGesondert (betragCent : Nat) : Bool := decide (1000000 < betragCent)

/-- § 11 Abs 2: Mitteilung an den Landesrechnungshof bis 30. September des folgenden Jahres. -/
def mitteilungsFrist (berichtsjahr : Nat) : Datum := ⟨berichtsjahr + 1, 9, 30⟩

/-! ## Sätze -/

/-- § 9 Abs 2: Wahl am 23. April 2028, Sitzung im Juni 2028. Ein Antrag bis 23. Juli 2028 (ein Sonntag, daher bis 24. offen)
lässt den Beginn beim Sitzungsmonat; ein Antrag am 25. Juli verschiebt ihn auf August. -/
theorem sbgBeginn_spaeter_antrag :
    beginnMonat ⟨2028, 4, 23⟩ ⟨2028, 6, 14⟩ ⟨2028, 7, 21⟩ = some (monatIndex ⟨2028, 6, 1⟩) ∧
    beginnMonat ⟨2028, 4, 23⟩ ⟨2028, 6, 14⟩ ⟨2028, 7, 24⟩ = none ∧
    beginnMonat ⟨2028, 4, 23⟩ ⟨2028, 6, 14⟩ ⟨2028, 7, 25⟩ = some (monatIndex ⟨2028, 8, 1⟩) := by
  decide +kernel

/-- § 9 Abs 2: die erste Sitzung des neuen Landtags im Juni 2028 beendet die alte Unterstützung mit Mai 2028. -/
theorem sbgEnde_vormonat : endeMonat ⟨2028, 6, 14⟩ = monatIndex ⟨2028, 5, 1⟩ := by decide

/-- § 9 Abs 4: ein Beginn im Juni verlangt die Nachzahlung zum nächsten Fälligkeitsmonat, ein Beginn im Juli nicht. -/
theorem sbgNachzahlung : nachzahlungNoetig 6 = true ∧ nachzahlungNoetig 7 = false := by decide

/-- § 10 Abs 2: aufgenommene Mitglieder zählen nicht; mehr aufgenommene als Mitglieder und Jahre vor 2025 sind `none`. -/
theorem sbgMonatsbetrag :
    monatsbetragCent 2026 gesetzestextBetragCent 5 1 = some 1021520 ∧ monatsbetragCent 2025 260000 5 0 = some 1300000 ∧
    monatsbetragCent 2024 gesetzestextBetragCent 5 1 = none ∧ monatsbetragCent 2026 gesetzestextBetragCent 2 2 = some 0 ∧
    monatsbetragCent 2026 gesetzestextBetragCent 2 3 = none := by
  decide

/-- § 10 Abs 3: die Grenzen der Staffel. -/
theorem sbgStaffel_grenzen :
    stellen geltungsbeginn 2 = some ⟨0, 1, 2⟩ ∧ stellen geltungsbeginn 3 = some ⟨1, 1, 2⟩ ∧
    stellen geltungsbeginn 4 = some ⟨1, 1, 2⟩ ∧ stellen geltungsbeginn 5 = some ⟨2, 1, 3⟩ ∧
    stellen geltungsbeginn 8 = some ⟨2, 1, 3⟩ ∧ stellen geltungsbeginn 9 = some ⟨3, 1, 2⟩ ∧
    stellen geltungsbeginn 12 = some ⟨3, 1, 2⟩ ∧ stellen geltungsbeginn 13 = some ⟨3, 1, 3⟩ ∧
    stellen geltungsbeginn 0 = none ∧ stellen ⟨2018, 6, 12⟩ 5 = none := by
  decide +kernel

/-- § 10 Abs 3: wachsende Stärke senkt den Jahresbetrag nicht, **wenn** die Kosten der Gruppe c höchstens das Doppelte der Gruppe a
betragen (beim Schritt von acht auf neun kommt eine a-Stelle und geht eine halbe c-Stelle). -/
theorem sbgStaffel_monoton (k : Kosten) (hk : k.c ≤ 2 * k.a) (n m : Nat) (hn : 0 < n) (h : n ≤ m) :
    ∃ s t, stellenRegel n = some s ∧ stellenRegel m = some t ∧ jahresbetragHalbeCent k s ≤ jahresbetragHalbeCent k t := by
  unfold stellenRegel
  have h0 : n ≠ 0 := by omega
  have h1 : m ≠ 0 := by omega
  simp only [h0, h1, ite_false]
  by_cases a2 : n ≤ 2 <;> by_cases a4 : n ≤ 4 <;> by_cases a8 : n ≤ 8 <;> by_cases a12 : n ≤ 12 <;>
  by_cases b2 : m ≤ 2 <;> by_cases b4 : m ≤ 4 <;> by_cases b8 : m ≤ 8 <;> by_cases b12 : m ≤ 12 <;>
  first
    | omega
    | (simp only [a2, a4, a8, a12, b2, b4, b8, b12, ite_true, ite_false]
       refine ⟨_, _, rfl, rfl, ?_⟩
       simp only [jahresbetragHalbeCent]
       omega)

example : ∃ s t, stellenRegel 8 = some s ∧ stellenRegel 9 = some t ∧
    jahresbetragHalbeCent ⟨6000000, 4000000, 3000000⟩ s ≤ jahresbetragHalbeCent ⟨6000000, 4000000, 3000000⟩ t :=
  sbgStaffel_monoton _ (by decide) 8 9 (by decide) (by decide)

/-- § 10 Abs 3: ohne die Bedingung an die Kosten kann der Betrag beim Schritt von acht auf neun sinken. -/
theorem sbgStaffel_kann_sinken :
    jahresbetragHalbeCent ⟨100, 100, 300⟩ ⟨3, 1, 2⟩ < jahresbetragHalbeCent ⟨100, 100, 300⟩ ⟨2, 1, 3⟩ := by
  decide

/-- § 10 Abs 4: der Abzug mindert höchstens bis null. -/
theorem sbgAbzug : nachAbzugHalbeCent ⟨100, 100, 100⟩ geltungsbeginn 2 100 = some 300 ∧
    nachAbzugHalbeCent ⟨100, 100, 100⟩ geltungsbeginn 2 10000 = some 0 := by
  decide +kernel

/-- § 11 Abs 3, 4, 5: die drei Schwellen sind streng (genau 500 €, 5 % und 10 000 € sind noch nicht „über“). -/
theorem sbgRechenschaft_schwellen :
    spendeAuszuweisen 2026 50000 = some false ∧ spendeAuszuweisen 2026 50001 = some true ∧
    spendeAuszuweisen 2017 50001 = none ∧
    sonstigeEinnahmeGesondert 500 10000 = false ∧ sonstigeEinnahmeGesondert 501 10000 = true ∧
    sonstigerAufwandGesondert 1000000 = false ∧ sonstigerAufwandGesondert 1000001 = true ∧
    mitteilungsFrist 2026 = ⟨2027, 9, 30⟩ := by
  decide +kernel

end AustrianLawLean.SbgPFG.Fraktionen
