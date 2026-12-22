import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.HeizKG.Abrechnung
import AustrianLawLean.HeizKG.Uebergang
import AustrianLawLean.HeizKG.WechselGrundbuch

/-!
# Heizkosten: Vorauszahlung, Berichtigung, Abnehmerwechsel (§ 21 Abs 1 und 2, § 22 Abs 1 und 2, § 23 HeizKG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, HeizKG (Gesetzesnummer `10007277`): § 21 (`NOR40234280`), § 22 (`NOR40234281`), § 23 (`NOR40234282`). Vorfassung am 1. Juni 2021: § 21 (`NOR12078893`), § 22 (`NOR12078894`), § 23 (`NOR12078895`).

Zitate:
* **§§ 21, 22 HeizKG:**
* **§ 21 HeizKG:**
  * § 21 Abs 1: „Zur Deckung der im Lauf einer Abrechnungsperiode fällig werdenden Versorgungskosten kann am fünften eines jeden Kalendermonats der Abrechnungsperiode ein gleichbleibender Betrag vorgeschrieben werden.“
  * § 21 Abs 2: „Dieser Betrag ist aus dem auf das jeweilige Nutzungsobjekt entfallenden Anteil des Gesamtbetrags der Versorgungskosten für die vorangegangene Abrechnungsperiode zu ermitteln und kann während der Abrechnungsperiode nur insoweit angepasst werden, als erhebliche, bei der Ermittlung nicht berücksichtigte Änderungen eingetreten sind.“
  * § 22 Abs 1 Sätze 1 und 2: „Ergibt sich vor dem Ablauf der in § 24 vorgesehenen Frist die Notwendigkeit, eine gehörig gelegte Abrechnung richtigzustellen, so hat der Abgeber allen betroffenen Abnehmern […] binnen vier Wochen nach Ablauf der in § 24 vorgesehenen Frist eine Information über Inhalt, Grund und Auswirkungen der Berichtigung zu übersenden.“
  * § 22 Abs 2: „Sich aus der Berichtigung ergebende Überschüsse oder Fehlbeträge sind binnen drei Monaten nach Ablauf der in § 24 vorgesehenen Frist zu bezahlen.“
* **§ 23 HeizKG:**
  * § 23 Abs 1: „Im Fall eines Wärmeabnehmerwechsels kann der scheidende oder der neue Abnehmer verlangen, daß auf seine Kosten eine Zwischenermittlung der auf das Nutzungsobjekt entfallenden Verbrauchsanteile vorgenommen wird.“
  * § 23 Abs 2 Satz 1: „Eine Zwischenermittlung hinsichtlich Raumwärme kann entweder durch eine Zwischenablesung oder durch eine dem Stand der Technik entsprechende Hochrechnung erfolgen.“
  * § 23 Abs 2 Satz 2: „Die verbrauchsunabhängigen Kosten sind nach gleich hohen monatlichen Anteilen zu berechnen.“
  * § 23 Abs 3 Satz 1: „Eine Zwischenermittlung hinsichtlich Warmwasser kann entweder durch eine Zwischenablesung oder durch eine dem Stand der Technik entsprechenden Hochrechnung – allenfalls anhand des entsprechenden Vorjahresverbrauchs – erfolgen.“
  * § 23 Abs 3 Satz 2: „Die verbrauchsunabhängigen Kosten sind nach gleich hohen monatlichen Anteilen zu berechnen.“
  * § 23 Abs 4 Satz 1: „Eine Zwischenermittlung hinsichtlich Raumkälte kann entweder durch eine Zwischenablesung oder durch eine dem Stand der Technik entsprechende Hochrechnung erfolgen.“
  * § 23 Abs 4 Satz 2: „Die verbrauchsunabhängigen Kosten sind nach gleich hohen monatlichen Anteilen zu berechnen.“
  * § 23 Abs 5 Satz 1: „Fehlbeträge, die sich aus der Abrechnung ergeben, sind von demjenigen nachzuzahlen, in dessen Nutzungszeitraum der jeweilige Fehlbetrag angefallen ist.“
  * § 23 Abs 5 Satz 2: „Überschüsse kann nur derjenige zurückfordern, in dessen Nutzungszeitraum der jeweilige Überschuss angefallen ist.“
  * § 23 Abs 5 Satz 3: „Wird bei einem Abnehmerwechsel keine Zwischenermittlung vorgenommen, so ist der Verbrauch nach gleich hohen monatlichen Anteilen und nur insoweit zu berücksichtigen, als der Abnehmerwechsel während der der Rechnungslegung unmittelbar vorangegangenen Abrechnungsperiode eingetreten ist.“
  * § 23 Abs 6 Satz 1: „Endet das Nutzungsverhältnis während der Abrechnungsperiode, so hat der scheidende Abnehmer dem Abgeber seinen neuen Wohnsitz oder gewöhnlichen Aufenthalt bekanntzugeben; in diesem Fall ist dem Abnehmer die Information über die nächste Abrechnung an die angegebene Anschrift zu übersenden.“
  * § 23 Abs 6 Satz 2: „Unterläßt der scheidende Abnehmer diese Bekanntgabe, so genügt für eine gehörige Rechnungslegung ihm gegenüber die Zusendung der Information über die Abrechnung an die Anschrift des Nutzungsobjekts.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, je § erste zehn Treffer: § 22 und § 23 je 0 Treffer; § 21 1 Treffer (RS0107091, zu Abs 5 und 6, in `HeizKG.Abrechnung`). 0 Treffer heißt nur, dass unter der Norm nichts verzeichnet ist. Nicht abgefragt: VwGH und VfGH.

