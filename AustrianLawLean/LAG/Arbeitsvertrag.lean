import AustrianLawLean.AVRAG.Dienstzettel
import AustrianLawLean.AngG.Aufloesung19
import AustrianLawLean.LAG.Kuendigung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Landarbeitsgesetz 2021: Arbeitsvertrag, Dienstschein, Probezeit, Telearbeit (§§ 5 bis 13 LAG)

Fassung: RIS, geltende Fassung am 1. Jänner 2027, Landarbeitsgesetz 2021 (LAG, Gesetzesnummer `20011524`), CC BY 4.0. § 5 (`NOR40260842`), § 6 (`NOR40260843`),
§ 6a (`NOR40264616`), § 7 (`NOR40232626`), § 8 (`NOR40232627`), § 9 (`NOR40232628`), § 10 (`NOR40232629`), § 11 (`NOR40232630`), § 12 (`NOR40260844`), § 13 (`NOR40264617`).
Zeitliche Geltung: §§ 5, 6, 6a, 12 Abs 3 und 4 in der Fassung BGBl. I Nr. 11/2024 seit 28. März 2024; § 6 Abs 1 bis 6 nur für ab diesem Tag geschlossene Verträge
(§ 430 Abs 11). § 6a in der heutigen Fassung seit 20. Juli 2024 (§ 430 Abs 14 letzter Satz). § 13 seit 1. Jänner 2025, auch für frühere Telearbeitsvereinbarungen (§ 430 Abs 14).

Zitate:
* **§ 6 Abs 4:** „Keine Verpflichtung zur Aushändigung eines Dienstscheines besteht, wenn 1. ein schriftlicher Arbeitsvertrag ausgehändigt wurde, der alle in Abs. 2 und 3 genannten Angaben enthält, oder 2. ein Arbeitsverhältnis über Gelegenheitsarbeit in der Dauer von höchstens zwei Monaten vorliegt, oder 3. bei Auslandstätigkeit die im Abs. 3 genannten Angaben in anderen schriftlichen Unterlagen enthalten sind.“
* **§ 6a Satz 2:** „Sind mehr als fünf Arbeitnehmerinnen oder Arbeitnehmer betroffen oder wurde die Arbeitgeberin oder der Arbeitgeber innerhalb der letzten drei Jahre vor der neuerlichen Übertretung nach dieser Bestimmung rechtskräftig bestraft, beträgt die Geldstrafe 500 Euro bis 2000 Euro.“
* **§ 10 Abs 1:** „Ein Probearbeitsverhältnis darf längstens auf die Dauer eines Monates eingegangen werden; es kann innerhalb dieser Zeit von beiden Teilen jederzeit gelöst werden.“

## Rechtsprechung

Nicht tragend: Das Modell rechnet nur den Wortlaut. OGH-Rechtssätze im RIS (Justiz) je Paragraph unter „LAG §…“ am 2027-01-01 abgefragt, VwGH und VfGH nicht. Für §§ 5 bis 13 nur RS0066108 (1981) zum Betriebsbegriff, noch zur Zählung des Landarbeitsgesetzes 1984 oder davor; nicht verwendet.

## Spannungen

* **Art:** Ergänzung. **Wortlaut:** § 6 Abs 4 Z 3 befreit bei Auslandstätigkeit vom Dienstschein, wenn die Angaben „im Abs. 3“ in anderen Unterlagen stehen; die Angaben des Abs 2 nennt er nicht. **Modell:** `offen`
  (ob die Pflicht dann ganz entfällt oder nur für die Auslandsangaben).
* **Art:** Ergänzung. **Wortlaut:** § 13 Abs 2 verlangt die Schriftform „aus Beweisgründen“ und nennt keine Folge des Formmangels. **Modell:** keine Rechtsfolge daraus.

## Vergleich mit anderen Gesetzen

§ 5 Abs 2 und 3 gleicht § 2i AVRAG, § 6a gleicht § 7a AVRAG, § 9 gleicht § 2b AVRAG, § 12 Abs 3 und 4 gleicht § 11b AVRAG, § 13 gleicht § 2h AVRAG (hier zusätzlich der Verweis auf § 282 Abs 6).
§ 6 weicht von § 2 AVRAG ab: Vordienstzeiten als Angabe, Gelegenheitsarbeit bis zwei Monate als Ausnahme, keine Ausnahme für Grundlohn oder Vorrückung bei der Änderungsmitteilung. § 6 Abs 1 (Form) wird aus
`AVRAG.Dienstzettel.formErfuellt` übernommen.

