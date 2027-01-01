import AustrianLawLean.ASchG.Gefahrenermittlung
import AustrianLawLean.ASchG.MehrereArbeitgeber
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Arbeitgeberpflichten, Evaluierung, Einsatz, Koordination und Überlassung (§§ 185 bis 192 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 185 (`NOR40232804`), § 186 (`NOR40232805`), § 187 (`NOR40232806`), § 188 (`NOR40232807`), § 189 (`NOR40232808`), § 190 (`NOR40232809`), § 191 (`NOR40232810`), § 192 (`NOR40232811`).

Zeitliche Geltung: seit 1. Juli 2021 (§ 430 Abs 1); bis 31. März 2022 galten die Vorschriften als eingehalten, wenn das Verhalten dem alten Recht entsprochen hätte (§ 428 Abs 5). Das ist nicht gerechnet.
Der Arbeitsschutz gilt auch für familieneigene Arbeitskräfte (§ 2 Abs 4) und für Angestellte (§ 2 Abs 1 nimmt Abschnitt 20 nicht aus).

Zitate:
* **§ 187 Abs 3 Satz 1:** „… bei der Beschäftigung von Arbeitnehmerinnen für Arbeitsplätze, an denen Frauen beschäftigt werden, die Gefahren für die Sicherheit und Gesundheit von werdenden und stillenden Müttern … zu ermitteln und zu beurteilen.“
* **§ 192 Abs 4:** „Die Pflichten nach Abs. 1 bis 3 können entfallen, wenn es sich um die auch im Überlasserbetrieb ausgeübte Tätigkeit handelt, keine unterschiedlichen Gefahren zu erwarten sind und die Überlassung eine Woche nicht überschreitet.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. RIS (Justiz), Rechtssätze zu „LAG §N“ für §§ 185 bis 255, abgerufen am 2027-01-01: keine Treffer. VwGH, VfGH, „LArbO“-Normzitate und Materialien nicht durchgesehen.

## Spannungen

* **Art:** Wortlaut. **Wortlaut:** § 192 Abs 4 lässt „Die Pflichten nach Abs. 1 bis 3“ entfallen; Abs 3 Satz 1 ist ein Verbot („darf nur erfolgen, wenn“). **Modell:** Fehlt bei kurzer gleichartiger Überlassung die vorgeschriebene Untersuchung, offen; bei Nichteignung bleibt das Verbot.

## Vergleich mit anderen Gesetzen

§ 187 Abs 7 hat dieselben sieben Anlässe wie § 4 Abs 5 ASchG (`ASchG.Gefahrenermittlung.Anlass`). § 192 Abs 3 rechnet wie § 9 Abs 5 ASchG (`ASchG.MehrereArbeitgeber.ueberlassungErlaubt`). **Abweichend:** § 192 Abs 4 lässt die Pflichten nach Abs 1 bis 3 bei kurzer gleichartiger Überlassung entfallen; § 9 ASchG hat diesen Absatz nicht.

## Nicht modelliert

* `@nicht-modelliert 20011524/p186: Generalpflichten (Sorge, Kostentragung, Arbeitseinstellung bei Gefahr, Kennzeichnung) sind Organisationspflichten ohne rechenbare Bedingung; den Kündigungsschutz dazu rechnet `LAG.Schutz.geschuetzt114``
* `@nicht-modelliert 20011524/p187/abs1/satz2: Verweis auf die Grundsätze des § 190`
* `@nicht-modelliert 20011524/p187/abs1/satz3: Einleitung der Aufzählung`
* `@nicht-modelliert 20011524/p187/abs1/z1-7: Inhalte, die zu berücksichtigen sind`
* `@nicht-modelliert 20011524/p187/abs2: besondere Gruppen sind zu berücksichtigen, keine Rechtsfolge`
* `@nicht-modelliert 20011524/p187/abs3/satz2: Einleitung der Aufzählung`
* `@nicht-modelliert 20011524/p187/abs3/z1-8: Belastungsarten, die zu berücksichtigen sind, keine Schwellen`
* `@nicht-modelliert 20011524/p187/abs5: Maßnahmen festlegen, Gestaltungspflicht`
* `@nicht-modelliert 20011524/p187/abs8: Beiziehung von Fachleuten, „erforderlichenfalls“ und „können“`
* `@nicht-modelliert 20011524/p189/abs1: Eignung berücksichtigen, Abwägungspflicht`
* `@nicht-modelliert 20011524/p189/abs3/satz3: Rücksicht auf Behinderungen ohne Rechtsfolge`
* `@nicht-modelliert 20011524/p189/abs3/satz4: Bescheidbefugnis der Inspektion`
* `@nicht-modelliert 20011524/p190: Begriffe und allgemeine Grundsätze der Gefahrenverhütung ohne Rechtsfolge im Einzelfall`
* `@nicht-modelliert 20011524/p191/abs2: Pflichtenkatalog für Arbeitsstättenverantwortliche, nicht im Einzelnen verglichen`
* `@nicht-modelliert 20011524/p191/abs3: Verantwortlichkeit bleibt, keine Rechtsfolge`
* `@nicht-modelliert 20011524/p192/abs1: Informations- und Übermittlungspflichten des Beschäftigers`
* `@nicht-modelliert 20011524/p192/abs2: Informationspflicht der Überlasserin`
* `@nicht-modelliert 20011524/p192/abs3/satz2: Vergewisserungspflicht des Beschäftigers`
* `@nicht-modelliert 20011524/p192/abs3/satz3: Aufgabenverteilung zwischen Überlasser und Beschäftiger`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 185 bis 192 LAG (Arbeitgeberpflichten, Evaluierung, Einsatz, Koordination, Überlassung) | `lag_evaluierung_teile`, `lag_ueberlassung_eine_woche`

namespace AustrianLawLean.LAG.Gefahrenverhuetung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 185 Abs 1: Arbeitgeberin ist, wer als Vertragspartei des Beschäftigungs- oder Ausbildungsverhältnisses die Verantwortung für das Unternehmen trägt.
    @key 20011524/p185/abs1 -/
def arbeitgeberIm20 (vertragspartei : Bool) (verantwortungFuerBetrieb : Wertung) : Wertung := .und (.ofBool vertragspartei) verantwortungFuerBetrieb

/-- § 185 Abs 2: Arbeitnehmer sind alle, die in einem Beschäftigungs- oder Ausbildungsverhältnis tätig sind.
    @key 20011524/p185/abs2 -/
def arbeitnehmerIm20 (beschaeftigungsverhaeltnis ausbildungsverhaeltnis : Bool) : Bool := beschaeftigungsverhaeltnis || ausbildungsverhaeltnis

/-- Teile der Arbeitsplatzevaluierung, die ausdrücklich verlangt sind. -/
inductive Teil where
  /-- § 187 Abs 1 und 2. -/
  | allgemein
  /-- § 187 Abs 3: werdende und stillende Mütter, schon weil am Arbeitsplatz Frauen beschäftigt werden. -/
  | mutterschutz
  /-- § 187 Abs 4: Jugendliche. -/
  | jugendliche
  deriving DecidableEq, Repr

/-- § 187 Abs 1, 3 und 4: Welche Teile sind zu ermitteln? Der Mutterschutzteil hängt nicht an einer gemeldeten Schwangerschaft.
    @key 20011524/p187/abs1/satz1
    @key 20011524/p187/abs3/satz1
    @key 20011524/p187/abs4 -/
def teile (frauenAmArbeitsplatz jugendlicheBeschaeftigt : Bool) : List Teil :=
  [.allgemein] ++ (if frauenAmArbeitsplatz then [.mutterschutz] else []) ++ (if jugendlicheBeschaeftigt then [.jugendliche] else [])

/-- § 187 Abs 3 Z 9: Arbeiten in Druckluft: Überdruck von mehr als 0,1 bar (in Millibar).
    @key 20011524/p187/abs3/z9 -/
def druckluft (ueberdruckMillibar : Nat) : Bool := 100 < ueberdruckMillibar

/-- § 187 Abs 6 und 7: Ist zu überprüfen (und, wo nötig, anzupassen)? Bei jedem der sieben Anlässe (gleich wie § 4 Abs 5 ASchG) ja; ohne genannten Anlass nur „erforderlichenfalls“, also offen.
    @key 20011524/p187/abs6
    @key 20011524/p187/abs7 -/
def ueberpruefungNoetig (anlass : Option ASchG.Gefahrenermittlung.Anlass) : Wertung :=
  match anlass with
  | some _ => .ja
  | none => .offen

/-- § 188: Genügen die Dokumente? Schriftlich; arbeitsplatzbezogen, soweit dies aus Gründen der Gefahrenverhütung erforderlich ist.
    @key 20011524/p188/t1 -/
def dokumenteGenuegen (schriftlich arbeitsplatzbezogen : Bool) (bezugErforderlich : Wertung) : Wertung :=
  .und (.ofBool schriftlich) (.oder (.ofBool arbeitsplatzbezogen) (.nicht bezugErforderlich))

/-- § 189 Abs 2: Darf jemand in einen Bereich mit erheblichen oder spezifischen Gefahren? Ohne ausreichende Anweisungen nein; sonst steht Abs 2 nicht entgegen, erlaubt es aber auch nicht (offen).
    @key 20011524/p189/abs2 -/
def zugangZuGefahrenbereich (erheblicheGefahr vorherAusreichendAngewiesen : Bool) : Wertung :=
  if erheblicheGefahr && !vorherAusreichendAngewiesen then .nein else .offen

/-- § 189 Abs 3 Satz 1: Darf jemand mit einer Arbeit nicht beschäftigt werden, weil die gesundheitliche Verfassung sie besonders gefährlich macht? Nur wenn dem Betrieb die Verfassung bekannt ist; sonst sagt der Satz nichts.
    @key 20011524/p189/abs3/satz1
    @key 20011524/p189/abs3/satz2 -/
def beschaeftigungVerbotenWegenVerfassung (verfassungBekannt : Bool) (besondereGefahr : Wertung) : Wertung :=
  if verfassungBekannt then besondereGefahr else .offen

/-- § 191 Abs 1 und 4: Koordinationspflicht, wenn in einer Arbeitsstätte Beschäftigte mehrerer Arbeitgeber arbeiten, nicht bei Überlassung nach § 69.
    @key 20011524/p191/abs1
    @key 20011524/p191/abs4 -/
def koordinationsPflicht (beschaeftigteMehrererArbeitgeber ueberlassung : Bool) : Bool := beschaeftigteMehrererArbeitgeber && !ueberlassung

/-- § 192 Abs 3 und 4: Verbietet Abs 3 die Überlassung zu einer Tätigkeit mit vorgeschriebenen Untersuchungen? Ja ohne Untersuchung oder bei Nichteignung. `kurzeGleicheUeberlassung`: die Voraussetzungen des Abs 4 (`ueberlassungsPflichtenDuerfenEntfallen`); dann ist das Fehlen der Untersuchung offen, die Nichteignung nicht (§ 240 Abs 12). Grundrechnung wie § 9 Abs 5 ASchG, wo statt der Nichteignung eine Feststellung nach § 54 ASchG zählt.
    @key 20011524/p192/abs3/satz1 -/
def ueberlassungNachAbs3Verboten (untersuchungVorgeschrieben untersucht ungeeignet : Bool) (kurzeGleicheUeberlassung : Wertung) : Wertung :=
  if ASchG.MehrereArbeitgeber.ueberlassungErlaubt untersuchungVorgeschrieben untersucht ungeeignet then .nein
  else if ungeeignet || kurzeGleicheUeberlassung = .nein then .ja else .offen

/-- § 192 Abs 4: Dürfen die Pflichten nach Abs 1 bis 3 (Informationen, Unterlagen, Vergewisserung) entfallen? Gleiche Tätigkeit wie im Überlasserbetrieb, keine unterschiedlichen Gefahren, höchstens eine Woche (7 Tage). § 9 ASchG hat keine solche Ausnahme.
    @key 20011524/p192/abs4 -/
def ueberlassungsPflichtenDuerfenEntfallen (gleicheTaetigkeit : Bool) (unterschiedlicheGefahren : Wertung) (tage : Nat) : Wertung :=
  .und (.ofBool (gleicheTaetigkeit && tage ≤ 7)) (.nicht unterschiedlicheGefahren)

/-! ## Sätze -/

/-- Befund: Der Mutterschutzteil ist schon dann verlangt, wenn Frauen am Arbeitsplatz beschäftigt sind; Jugendliche bringen den vierten Teil. -/
theorem lag_evaluierung_teile :
    teile false false = [.allgemein] ∧ teile true false = [.allgemein, .mutterschutz] ∧
    teile false true = [.allgemein, .jugendliche] ∧ teile true true = [.allgemein, .mutterschutz, .jugendliche] := by decide

/-- Befund (§ 192 Abs 4): Eine Woche genügt, der achte Tag nicht; andere Gefahren schließen aus, unklare lassen es offen. -/
theorem lag_ueberlassung_eine_woche :
    ueberlassungsPflichtenDuerfenEntfallen true .nein 7 = .ja ∧ ueberlassungsPflichtenDuerfenEntfallen true .nein 8 = .nein ∧
    ueberlassungsPflichtenDuerfenEntfallen false .nein 1 = .nein ∧ ueberlassungsPflichtenDuerfenEntfallen true .ja 1 = .nein ∧
    ueberlassungsPflichtenDuerfenEntfallen true .offen 1 = .offen := by decide

/-- Befund: Weitere Ausgänge der §§ 185 bis 192. -/
theorem lag_gefahrenverhuetung_beispiele :
    arbeitgeberIm20 true .ja = .ja ∧ arbeitgeberIm20 false .ja = .nein ∧ arbeitgeberIm20 true .offen = .offen ∧
    arbeitnehmerIm20 false true = true ∧ arbeitnehmerIm20 true false = true ∧ arbeitnehmerIm20 false false = false ∧
    druckluft 100 = false ∧ druckluft 101 = true ∧
    ueberpruefungNoetig (some .unfall) = .ja ∧ ueberpruefungNoetig none = .offen ∧
    dokumenteGenuegen true false .nein = .ja ∧ dokumenteGenuegen true false .ja = .nein ∧ dokumenteGenuegen false true .nein = .nein ∧
    zugangZuGefahrenbereich true false = .nein ∧ zugangZuGefahrenbereich true true = .offen ∧ zugangZuGefahrenbereich false false = .offen ∧
    beschaeftigungVerbotenWegenVerfassung true .ja = .ja ∧ beschaeftigungVerbotenWegenVerfassung false .ja = .offen ∧
    koordinationsPflicht true false = true ∧ koordinationsPflicht true true = false ∧ koordinationsPflicht false false = false ∧
    ueberlassungNachAbs3Verboten true true false .nein = .nein ∧ ueberlassungNachAbs3Verboten true false false .nein = .ja ∧
    ueberlassungNachAbs3Verboten true false false .ja = .offen ∧ ueberlassungNachAbs3Verboten true false false .offen = .offen ∧
    ueberlassungNachAbs3Verboten true true true .ja = .ja ∧ ueberlassungNachAbs3Verboten false false false .nein = .nein := by decide

end AustrianLawLean.LAG.Gefahrenverhuetung