## Spannungen

**Wortlautfragen:**
* § 23 Abs 5 Satz 3 spricht von ‚Verbrauch‘ nach gleich hohen monatlichen Anteilen; die verbrauchsunabhängigen Kosten nennt Satz 3 nicht (bei Zwischenermittlung ordnen Abs 2 bis 4 Monatsanteile an). Das Modell teilt ohne Zwischenermittlung nur den Verbrauchsteil.
* § 23 Abs 5 Satz 3 sagt nicht, wer den Verbrauch trägt, wenn der Wechsel nicht in der vorangegangenen Periode lag; das Modell liefert dort `none`.
* § 22 Abs 1: Ob die Frist von vier Wochen vom rechnerischen oder vom nach § 903 ABGB verlängerten Ende der Einwendungsfrist läuft, sagt der Text nicht; das Modell rechnet ab dem verlängerten Ende.

## Befunde

* **Vorauszahlung am Fünften (`vorschreibung_beispiele`):** Die geltende Fassung erlaubt die Vorschreibung am fünften, die Vorfassung am Monatsersten.
* **Wechsel in der Periode (`zwischenermittlung_bei_wechsel`):** Wo § 14 Abs 3 die §§ 21 und 23 anwendet, kann der neue Abnehmer die Zwischenermittlung verlangen.
* **Kein Gewinn aus der Aufteilung (`monatsteile_summe_le`):** Die abgerundeten Monatsteile ergeben zusammen nie mehr als den
  aufzuteilenden Betrag; wer was trägt, zeigt `schuldner_beispiele`.

**Annahmen:** Monate zählen als volle Monate; wann ein Fehlbetrag angefallen ist, ist Eingabe als Tag. Die Berichtigungsinformation setzt eine gehörig gelegte Abrechnung voraus.

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach der Behebung der Review-Befunde): geänderte Definitionen 7 gültige Mutanten, alle getötet.

## Nicht modelliert