## Nicht modelliert

* `@nicht-modelliert 20011524/p5/abs1: Formfreiheit; ohne Eingabe, für jeden Vertrag dasselbe`
* `@nicht-modelliert 20011524/p7: Art und Ausmaß der Dienstleistung nach Vereinbarung, sonst angemessen nach Ortsgebrauch; Wertung ohne Rechengröße`
* `@nicht-modelliert 20011524/p8/abs1: Aufzählung der Vertragsarten (bestimmte oder unbestimmte Zeit), Folgen in Abs 2 und 3`
* `@nicht-modelliert 20011524/p8/abs3/satz2: Fortgelten der bisherigen Bedingungen bis zum neuen Vertrag, ohne Rechengröße`
* `@nicht-modelliert 20011524/p11/abs1: Pflicht zum Antritt und zur Aufnahme zur vereinbarten Zeit, ohne Rechtsfolge in diesem Absatz`
* `@nicht-modelliert 20011524/p11/abs2: Leistungsverweigerung bei Gründen zur vorzeitigen Lösung; das Ergebnis ist die Eingabe selbst (Gründe: § 109)`
* `@nicht-modelliert 20011524/p11/abs4: Aushändigung der Kopie der Anmeldung zur Sozialversicherung, ohne Rechtsfolge`
* `@nicht-modelliert 20011524/p12/abs1: allgemeine Verhaltenspflichten`
* `@nicht-modelliert 20011524/p12/abs2: allgemeine Fürsorgepflicht`
* `@nicht-modelliert 20011524/p12/abs4: günstigere Vereinbarungen bleiben, ohne Rechengröße`
* `@nicht-modelliert 20011524/p13/abs2: Schriftform nur aus Beweisgründen, ohne Rechtsfolge des Mangels`

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5 bis 13 LAG (Dienstschein, Strafe, Befristung, Probemonat, Antritt, Ausbildung, Telearbeit) | `lag_dienstschein_ausnahmen`, `lag_strafrahmen_grenzen`, `lag_probemonat_grenzen`, `lag_telearbeit_kuendigung`

namespace AustrianLawLean.LAG.Arbeitsvertrag

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 5 Abs 2 und 3: Kann die Arbeitgeberin bzw. der Arbeitgeber im Einzelfall verlangen, ein weiteres Arbeitsverhältnis zu unterlassen? Nur bei Unvereinbarkeit mit dem Arbeitszeitrecht oder Abträglichkeit; sonst darf man (Abs 2) und ohne Benachteiligung.
    @key 20011524/p5/abs2
    @key 20011524/p5/abs3 -/
def unterlassungVerlangbar (imEinzelfall unvereinbarMitArbeitszeitrecht abtraeglich : Wertung) : Wertung :=
  .und imEinzelfall (.oder unvereinbarMitArbeitszeitrecht abtraeglich)

/-- § 6 Abs 1: Aushändigen oder nach Wahl der Arbeitnehmerin bzw. des Arbeitnehmers elektronisch übermitteln (wie § 2 Abs 1 AVRAG).
    @key 20011524/p6/abs1 -/
def dienstscheinForm (u : AVRAG.Dienstzettel.Uebergabe) (waehltElektronisch : Bool) : Bool := AVRAG.Dienstzettel.formErfuellt u waehltElektronisch

/-- Ergebnis zur Dienstschein-Pflicht. -/
inductive Pflicht where
  | besteht
  /-- Nach § 6 Abs 4 Z 1 oder 2 keine Pflicht. -/
  | entfaellt
  /-- Vor dem 28. März 2024 geschlossener Vertrag (§ 430 Abs 11) oder der Fall des Abs 4 Z 3. -/
  | offen
  deriving DecidableEq, Repr

/-- § 6 Abs 1 und 4: Muss ein Dienstschein ausgehändigt werden? `vertragsschluss` entscheidet, ob die Fassung 2024 gilt. Entfällt bei schriftlichem Vertrag mit allen Angaben, oder bei Gelegenheitsarbeit höchstens zwei Monate
    (`dauerMonate`, angefangene Monate zählen voll). Auslandsangaben in anderen Unterlagen: `offen` (Spannungen).
    @key 20011524/p6/abs4 -/
