import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Luftreinhalte- und Energietechnikgesetz 2002: sonstige Gasanlagen (§ 38)

§ 38 Abs 2, 2a und 3. Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000208): § 38 `LOO40026800`
(seit 1. Mai 2026), davor `LOO40019067` (1. September 2018 bis 30. April 2026).

Zitate (wörtlich, gekürzt mit […]):
* **§ 38 Abs 2** (`LOO40026800`): „zur Erzeugung von mehr als 2 Kubikmetern brennbarer Gase im Normzustand in der Stunde oder“, „mit einer Lager- oder Speicherkapazität oder einer bloßen Lagerung von mehr als“ 35 kg verflüssigter Gase, 150 Litern verdichteter Gase, 2 Kubikmetern Deponie- oder Biogase im Normzustand „oder“ 24 kg gelöster Gase „bedarf einer behördlichen Bewilligung.“
* **§ 38 Abs 2a** (`LOO40026800`): „von sonstigen Gasanlagen für gasförmige Brennstoffe mit einer Brennstoffwärmeleistung von mindestens 1 MW, sofern dafür nicht eine Bewilligung gemäß § 19 oder § 38 erforderlich ist und die nicht bereits gemäß § 21 anzuzeigen ist, ist der Behörde vor ihrer Ausführung anzuzeigen.“
* **§ 38 Abs 3** (`LOO40026800`): „Anlagen mit einer Brennstoffwärmeleistung von weniger als 1 MW sind alle sechs Jahre,“, „Anlagen mit einer Brennstoffwärmeleistung von mindestens 1 MW und höchstens 20 MW sind alle 3 Jahre,“, „Anlagen mit einer Brennstoffwärmeleistung von mehr als 20 MW sind jährlich“ … „auf die Einhaltung der Sicherheits- und Umweltschutzbestimmungen gemäß Abs. 1 iVm. § 18 überprüfen zu lassen, sofern im Bewilligungsbescheid oder einem Bescheid gemäß Abs. 2a iVm. § 21 Abs. 4 keine anderen Fristen festgelegt wurden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Die Schwellen und Überprüfungsabstände lauten in der Fassung `LOO40019067` (ab 1. September 2018) gleich; die
Novelle LGBl. Nr. 30/2026 (in Kraft 1. Mai 2026) hat die Meldung des Abnahmebefunds geändert. Die Funktionen rechnen ab
1. September 2018 und geben davor `none`. § 52 enthält Übergangsrecht für bestehende Anlagen ab 1 MW (Module
`Register`); für bestehende Bewilligungen nach dem früheren Gasgesetz gilt § 52 Abs 4.

## Rechtsprechung

Am 28. Dezember 2026 nach dem Titel des Gesetzes abgefragt (Verwaltungsgerichtshof, Verfassungsgerichtshof,
Landesverwaltungsgerichte): kein Rechtssatz unter diesem Gesetz. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* **Genau 1 MW und genau 20 MW gehören zur mittleren Stufe.** Unter 1 MW alle sechs Jahre, von 1 MW bis einschließlich
  20 MW alle drei Jahre, darüber jährlich (`gasanlage_abstand_grenzen`), solange der Bescheid nichts anderes festlegt.
* **Die Anzeige nach Abs 2a ist nur der Rest.** Sie entfällt, wenn schon eine Bewilligung nach § 19 oder § 38 nötig
  oder eine Anzeige nach § 21 fällig ist (`anzeige_nur_als_rest`).

## Nicht modelliert

* Vorausgesetzt ist, dass die Anlage nicht der Richtlinie 2010/75/EU über Industrieemissionen unterliegt; für solche
  Anlagen gilt das Landesgesetz nicht (§ 2 Abs 5). Feuerbestattungsanlagen sind vom Abschnitt IX und damit von § 38 ausgenommen (§ 2 Abs 2).
* § 38 Abs 1 (Grundsätze, Verordnung), die sinngemäße Geltung der §§ 18a bis 29 (Ausnahme: das Register in `Register`),
  Meldung und Übermittlung des Abnahmebefunds, Abs 4 (Gasgeräte).
* Ob eine Anlage „sonstige Gasanlage“ im Sinn des § 3 ist: Eingabe.
* Die Strafen (§ 47 Abs 2) außer den in `Register` gerechneten.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 38 Abs 2, 2a und 3 Oö. LuftEG 2002 (sonstige Gasanlagen: Bewilligung, Anzeige, Überprüfung) | `gasschwellen_grenzen`, `gasanlage_abstand_grenzen`, `anzeige_nur_als_rest`