* @nicht-modelliert p21/abs6/satz2-3: RIS-Anmerkung zu den ersetzten Wörtern, keine Rechtsregel.
* @nicht-modelliert p22/abs3/satz2-3: RIS-Anmerkung zu den ersetzten Wörtern, keine Rechtsregel.
* § 21 Abs 3 bis 6 und § 22 Abs 3 rechnet `HeizKG.Abrechnung`; der Stand der Technik bei Hochrechnungen ist eine Wertung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 21 bis 23 HeizKG (Vorauszahlung, Berichtigung, Abnehmerwechsel) | `vorschreibung_beispiele`, `anpassung_beispiele`, `zwischenermittlung_bei_wechsel`, `schuldner_beispiele`, `monatsteile_summe_le`

namespace AustrianLawLean.HeizKG.Ausgleich

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Fristkalender Regel argKalender)
open AustrianLawLean.HeizKG.Uebergang (abrechnungsrecht Recht)
open AustrianLawLean.HeizKG.WechselGrundbuch (Wechsel regelnBeiWechsel)
open AustrianLawLean.HeizKG.Abrechnung (monatsanteil)

/-! ## Vorauszahlung (§ 21 Abs 1 und 2) -/

/-- Der Tag des Monats, an dem vorgeschrieben werden kann. -/
def vorschreibungstag : Recht → Option Nat
  | .geltend => some 5
  | .vorfassung => some 1
  | .offen => none

/-- § 21 Abs 1: Ein gleichbleibender Betrag kann am fünften (Vorfassung: ersten) eines Monats der Abrechnungsperiode
    vorgeschrieben werden. `some true`: die Norm erlaubt es; `none`: nichts sagt (anderer Tag, außerhalb der Periode,
    wechselnder Betrag, offene Fassung).

    @key p21/abs1 -/
def vorschreibungErlaubt (periodenBeginn periodenEnde tag : Datum) (gleichbleibend : Bool) : Option Bool :=
  if vorschreibungstag (abrechnungsrecht periodenBeginn periodenEnde) = some tag.tag &&
      Datum.le periodenBeginn tag && Datum.le tag periodenEnde && gleichbleibend then some true else none

/-- Der fünfte, der erste in der Vorfassung, außerhalb der Periode, wechselnder Betrag. -/
theorem vorschreibung_beispiele :
    vorschreibungErlaubt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 3, 5⟩ true = some true ∧
    vorschreibungErlaubt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 3, 1⟩ true = none ∧
    vorschreibungErlaubt ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ ⟨2020, 3, 1⟩ true = some true ∧
    vorschreibungErlaubt ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ ⟨2020, 3, 5⟩ true = none ∧
    vorschreibungErlaubt ⟨2021, 1, 1⟩ ⟨2021, 12, 31⟩ ⟨2021, 3, 5⟩ true = none ∧
    vorschreibungErlaubt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2026, 1, 5⟩ true = none ∧
    vorschreibungErlaubt ⟨2025, 6, 6⟩ ⟨2025, 12, 31⟩ ⟨2025, 6, 5⟩ true = none ∧
    vorschreibungErlaubt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨2025, 3, 5⟩ false = none := by decide

/-- Der erste und der letzte Tag der Periode zählen mit. -/
theorem vorschreibung_grenztage :
    vorschreibungErlaubt ⟨2025, 1, 5⟩ ⟨2025, 12, 31⟩ ⟨2025, 1, 5⟩ true = some true ∧
    vorschreibungErlaubt ⟨2025, 1, 1⟩ ⟨2025, 12, 5⟩ ⟨2025, 12, 5⟩ true = some true := by decide

/-- § 21 Abs 2: Anpassung während der Periode nur insoweit, als erhebliche, bei der Ermittlung nicht berücksichtigte
    Änderungen eingetreten sind: höchstens der durch sie belegte Teil (`belegt`) der verlangten Änderung. `none`: offen,
    ob die Änderungen erheblich sind.

    @key p21/abs2 -/
def zulaessigeAnpassung (verlangt belegt : Nat) (erheblich : Wertung) (beiErmittlungBeruecksichtigt : Bool) : Option Nat :=
  if beiErmittlungBeruecksichtigt then some 0
  else match erheblich with
    | .ja => some (min verlangt belegt)
    | .nein => some 0
    | .offen => none