def dienstscheinPflicht (vertragsschluss : Datum) (vertragMitAllenAngaben : Bool) (gelegenheitsarbeit : Bool) (dauerMonate : Nat)
    (auslandsangabenInAnderenUnterlagen : Bool) : Pflicht :=
  if Datum.lt vertragsschluss ⟨2024, 3, 28⟩ then .offen
  else if vertragMitAllenAngaben || (gelegenheitsarbeit && decide (dauerMonate ≤ 2)) then .entfaellt
  else if auslandsangabenInAnderenUnterlagen then .offen
  else .besteht

/-- Angaben des Dienstscheins: die Ziffern 1 bis 15 des Abs 2 und 1 bis 6 des Abs 3. -/
inductive Angabe where
  | abs2 (z : Nat)
  | abs3 (z : Nat)
  deriving DecidableEq, Repr

/-- § 6 Abs 2 und 3: Gehört die Angabe in den Dienstschein? `befristet` für Z 4 (Ende), `probezeit` für Z 14, `auslandUeberEinenMonat` für die Angaben des Abs 3. Z 15 ist „gegebenenfalls“. Nummern außerhalb der Ziffern: nein.
    @key 20011524/p6/abs2
    @key 20011524/p6/abs3 -/
def angabeGefordert (befristet probezeit fortbildung auslandUeberEinenMonat : Bool) : Angabe → Bool
  | .abs2 4 => befristet
  | .abs2 14 => probezeit
  | .abs2 15 => fortbildung
  | .abs2 z => decide (1 ≤ z ∧ z ≤ 13)
  | .abs3 z => auslandUeberEinenMonat && decide (1 ≤ z ∧ z ≤ 6)

/-- § 6 Abs 5: Darf die Angabe durch Verweisung auf Gesetz, kollektive Norm oder betriebsübliche Reiserichtlinie erfolgen? Z 5, 6, 9 (nicht der Grundlohn), 10, 11, 14, 15 und Abs 3 Z 2 und 4.
    @key 20011524/p6/abs5 -/
def verweisungZulaessig (a : Angabe) (istGrundlohnAngabe : Bool) : Bool :=
  match a with
  | .abs2 9 => !istGrundlohnAngabe
  | .abs2 z => z == 5 || z == 6 || z == 10 || z == 11 || z == 14 || z == 15
  | .abs3 z => z == 2 || z == 4

/-- § 6 Abs 6: Muss eine Änderung mitgeteilt werden und wurde sie rechtzeitig mitgeteilt? Keine Mitteilung, wenn die Änderung aus einer Änderung gesetzlicher Bestimmungen oder kollektiver Normen folgt, **auf die nach Abs 5 verwiesen wurde**.
    Sonst unverzüglich, spätestens am Tag des Wirksamwerdens, schriftlich; anders als § 2 Abs 6 AVRAG gibt es keine Ausnahme für den Grundlohn oder die Vorrückung.
    Für vor dem 28. März 2024 geschlossene Verträge `offen` (§ 430 Abs 11).
    @key 20011524/p6/abs6 -/
def aenderungOrdnungsgemaess (vertragsschluss : Datum) (ausGesetzOderNorm daraufVerwiesen : Bool) (schriftlich : Bool) (unverzueglich : Wertung) (mitgeteilt wirksam : Datum) : Wertung :=
  if Datum.lt vertragsschluss ⟨2024, 3, 28⟩ then .offen
  else if ausGesetzOderNorm && daraufVerwiesen then .ja
  else .und (.ofBool (schriftlich && Datum.le mitgeteilt wirksam)) unverzueglich

/-- § 6a Satz 1 bis 3: Strafrahmen in Cent: 100 bis 436 Euro; bei mehr als fünf Betroffenen oder einschlägiger rechtskräftiger Bestrafung innerhalb der letzten drei Jahre 500 bis 2 000 Euro. Es bleibt eine Übertretung, wie viele auch betroffen sind.
    Wortgleich mit § 7a AVRAG. Nur für Übertretungen ab dem 20. Juli 2024 (sonst `none`).
    @key 20011524/p6a/t1/satz1
    @key 20011524/p6a/t1/satz2
    @key 20011524/p6a/t1/satz3 -/
def strafrahmenCent (tag : Datum) (betroffene : Nat) (bestraftInDreiJahren : Bool) : Option (Nat × Nat) :=
  if Datum.lt tag ⟨2024, 7, 20⟩ then none
  else if decide (5 < betroffene) || bestraftInDreiJahren then some (50000, 200000)
  else some (10000, 43600)