namespace AustrianLawLean.OoeLuftEG.Gasanlagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Erster Tag der gerechneten Gestalt des § 38.
@nicht-modelliert 20000208/p38@LOO40026800/abs1: Allgemeine Sicherheits- und Umweltschutzanforderungen und Verordnungsermächtigung.
@nicht-modelliert 20000208/p38@LOO40026800/abs2a/satz2: Sinngemäße Verfahrensbestimmungen und Meldung des Abnahmebefunds durch die überprüfende Person; nicht Gegenstand.
@nicht-modelliert 20000208/p38@LOO40026800/abs2a/satz3: Sinngemäße Verfahrensbestimmungen und Meldung des Abnahmebefunds durch die überprüfende Person; nicht Gegenstand.
@nicht-modelliert 20000208/p38@LOO40026800/abs2a/satz4: Sinngemäße Verfahrensbestimmungen und Meldung des Abnahmebefunds durch die überprüfende Person; nicht Gegenstand.
@nicht-modelliert 20000208/p38@LOO40026800/abs2a/satz5: Sinngemäße Verfahrensbestimmungen und Meldung des Abnahmebefunds durch die überprüfende Person; nicht Gegenstand.
@nicht-modelliert 20000208/p38@LOO40026800/abs2a/satz6: Sinngemäße Verfahrensbestimmungen und Meldung des Abnahmebefunds durch die überprüfende Person; nicht Gegenstand. -/
def inkraft : Datum := ⟨2018, 9, 1⟩

/-- Die Mengen, an die § 38 Abs 2 anknüpft, je in der kleinsten Einheit, die das Gesetz unterscheidet: Erzeugung in Litern brennbarer Gase im Normzustand je Stunde, Lager- oder Speicherkapazität oder bloß gelagerte Menge (§ 38 Abs 2 Z 2, maßgeblich ist jede von beiden) in Gramm (verflüssigt, gelöst) bzw. Litern (verdichtet, Deponie- und Biogas). -/
structure Mengen where
  erzeugungLiterJeStunde : Nat
  verfluessigtGramm : Nat
  verdichtetLiter : Nat
  biogasLiter : Nat
  geloestGramm : Nat
  deriving DecidableEq, Repr

/-- § 38 Abs 2 Z 1 und 2: Eine dieser Schwellen ist überschritten („mehr als“).
@key 20000208/p38@LOO40026800/abs2 -/
def ueberSchwelle (m : Mengen) : Bool :=
  decide (2000 < m.erzeugungLiterJeStunde) || decide (35000 < m.verfluessigtGramm) ||
  decide (150 < m.verdichtetLiter) || decide (2000 < m.biogasLiter) || decide (24000 < m.geloestGramm)

/-- § 38 Abs 2 Schlussteil: Bewilligung für Errichtung, Betrieb und wesentliche Änderung. `none` vor dem 1. September 2018. -/
def bewilligungspflichtig (tag : Datum) (m : Mengen) : Option Bool :=
  if Datum.lt tag inkraft then none else some (ueberSchwelle m)

/-- § 38 Abs 2a: Anzeige vor der Ausführung: gasförmiger Brennstoff, Brennstoffwärmeleistung mindestens 1 MW (in kW), keine Bewilligung nach § 19 oder § 38 nötig, nicht schon nach § 21 anzuzeigen. `none` vor dem 1. September 2018.
@key 20000208/p38@LOO40026800/abs2a/satz1 -/
def anzeigepflichtig (tag : Datum) (gasfoermig : Bool) (leistungKW : Nat) (bewilligung19oder38 anzeigeNach21 : Bool) :
    Option Bool :=
  if Datum.lt tag inkraft then none
  else some (gasfoermig && decide (1000 ≤ leistungKW) && !bewilligung19oder38 && !anzeigeNach21)

/-- § 38 Abs 3 Z 1 bis 3: der Abstand der wiederkehrenden Überprüfung in Jahren nach der Brennstoffwärmeleistung in kW. -/
def abstandNachLeistung (leistungKW : Nat) : Nat :=
  if leistungKW < 1000 then 6 else if leistungKW ≤ 20000 then 3 else 1