/-- Nur erheblich und nicht berücksichtigt, höchstens der belegte Teil. -/
theorem anpassung_beispiele :
    zulaessigeAnpassung 50 30 .ja false = some 30 ∧ zulaessigeAnpassung 20 30 .ja false = some 20 ∧
    zulaessigeAnpassung 50 30 .nein false = some 0 ∧ zulaessigeAnpassung 50 30 .ja true = some 0 ∧
    zulaessigeAnpassung 50 30 .offen false = none := by decide

/-! ## Berichtigung (§ 22 Abs 1 und 2) -/

/-- § 22 Abs 1: Frist der Information über Inhalt, Grund und Auswirkungen: vier Wochen nach Ablauf der Frist des § 24
    (ab Rechnungslegung sechs Monate), auf einem freien Tag der nächste Werktag.

    @key p22/abs1/satz2 -/
def berichtigungsInfoBis (k : Fristkalender) (rechnungslegung : Datum) : Ende :=
  k.auswerten fun frei => Regel.zivilrecht.verschiebe k frei
    (Regel.zivilrecht.verschiebe k frei (Datum.toTag (Datum.plusMonate rechnungslegung 6)) + 28)

/-- § 22 Abs 2: Überschüsse und Fehlbeträge aus der Berichtigung sind binnen drei Monaten nach Ablauf der Frist des
    § 24 zu bezahlen.

    @key p22/abs2 -/
def berichtigungsAusgleichBis (k : Fristkalender) (rechnungslegung : Datum) : Ende :=
  k.auswerten fun frei => Regel.zivilrecht.verschiebe k frei
    (Datum.toTag (Datum.plusMonate (Datum.ofTag
      (Regel.zivilrecht.verschiebe k frei (Datum.toTag (Datum.plusMonate rechnungslegung 6)))) 3))

/-- § 22 Abs 1 Satz 1: Zeigt sich vor Ablauf der Frist des § 24 die Notwendigkeit, eine gehörig gelegte Abrechnung
    richtigzustellen, ist zu informieren (`some ja`). `none`: nicht gehörig gelegt oder erst nach Fristablauf.

    @key p22/abs1/satz1 -/
def berichtigungsPflicht (k : Fristkalender) (gehoerigGelegt : Bool) (rechnungslegung erkannt : Datum) : Option Wertung :=
  if !gehoerigGelegt then none
  else match (Abrechnung.einwendungsfrist k rechnungslegung).rechtzeitig (Datum.toTag erkannt) with
    | .ja => some .ja
    | .nein => none
    | .offen => some .offen

/-- Rechnungslegung am 30. Juni 2027: Die Frist des § 24 endet am 30. Dezember 2027; vier Wochen später ist der
    27. Jänner 2028, drei Monate später der 30. März 2028. -/
theorem berichtigung_fristen_beispiele :
    berichtigungsInfoBis (argKalender .offen) ⟨2027, 6, 30⟩ = .am (Datum.toTag ⟨2028, 1, 27⟩) ∧
    berichtigungsAusgleichBis (argKalender .offen) ⟨2027, 6, 30⟩ = .am (Datum.toTag ⟨2028, 3, 30⟩) ∧
    berichtigungsPflicht (argKalender .offen) true ⟨2027, 6, 30⟩ ⟨2027, 12, 30⟩ = some .ja ∧
    berichtigungsPflicht (argKalender .offen) true ⟨2027, 6, 30⟩ ⟨2027, 12, 31⟩ = none ∧
    berichtigungsPflicht (argKalender .offen) false ⟨2027, 6, 30⟩ ⟨2027, 7, 1⟩ = none := by decide

/-- Hängt das Fristende vom Karfreitag ab, bleibt auch die Berichtigungspflicht offen. -/
theorem berichtigungspflicht_karfreitag :
    berichtigungsPflicht (argKalender .offen) true ⟨2026, 9, 26⟩ ⟨2027, 3, 29⟩ = some .offen := by decide