/-- § 6a Satz 4: Die Behörde hat von der Geldstrafe abzusehen, wenn sie im eingeleiteten Verfahren feststellt, dass der Dienstschein inzwischen nachweislich ausgehändigt ist (auch wenn das schon vor der Einleitung war) **und** das Verschulden gering ist.
    @key 20011524/p6a/t1/satz4 -/
def strafeEntfaellt (tag : Datum) (inzwischenNachweislichAusgehaendigt : Bool) (verschuldenGering : Wertung) : Wertung :=
  if Datum.lt tag ⟨2024, 7, 20⟩ then .offen
  else .und (.ofBool inzwischenNachweislichAusgehaendigt) verschuldenGering

/-- Stand eines Arbeitsverhältnisses nach Ablauf einer Befristung. -/
inductive NachAblauf where
  | beendet
  | unbefristet
  deriving DecidableEq, Repr

/-- § 8 Abs 2 und 3 Satz 1: Ein befristeter Vertrag endet mit Ablauf; wird weiterbeschäftigt, entsteht ein unbefristetes Verhältnis.
    @key 20011524/p8/abs2
    @key 20011524/p8/abs3/satz1 -/
def nachBefristung (weiterbeschaeftigt : Bool) : NachAblauf := if weiterbeschaeftigt then .unbefristet else .beendet

/-- § 9 Abs 1: Benachteiligung befristet Beschäftigter ist unzulässig, außer sachliche Gründe rechtfertigen sie (wortgleich mit § 2b Abs 1 AVRAG). Gleiche Struktur hat § 30 Abs 12 für Teilzeit.
    @key 20011524/p9/abs1 -/
def benachteiligungUnzulaessig (schlechterBehandelt sachlicherGrund : Wertung) : Wertung := .und schlechterBehandelt (.nicht sachlicherGrund)

/-- § 9 Abs 2: Über frei werdende unbefristete Stellen ist zu informieren; eine allgemeine Bekanntgabe an geeigneter, leicht zugänglicher Stelle genügt.
    @key 20011524/p9/abs2 -/
def informationGenuegt (einzeln allgemeineBekanntgabe geeigneteStelle leichtZugaenglich : Bool) : Bool :=
  einzeln || (allgemeineBekanntgabe && geeigneteStelle && leichtZugaenglich)

/-- § 10 Abs 1: Ist die vereinbarte Dauer der Probezeit (ab `beginn`, letzter Tag `ende`) zulässig? Bis zum Vortag des gleichnamigen Tages im Folgemonat ja (`AngG.Aufloesung19.monateLetzterTag`; fehlt dieser Tag, bis zum Monatsletzten); der gleichnamige Tag ist `offen` (Lesart; das Modell zu § 19 Abs 2 AngG sagt dort nein); später nein.
    @key 20011524/p10/abs1 -/
def probezeitZulaessig (beginn ende : Datum) : Wertung :=
  if Datum.le ende (AngG.Aufloesung19.monateLetzterTag beginn 1) then .ja else if ende == beginn.plusMonate 1 then .offen else .nein

/-- § 10 Abs 1: Kann das Probearbeitsverhältnis am `tag` jederzeit gelöst werden (beide Teile)? Nur innerhalb der Probezeit und des ersten Monats; Tage vor `beginn` ergeben `offen`.
    @key 20011524/p10/abs1 -/
def probeLoesbar (beginn ende tag : Datum) : Wertung :=
  if Datum.lt tag beginn then .offen else .und (.ofBool (Datum.le tag ende)) (probezeitZulaessig beginn tag)

/-- § 10 Abs 2: Läuft die Probezeit ohne Lösung ab, wird das Verhältnis unbefristet, außer es wurde etwas anderes vereinbart.
    @key 20011524/p10/abs2 -/
def nachProbezeit (andereVereinbarung : Bool) : Wertung := if andereVereinbarung then .offen else .ja

/-- § 11 Abs 3: Tritt die Arbeit ohne wichtigen Grund nicht an, wer dazu verpflichtet ist, oder lässt die Arbeitgeberseite ohne wichtigen Grund nicht zu, sind die Vorschriften über die ungerechtfertigte vorzeitige Beendigung anzuwenden (§ 110).
    @key 20011524/p11/abs3 -/