/-- § 38 Abs 3: Die Überprüfungspflicht trifft nur die nach Abs 2 bewilligungspflichtige oder nach Abs 2a anzeigepflichtige Gasanlage. Legt der Bescheid andere Fristen fest, gelten diese (`fristImBescheidJahre`); sonst die nach der Leistung. `none`: keine Pflicht nach Abs 3 oder Tag vor dem 1. September 2018.
@key 20000208/p38@LOO40026800/abs3 -/
def ueberpruefungsAbstand (tag : Datum) (pflichtigeAnlage : Bool) (leistungKW : Nat)
    (fristImBescheidJahre : Option Nat) : Option Nat :=
  if Datum.lt tag inkraft || !pflichtigeAnlage then none
  else some (fristImBescheidJahre.getD (abstandNachLeistung leistungKW))

/-- § 38 Abs 2: Jede Schwelle ist „mehr als“: genau 2 m³ je Stunde, 35 kg, 150 l, 2 m³ Biogas und 24 kg brauchen keine Bewilligung, je eine Einheit mehr schon. -/
theorem gasschwellen_grenzen :
    ueberSchwelle ⟨2000, 35000, 150, 2000, 24000⟩ = false ∧
    ueberSchwelle ⟨2001, 0, 0, 0, 0⟩ = true ∧ ueberSchwelle ⟨0, 35001, 0, 0, 0⟩ = true ∧
    ueberSchwelle ⟨0, 0, 151, 0, 0⟩ = true ∧ ueberSchwelle ⟨0, 0, 0, 2001, 0⟩ = true ∧
    ueberSchwelle ⟨0, 0, 0, 0, 24001⟩ = true := by
  decide

/-- § 38 Abs 3: 999 kW alle sechs Jahre, 1 MW und 20 MW alle drei Jahre, 20,001 MW jährlich. -/
theorem gasanlage_abstand_grenzen :
    abstandNachLeistung 999 = 6 ∧ abstandNachLeistung 1000 = 3 ∧ abstandNachLeistung 20000 = 3 ∧
    abstandNachLeistung 20001 = 1 := by
  decide

/-- Der Abstand nach der Leistung ist nie größer für eine stärkere Anlage. -/
theorem abstand_antiton (a b : Nat) (h : a ≤ b) : abstandNachLeistung b ≤ abstandNachLeistung a := by
  unfold abstandNachLeistung
  by_cases h1 : b < 1000
  · have h2 : a < 1000 := by omega
    simp [h1, h2]
  · by_cases h3 : b ≤ 20000
    · simp [h1, h3]
      split
      · omega
      · split <;> omega
    · simp [h1, h3]
      split
      · omega
      · split <;> omega

/-- § 38 Abs 2a: Ist eine Bewilligung nach § 19 oder § 38 nötig oder eine Anzeige nach § 21 fällig, gibt es die Anzeige nach Abs 2a nicht, wie groß die Anlage auch ist. -/
theorem anzeige_nur_als_rest (tag : Datum) (g : Bool) (kW : Nat) (b a : Bool) (ht : Datum.lt tag inkraft = false)
    (h : b = true ∨ a = true) : anzeigepflichtig tag g kW b a = some false := by
  cases h with
  | inl h => simp [anzeigepflichtig, ht, h]
  | inr h => simp [anzeigepflichtig, ht, h]

example : abstandNachLeistung 25000 ≤ abstandNachLeistung 500 := abstand_antiton 500 25000 (by omega)
example : bewilligungspflichtig ⟨2027, 1, 4⟩ ⟨0, 40000, 0, 0, 0⟩ = some true := by decide
example : bewilligungspflichtig ⟨2018, 8, 31⟩ ⟨0, 40000, 0, 0, 0⟩ = none := by decide
example : anzeigepflichtig ⟨2027, 1, 4⟩ true 1000 false false = some true := by decide
example : anzeigepflichtig ⟨2027, 1, 4⟩ true 999 false false = some false := by decide
example : anzeigepflichtig ⟨2027, 1, 4⟩ true 5000 true false = some false :=
  anzeige_nur_als_rest _ _ _ _ _ (by decide) (Or.inl rfl)
example : ueberpruefungsAbstand ⟨2027, 1, 4⟩ true 500 none = some 6 := by decide
example : ueberpruefungsAbstand ⟨2027, 1, 4⟩ true 500 (some 2) = some 2 := by decide
example : ueberpruefungsAbstand ⟨2027, 1, 4⟩ false 500 none = none := by decide

end AustrianLawLean.OoeLuftEG.Gasanlagen