/-! ## Abnehmerwechsel (§ 23) -/

/-- Die Beteiligten eines Wechsels. -/
inductive Partei where
  | scheidend
  | neu
  | dritte
  deriving DecidableEq, Repr

/-- § 23 Abs 1: Bei einem Abnehmerwechsel können der scheidende oder der neue Abnehmer die Zwischenermittlung auf ihre
    Kosten verlangen: Ergebnis ist, wer zahlt. `none`: kein Anspruch nach Abs 1 (Abgeberwechsel oder Dritte).

    @key p23/abs1 -/
def zwischenermittlungKosten (w : Wechsel) (verlangt : Partei) : Option Partei :=
  match w, verlangt with
  | .abnehmer _, .scheidend => some .scheidend
  | .abnehmer _, .neu => some .neu
  | _, _ => none

/-- Brücke zu § 14 Abs 3: Wo dieser die §§ 21 und 23 anwendet, kann der neue Abnehmer die Zwischenermittlung
    verlangen. -/
theorem zwischenermittlung_bei_wechsel (w : Wechsel) (b e t : Datum) (h : regelnBeiWechsel w b e t = some [21, 23]) :
    zwischenermittlungKosten w .neu = some .neu := by
  cases w with
  | abnehmer n => rfl
  | abgeber n => simp [regelnBeiWechsel] at h

/-- Alle Fälle. -/
theorem zwischenermittlung_beispiele :
    zwischenermittlungKosten (.abnehmer "C") .scheidend = some .scheidend ∧
    zwischenermittlungKosten (.abnehmer "C") .neu = some .neu ∧ zwischenermittlungKosten (.abnehmer "C") .dritte = none ∧
    zwischenermittlungKosten (.abgeber "D") .neu = none := by decide

/-- Methode der Zwischenermittlung. -/
inductive Methode where
  | zwischenablesung
  | hochrechnung
  | andere
  deriving DecidableEq, Repr

/-- § 23 Abs 2 bis 4 (Raumwärme, Warmwasser, Raumkälte, seit 5. Juni 2021): Zwischenablesung oder Hochrechnung nach dem
    Stand der Technik (Wertung). `none`: andere Methode oder keine sicher geltende Fassung.

    @key p23/abs2/satz1, p23/abs3/satz1, p23/abs4/satz1 -/
def zwischenermittlungGenuegt (periodenBeginn periodenEnde : Datum) (m : Methode) (standDerTechnik : Wertung) :
    Option Wertung :=
  if abrechnungsrecht periodenBeginn periodenEnde ≠ .geltend then none
  else match m with
    | .zwischenablesung => some .ja
    | .hochrechnung => some standDerTechnik
    | .andere => none

/-- Ablesung genügt immer, Hochrechnung nach Wertung, alte Periode keine Aussage. -/
theorem methode_beispiele :
    zwischenermittlungGenuegt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .zwischenablesung .nein = some .ja ∧
    zwischenermittlungGenuegt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .hochrechnung .nein = some .nein ∧
    zwischenermittlungGenuegt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .hochrechnung .ja = some .ja ∧
    zwischenermittlungGenuegt ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .andere .ja = none ∧
    zwischenermittlungGenuegt ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ .zwischenablesung .ja = none := by decide

/-- Gleich hohe monatliche Anteile: (scheidender, neuer). -/
def monatsteile (kosten monateScheidend periodenMonate : Nat) : Nat × Nat :=
  (monatsanteil kosten monateScheidend periodenMonate, monatsanteil kosten (periodenMonate - monateScheidend) periodenMonate)

/-- § 23 Abs 2 Satz 2, Abs 3 Satz 2, Abs 4 Satz 2: Die verbrauchsunabhängigen Kosten werden nach gleich hohen
    monatlichen Anteilen berechnet: (scheidender, neuer). `none`: keine sicher geltende Fassung (die Vorfassung
    `NOR12078895` kennt diese Regel nicht).

    @key p23/abs2/satz2, p23/abs3/satz2, p23/abs4/satz2 -/