def nichtantrittOhneGrund (nichtAngetretenOderNichtZugelassen : Bool) (wichtigerGrund : Wertung) : Wertung :=
  .und (.ofBool nichtAngetretenOderNichtZugelassen) (.nicht wichtigerGrund)

/-- Wer die Kosten einer verpflichtenden Aus- oder Weiterbildung trägt. -/
inductive Ausbildung where
  /-- § 12 Abs 3 greift nicht (die Bildung ist nicht Voraussetzung der Tätigkeit). -/
  | nichtNachAbs3
  /-- Teilnahme ist Arbeitszeit; Kosten beim Betrieb. -/
  | arbeitszeitKostenBetrieb
  /-- Teilnahme ist Arbeitszeit; die Kosten trägt ein Dritter. -/
  | arbeitszeitKostenDritte
  /-- Vor dem 28. März 2024. -/
  | offen
  deriving DecidableEq, Repr

/-- § 12 Abs 3: Ist eine Aus-, Fort- oder Weiterbildung Voraussetzung der vereinbarten Tätigkeit, ist die Teilnahme Arbeitszeit, und die Kosten trägt der Betrieb, außer ein Dritter trägt sie (wortgleich mit § 11b AVRAG).
    @key 20011524/p12/abs3 -/
def verpflichtendeBildung (tag : Datum) (voraussetzungDerTaetigkeit dritterTraegt : Bool) : Ausbildung :=
  if Datum.lt tag ⟨2024, 3, 28⟩ then .offen
  else if !voraussetzungDerTaetigkeit then .nichtNachAbs3
  else if dritterTraegt then .arbeitszeitKostenDritte else .arbeitszeitKostenBetrieb

/-- § 13 Abs 1: Telearbeit: regelmäßige Arbeit in der eigenen Wohnung oder an einem sonstigen Ort, der nicht zum Unternehmen (§ 282 Abs 6) gehört; der Einsatz der IKT ist nur ein Beispiel („insbesondere“). Sonst gleich § 2h Abs 1 AVRAG.
    @key 20011524/p13/abs1 -/
def istTelearbeit (regelmaessig eigeneWohnung ortNichtZumUnternehmen : Bool) : Bool := regelmaessig && (eigeneWohnung || ortNichtZumUnternehmen)

/-- § 13 Abs 3: Digitale Arbeitsmittel: Der Betrieb stellt sie bereit; durch Vereinbarung kann er stattdessen die angemessenen und erforderlichen Kosten tragen (auch pauschal). Ergebnis: Ist die Pflicht erfüllt?
    @key 20011524/p13/abs3 -/
def arbeitsmittelErfuellt (bereitgestellt abweichungVereinbart angemesseneKostenGetragen : Bool) : Bool :=
  bereitgestellt || (abweichungVereinbart && angemesseneKostenGetragen)

/-- § 13 Abs 4 Satz 1: Frühester Endtermin, zu dem eine Telearbeitsvereinbarung bei wichtigem Grund (`wichtig`) gekündigt werden kann: ein Monat Frist zum Monatsletzten (Bausteine der Kündigung). `none`: kein wichtiger Grund oder Kündigung vor dem 1. Jänner 2025.
    @key 20011524/p13/abs4/satz1 -/
def telearbeitTermin (zugang : Datum) (wichtig : Bool) : Option Datum :=
  if !wichtig || Datum.lt zugang ⟨2025, 1, 1⟩ then none
  else some (LAG.Kuendigung.fruehesterTermin zugang (.monate 1) .monatsletzter)

/-- § 13 Abs 4 Satz 2: Die Vereinbarung kann befristet werden und eigene Kündigungsregeln enthalten; dann entscheidet auch ohne wichtigen Grund die Vereinbarung.
    @key 20011524/p13/abs4/satz2 -/
def vereinbarungRegeltKuendigung (befristungOderKlausel : Bool) : Wertung := if befristungOderKlausel then .offen else .nein

/-! ## Sätze -/

/-- Befund (§ 6 Abs 4, § 430 Abs 11): Gelegenheitsarbeit von zwei Monaten braucht keinen Dienstschein, von drei schon; Verträge vor dem 28. März 2024 sind offen. -/
theorem lag_dienstschein_ausnahmen :
    dienstscheinPflicht ⟨2027, 1, 1⟩ false true 2 false = .entfaellt ∧ dienstscheinPflicht ⟨2027, 1, 1⟩ false true 3 false = .besteht ∧
    dienstscheinPflicht ⟨2027, 1, 1⟩ false false 1 false = .besteht ∧ dienstscheinPflicht ⟨2027, 1, 1⟩ true false 12 false = .entfaellt ∧
    dienstscheinPflicht ⟨2027, 1, 1⟩ false false 12 true = .offen ∧ dienstscheinPflicht ⟨2024, 3, 27⟩ false false 12 false = .offen ∧
    dienstscheinPflicht ⟨2024, 3, 28⟩ false false 12 false = .besteht := by decide

/-- Befund (§ 6a): Fünf Betroffene im unteren, sechs im oberen Rahmen; die frühere Bestrafung hebt ebenso an. -/
theorem lag_strafrahmen_grenzen :
    strafrahmenCent ⟨2027, 1, 1⟩ 5 false = some (10000, 43600) ∧ strafrahmenCent ⟨2027, 1, 1⟩ 6 false = some (50000, 200000) ∧
    strafrahmenCent ⟨2027, 1, 1⟩ 1 true = some (50000, 200000) ∧ strafrahmenCent ⟨2024, 7, 19⟩ 1 false = none ∧
    strafrahmenCent ⟨2024, 7, 20⟩ 1 false = some (10000, 43600) ∧
    strafeEntfaellt ⟨2027, 1, 1⟩ true .ja = .ja ∧ strafeEntfaellt ⟨2027, 1, 1⟩ true .nein = .nein ∧ strafeEntfaellt ⟨2027, 1, 1⟩ false .ja = .nein ∧
    strafeEntfaellt ⟨2027, 1, 1⟩ true .offen = .offen ∧
    strafeEntfaellt ⟨2024, 7, 19⟩ true .ja = .offen ∧ strafeEntfaellt ⟨2024, 7, 20⟩ true .ja = .ja := by decide

/-- Befund (§ 10): Beginn 1. März 2027: Probe bis 31. März zulässig, bis 1. April offen, bis 2. April unzulässig; jederzeit lösbar bis zum letzten Tag. -/
theorem lag_probemonat_grenzen :
    probezeitZulaessig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .ja ∧ probezeitZulaessig ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = .offen ∧
    probezeitZulaessig ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧ probezeitZulaessig ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = .ja ∧ probezeitZulaessig ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ = .nein ∧
    probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 31⟩ = .ja ∧ probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 4, 1⟩ = .nein ∧
    probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 2, 28⟩ = .offen ∧ probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    probeLoesbar ⟨2027, 3, 1⟩ ⟨2027, 5, 1⟩ ⟨2027, 4, 2⟩ = .nein ∧
    nachProbezeit false = .ja ∧ nachProbezeit true = .offen := by decide +kernel

/-- Befund (§ 13 Abs 4): Kündigung am 30. November 2026 wirkt zum 31. Dezember 2026, am 1. Dezember erst zum 31. Jänner 2027; ohne wichtigen Grund oder vor 2025 gibt es keinen Termin. -/
theorem lag_telearbeit_kuendigung :
    telearbeitTermin ⟨2026, 11, 30⟩ true = some ⟨2026, 12, 31⟩ ∧ telearbeitTermin ⟨2026, 12, 1⟩ true = some ⟨2027, 1, 31⟩ ∧
    telearbeitTermin ⟨2026, 12, 1⟩ false = none ∧ telearbeitTermin ⟨2024, 12, 31⟩ true = none ∧
    telearbeitTermin ⟨2025, 1, 1⟩ true = some ⟨2025, 2, 28⟩ := by decide +kernel