def unabhaengigeTeile (periodenBeginn periodenEnde : Datum) (kosten monateScheidend periodenMonate : Nat) :
    Option (Nat × Nat) :=
  if abrechnungsrecht periodenBeginn periodenEnde ≠ .geltend then none
  else some (monatsteile kosten monateScheidend periodenMonate)

/-- Nie mehr als die Kosten. -/
theorem monatsteile_summe_le (kosten m p : Nat) (h : m ≤ p) :
    (monatsteile kosten m p).1 + (monatsteile kosten m p).2 ≤ kosten :=
  Abrechnung.wechselanteile_summe_le kosten m p h

/-- § 23 Abs 5 Satz 1 und 2: Ein Fehlbetrag (Überschuss) trifft (gehört) den, in dessen Nutzungszeitraum er angefallen
    ist; der erste Nutzungstag des neuen Abnehmers ist `wechselTag`.

    @key p23/abs5/satz1-2 -/
def zuordnung (angefallen wechselTag : Datum) : Partei := if Datum.lt angefallen wechselTag then .scheidend else .neu

/-- Am Tag vor dem Wechsel der scheidende, am Wechseltag der neue. -/
theorem schuldner_beispiele :
    zuordnung ⟨2025, 5, 31⟩ ⟨2025, 6, 1⟩ = .scheidend ∧ zuordnung ⟨2025, 6, 1⟩ ⟨2025, 6, 1⟩ = .neu ∧
    unabhaengigeTeile ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ 120000 5 12 = some (50000, 70000) ∧
    unabhaengigeTeile ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ 120000 5 12 = none := by decide

/-- § 23 Abs 5 Satz 3: Ohne Zwischenermittlung ist der Verbrauch nach gleich hohen monatlichen Anteilen zu
    berücksichtigen, und nur, soweit der Wechsel in der der Rechnungslegung unmittelbar vorangegangenen Periode lag.
    `none`: der Wechsel lag nicht darin. Die Vorfassung (`NOR12078895`, Abs 2) hat verglichen dieselbe Regel.

    @key p23/abs5/satz3 -/
def verbrauchOhneZwischenermittlung (betrag monateScheidend periodenMonate : Nat) (wechselInVorperiode : Bool) :
    Option (Nat × Nat) :=
  if wechselInVorperiode then some (monatsteile betrag monateScheidend periodenMonate) else none

/-- Wechsel in der Vorperiode: 5 und 7 Monate; sonst nichts. -/
theorem ohne_zwischenermittlung_beispiele :
    verbrauchOhneZwischenermittlung 120000 5 12 true = some (50000, 70000) ∧
    verbrauchOhneZwischenermittlung 120000 5 12 false = none := by decide

/-- § 23 Abs 6: Endet das Nutzungsverhältnis während der Periode, gibt der scheidende Abnehmer die neue Anschrift
    bekannt; die nächste Information geht dorthin, ohne Bekanntgabe genügt das Nutzungsobjekt. `none`: kein Ende
    während der Periode.

    @key p23/abs6/satz1-2 -/
def anschriftNachAuszug (endetWaehrendPeriode : Bool) (neueAnschrift : Option String) (nutzungsobjekt : String) :
    Option String :=
  if endetWaehrendPeriode then some (neueAnschrift.getD nutzungsobjekt) else none

/-- Mit, ohne Bekanntgabe und ohne Ende während der Periode. -/
theorem auszug_beispiele :
    anschriftNachAuszug true (some "Graz") "Tür 1" = some "Graz" ∧ anschriftNachAuszug true none "Tür 1" = some "Tür 1" ∧
    anschriftNachAuszug false (some "Graz") "Tür 1" = none := by decide

end AustrianLawLean.HeizKG.Ausgleich