/-- Befund: Weitere Ausgänge der §§ 5, 6, 8, 9, 11, 12 und 13. -/
theorem lag_vertrag_beispiele :
    unterlassungVerlangbar .ja .ja .nein = .ja ∧ unterlassungVerlangbar .ja .nein .nein = .nein ∧ unterlassungVerlangbar .nein .ja .ja = .nein ∧
    unterlassungVerlangbar .ja .nein .ja = .ja ∧ dienstscheinForm .elektronisch false = false ∧ dienstscheinForm .elektronisch true = true ∧
    angabeGefordert false false false false (.abs2 4) = false ∧ angabeGefordert true false false false (.abs2 4) = true ∧
    angabeGefordert false true false false (.abs2 14) = true ∧ angabeGefordert false false true false (.abs2 15) = true ∧
    angabeGefordert false false false false (.abs2 14) = false ∧ angabeGefordert false false false false (.abs2 15) = false ∧
    angabeGefordert false false false false (.abs2 13) = true ∧ angabeGefordert false false false false (.abs2 16) = false ∧
    angabeGefordert false false false false (.abs2 0) = false ∧ angabeGefordert false false false false (.abs3 1) = false ∧
    angabeGefordert false false false true (.abs3 6) = true ∧ angabeGefordert false false false true (.abs3 7) = false ∧
    verweisungZulaessig (.abs2 9) true = false ∧ verweisungZulaessig (.abs2 9) false = true ∧ verweisungZulaessig (.abs2 5) false = true ∧
    verweisungZulaessig (.abs2 7) false = false ∧ verweisungZulaessig (.abs3 2) false = true ∧ verweisungZulaessig (.abs3 3) false = false ∧
    verweisungZulaessig (.abs2 6) false = true ∧ verweisungZulaessig (.abs2 10) false = true ∧ verweisungZulaessig (.abs2 11) false = true ∧
    verweisungZulaessig (.abs2 14) false = true ∧ verweisungZulaessig (.abs2 15) false = true ∧ verweisungZulaessig (.abs3 4) false = true ∧
    aenderungOrdnungsgemaess ⟨2024, 3, 27⟩ true true false .nein ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = .offen ∧
    aenderungOrdnungsgemaess ⟨2024, 3, 28⟩ true true false .nein ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = .ja ∧
    aenderungOrdnungsgemaess ⟨2027, 1, 1⟩ true true false .nein ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = .ja ∧
    aenderungOrdnungsgemaess ⟨2027, 1, 1⟩ true false true .ja ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
    aenderungOrdnungsgemaess ⟨2027, 1, 1⟩ true false false .ja ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = .nein ∧
    aenderungOrdnungsgemaess ⟨2027, 1, 1⟩ false true true .ja ⟨2027, 1, 2⟩ ⟨2027, 1, 1⟩ = .nein ∧
    nachBefristung true = .unbefristet ∧ nachBefristung false = .beendet := by decide +kernel

/-- Befund: Befristung, Informationspflicht, Nichtantritt, Ausbildung und Arbeitsmittel in allen Ausgängen. -/
theorem lag_befristung_bildung_beispiele :
    benachteiligungUnzulaessig .ja .nein = .ja ∧ benachteiligungUnzulaessig .ja .ja = .nein ∧ benachteiligungUnzulaessig .nein .nein = .nein ∧
    informationGenuegt true false false false = true ∧ informationGenuegt false true true true = true ∧ informationGenuegt false true false true = false ∧
    informationGenuegt false true true false = false ∧ informationGenuegt false false true true = false ∧
    nichtantrittOhneGrund true .nein = .ja ∧ nichtantrittOhneGrund true .ja = .nein ∧ nichtantrittOhneGrund false .nein = .nein ∧
    verpflichtendeBildung ⟨2027, 1, 1⟩ true false = .arbeitszeitKostenBetrieb ∧ verpflichtendeBildung ⟨2027, 1, 1⟩ true true = .arbeitszeitKostenDritte ∧
    verpflichtendeBildung ⟨2027, 1, 1⟩ false false = .nichtNachAbs3 ∧ verpflichtendeBildung ⟨2024, 3, 27⟩ true false = .offen ∧
    verpflichtendeBildung ⟨2024, 3, 28⟩ true false = .arbeitszeitKostenBetrieb ∧
    istTelearbeit true true false = true ∧ istTelearbeit true false true = true ∧ istTelearbeit true false false = false ∧ istTelearbeit false true true = false ∧
    arbeitsmittelErfuellt true false false = true ∧ arbeitsmittelErfuellt false true true = true ∧ arbeitsmittelErfuellt false true false = false ∧
    arbeitsmittelErfuellt false false true = false ∧ vereinbarungRegeltKuendigung true = .offen ∧ vereinbarungRegeltKuendigung false = .nein := by decide

/-- Befund (§ 6 Abs 2 und 3, Ränder der Ziffern): Z 1 des Abs 2 und Z 1 des Abs 3 gehören dazu, eine Ziffer 0 nicht. -/
theorem lag_angaben_raender :
    angabeGefordert false false false false (.abs2 1) = true ∧ angabeGefordert false false false true (.abs3 1) = true ∧
    angabeGefordert false false false true (.abs3 0) = false := by decide

end AustrianLawLean.LAG.Arbeitsvertrag
