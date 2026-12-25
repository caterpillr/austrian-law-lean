import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Notariatstarifgesetz (NTG): Bemessung der Wertgebühr (§ 5)

Fassung: RIS, § 5 NTG (Gesetzesnummer 10002267), CC BY 4.0, Fassung vom 25. Dezember 2026 (`NOR40258435`,
BGBl. I Nr. 179/2023, in Kraft seit 1. Jänner 2024). Frühere Fassungen gelesen: `NOR12029171` (bis 31. Dezember
2008), `NOR40097938` (ab 1. Jänner 2009), `NOR40152098` (ab 1. Juli 2013), `NOR40161281` (ab 1. März 2014),
`NOR40192167` (ab 1. Juli 2017). Sie unterscheiden sich nur in Abs 8 und 8a; Abs 10 kommt mit der Fassung ab 2009 hinzu. § 36a `NOR40258437`.

Zitate:
* **§ 5 Abs 1 NTG:** „Die Gebühr wird, soweit nicht anderes bestimmt ist, nach dem Wert des Gegenstandes, auf den
  sich die Tätigkeit bezieht, ohne Abzug von Schulden, Barauslagen und Gebühren bemessen.“
* **§ 5 Abs 3 NTG:** „Bei Vorrangseinräumungen ist der Wert des geringerwertigen Rechtes maßgebend.“
* **§ 5 Abs 5 NTG:** „Bei Arbeits-, Bestand- oder Unterhaltsverträgen ist bei bestimmter Dauer der Gesamtbetrag der
  Leistungen des Arbeitgebers, des Bestandnehmers bzw. des Unterhaltsschuldners, bei unbestimmter Dauer der dreifache
  Jahresbetrag maßgebend.“
* **§ 5 Abs 6 Satz 3 NTG:** „Soweit der Ehepakt jedoch Vermögen betrifft, das nicht schon Gegenstand des
  Übergabsvertrags ist, wird der Wert dieses Vermögens der Bemessungsgrundlage des Übergabsvertrags zugerechnet.“
* **§ 5 Abs 8 NTG (seit 1. Juli 2017):** „so ist der Gegenstand mit der Hälfte des Stammkapitals zu bewerten“
* **§ 5 Abs 8a NTG:** „so ist der Gegenstand mit 500 Euro zu bewerten“
* **§ 5 Abs 10 NTG:** „Bei freiwilligen Feilbietungen ist ihr Erlös maßgebend; wenn es aber nicht zum Verkauf kommt,
  der halbe Ausrufpreis.“
* **§ 36a Abs 2 NTG:** „§ 5 Abs. 8a in der Fassung des Gesellschaftsrechts-Änderungsgesetzes 2023, BGBl. I
  Nr. 179/2023, tritt mit 1. Jänner 2024 in Kraft und ist auf Beurkundungen und Beglaubigungen anzuwenden, die nach
  dem 31. Dezember 2023 vorgenommen werden.“

## Geltungsbeginn

Die Abs 1 bis 7 und 9 sind in allen gelesenen Fassungen seit 1. Jänner 1974 gleich.

Die Funktionen zu Abs 8 und 8a nehmen den Tag der Beurkundung bzw. Beglaubigung. Art VI BGBl. I Nr. 109/2013:
die geänderte Bestimmung (§ 5 Abs 8) ist auf Beurkundungen nach dem 30. Juni 2013 anzuwenden; § 36a Abs 1: § 5
Abs 8 dritter Satz und Abs 8a (Fassung BGBl. I Nr. 40/2017) ab dem 1. Juli 2017; § 36a Abs 2: Abs 8a neu ab dem
1. Jänner 2024. Art 25 und 29 BGBl. I Nr. 13/2014: Seit 1. März 2014 entfällt in Abs 8 Satz 3 die Grenze von
35 000 Euro Stammkapital und der Entwurf darf eine Gründungsprivilegierung enthalten; anzuwenden ‚auf Anträge
…, die nach dem 28. Februar 2014 bei Gericht eingebracht werden‘.

`feilbietungGrundlage` nimmt den Tag, an dem dem Notar der Auftrag erteilt wird (Art. XII § 1 BGBl. I Nr. 68/2008:
anzuwenden auf Aufträge nach dem 31. Dezember 2008).

## Lesarten

* **Abs 8, Stichtag der Novelle 2014.** Art 29 BGBl. I Nr. 13/2014 knüpft an bei Gericht eingebrachte Anträge an.
  Das Modell nimmt den Tag der Beurkundung oder Beglaubigung. Wo davor nur die Grenze von 35 000 Euro die
  1 000 Euro ausschließt (Stammkapital darüber, Juli 2013 bis Februar 2014), ist das Ergebnis `none`, weil ein
  Antrag nach dem 28. Februar 2014 die neue Fassung auslösen könnte.

* **Abs 8, Fassung 2013 bis 2017, Beglaubigung.** „Entsprechendes gilt für die Beglaubigung“ übernimmt die
  Voraussetzungen des ersten Halbsatzes (Entwurf, Neugründungsförderung, Stammkapital unter 35 000 Euro).
* **Abs 8 Satz 3.** Die Hälfte des Stammkapitals wird bei ungeraden Cent-Beträgen abgerundet; das Gesetz nennt
  keine Rundung.
* **Abs 8 und 8a gegeneinander.** Erfüllt eine Erklärung einer Person Abs 8a (Mindestinhalt), gilt 500 Euro statt
  der Hälfte nach Abs 8 (Abs 8a ist die besondere Regel).

## Nicht modelliert

* Die Bewertung selbst: Werte von Leistungen, Rechten, Liegenschaften und Fahrnissen sind Eingaben; ob Leistungen
  „ungleichwertig“ sind und was zum selben Vermögen eines Ehepakts gehört, ebenso.
* § 5 Abs 9 Halbsatz 1 (Kurs des letzten Börsentags vor Geschäftsabschluss bei Münzen, Währungen und notierten
  Wertpapieren): Der Kurs ist eine Tatsache.
* § 5 Abs 6 Satz 1: ‚übergebene Liegenschaften und Fahrnisse‘ geht als eine Summe ein.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 5 NTG (Bemessungsgrundlage: Leistungen, Dauerverträge, Übergabe, Gesellschaftsgründung samt Fassungen seit 2013 und 2014, nicht notierte Wertpapiere, Feilbietung) | `gruendung_halbes_stammkapital`, `mindestinhalt_500`, `uebergabe_ehepakt`, `dauer_unbestimmt_dreifach`

namespace AustrianLawLean.NTG.Bemessung

open AustrianLawLean.Grundlagen

/-! ## Abs 1 bis 7 und 9, 10 -/

/-- Abs 1: Der Wert zählt „ohne Abzug von Schulden, Barauslagen und Gebühren“: Die Schulden ändern die Grundlage
nicht. -/
def bruttoWert (wert _schulden : Nat) : Nat := wert

/-- Abs 2: bei Rechtsgeschäften mit ungleichwertigen Leistungen die höhere Leistung. -/
def hoehereLeistung (a b : Nat) : Nat := max a b

/-- Abs 3: bei Vorrangseinräumungen das geringerwertige Recht. -/
def vorrang (a b : Nat) : Nat := min a b

/-- Abs 4: bei Freilassungserklärungen der geringere Wert aus freigelassenem Gegenstand und bücherlichem Recht. -/
def freilassung (gegenstand recht : Nat) : Nat := min gegenstand recht

/-- Abs 5: Arbeits-, Bestand- oder Unterhaltsvertrag. -/
inductive Dauer where
  /-- Bestimmte Dauer: Gesamtbetrag aller Leistungen. -/
  | bestimmt (gesamtbetrag : Nat)
  /-- Unbestimmte Dauer: Jahresbetrag. -/
  | unbestimmt (jahresbetrag : Nat)

/-- Abs 5: Bemessungsgrundlage des Dauervertrags. -/
def dauervertrag : Dauer → Nat
  | .bestimmt g => g
  | .unbestimmt j => 3 * j

/-- Abs 6: bäuerlicher Übergabsvertrag; `zusatz` ist der Wert des Ehepakts, soweit er Vermögen betrifft, das nicht
Gegenstand des Übergabsvertrags ist (`none`: kein gleichzeitiger Ehepakt). Für den Ehepakt selbst ist keine eigene
Gebühr zu entrichten (Satz 2). -/
def uebergabeGrundlage (uebergeben : Nat) (zusatz : Option Nat) : Nat := uebergeben + zusatz.getD 0

/-- Abs 7: Vermögensteilung: der Gesamtwert des zu teilenden Vermögens. -/
def teilung (teile : List Nat) : Nat := teile.foldr (· + ·) 0

/-- Abs 9: nicht notierte Wertpapiere: der Nennwert, außer die Parteienvereinbarung ergibt einen höheren Wert.
`none`: die Vereinbarung nennt keinen Wert. -/
def nichtNotiert (nennwert : Nat) (vereinbart : Option Nat) : Nat := max nennwert (vereinbart.getD 0)

/-- Abs 10: freiwillige Feilbietung: Erlös, sonst (`none`: kein Verkauf) der halbe Ausrufpreis; vor dem 1. Jänner 2009
sagt die Fassung nichts (`none`). -/
def feilbietungGrundlage (tag : Datum) (erloes : Option Nat) (ausrufpreis : Nat) : Option Nat :=
  if tag.gueltig && Datum.le ⟨2009, 1, 1⟩ tag then some (erloes.getD (ausrufpreis / 2)) else none

/-! ## Abs 8 und 8a: Beurkundung und Beglaubigung bei Gesellschaftsgründung -/

/-- Die Fassungen des § 5 Abs 8 und 8a nach dem Tag der Beurkundung oder Beglaubigung. -/
inductive Fassung where
  /-- Bis 30. Juni 2013: nur Nennbetrag bzw. Ausgabebetrag. -/
  | nennbetrag
  /-- 1. Juli 2013 bis 28. Februar 2014: 1 000 Euro für begünstigte Neugründung unter 35 000 Euro Stammkapital. -/
  | neugruendung2013
  /-- 1. März 2014 bis 30. Juni 2017: 1 000 Euro, ohne Grenze beim Stammkapital. -/
  | neugruendung2014
  /-- 1. Juli 2017 bis 31. Dezember 2023: halbes Stammkapital, 500 Euro (mit Regelung nach § 10b GmbHG). -/
  | halb2017
  /-- Seit 1. Jänner 2024: halbes Stammkapital, 500 Euro (ohne § 10b GmbHG). -/
  | seit2024
  deriving DecidableEq, Repr

/-- Die am Tag anzuwendende Fassung; ungültige Tage und Tage vor 1974 ergeben `none`. -/
def fassung (tag : Datum) : Option Fassung :=
  if ¬ tag.gueltig ∨ Datum.lt tag ⟨1974, 1, 1⟩ then none
  else if Datum.le ⟨2024, 1, 1⟩ tag then some .seit2024
  else if Datum.le ⟨2017, 7, 1⟩ tag then some .halb2017
  else if Datum.le ⟨2014, 3, 1⟩ tag then some .neugruendung2014
  else if Datum.le ⟨2013, 7, 1⟩ tag then some .neugruendung2013
  else some .nennbetrag

/-- Eine Gesellschaftsgründung oder Kapitaländerung. Beträge in Cent. -/
structure Gruendung where
  /-- Nennbetrag des Gesellschaftskapitals bzw. des Kapitals, um das geändert wird. -/
  nennbetrag : Nat
  /-- Ausgabebetrag, falls es einen gibt. -/
  ausgabebetrag : Option Nat
  /-- GmbH-Gesellschaftsvertrag von bis zu vier natürlichen Personen oder Errichtungserklärung einer natürlichen
  Person (Abs 8 Satz 3). -/
  gmbhBisVierNatuerliche : Bool
  /-- Errichtungserklärung einer einzelnen natürlichen Person (Abs 8a). -/
  einPersonenErklaerung : Bool
  /-- Stammkapital der GmbH. -/
  stammkapital : Nat
  /-- Die Erklärung beschränkt sich auf den Mindestinhalt nach § 4 Abs 1 GmbHG, Geschäftsführerbestellung,
  Gründungskosten und Bilanzgewinnverteilung (Abs 8a). -/
  nurMindestinhalt : Bool
  /-- Die Erklärung regelt zusätzlich die Gründungsprivilegierung nach § 10b GmbHG (in Abs 8a nur bis 2023). -/
  mitGruendungsprivileg : Bool
  /-- Fassungen 2013 und 2014: die Gesellschaft erfüllt die Voraussetzungen des Neugründungs-Förderungsgesetzes. -/
  neufoeg : Bool
  /-- Fassungen 2013 und 2014: die Partei stellt einen endgültigen Entwurf, der sich auf Mindestinhalt,
  Geschäftsführer und Gründungskosten (seit 1. März 2014 auch die Gründungsprivilegierung) beschränkt und keine
  Änderung erfordert. -/
  entwurfOhneAenderung : Bool

/-- Abs 8 Satz 1 und 2: Nennbetrag, im Fall eines Ausgabebetrags dieser. -/
def Gruendung.kapitalGrundlage (g : Gruendung) : Nat := g.ausgabebetrag.getD g.nennbetrag

/-- Abs 8a: greift die 500-Euro-Bewertung in der Fassung `f`? -/
def Gruendung.mindestinhaltFall (g : Gruendung) (f : Fassung) : Bool :=
  match f with
  | .halb2017 => g.gmbhBisVierNatuerliche && g.einPersonenErklaerung && g.nurMindestinhalt
  | .seit2024 => g.gmbhBisVierNatuerliche && g.einPersonenErklaerung && g.nurMindestinhalt && !g.mitGruendungsprivileg
  | _ => false

/-- § 5 Abs 8 und 8a: Bemessungsgrundlage für die Beurkundung oder Beglaubigung am Tag `tag`. Die Grundregel
(Nennbetrag, Ausgabebetrag) nennt nur die Beurkundung; das Modell wendet sie auch auf die Beglaubigung an (Lesart).
`none`: Tag nicht erfasst, Juli 2013 bis Februar 2014 mit mindestens 35 000 Euro Stammkapital (Kopf, Lesarten), oder
widersprüchliche Eingabe (Ein-Personen-Erklärung, die nicht unter die GmbH-Gruppe des Abs 8 Satz 3 fällt). -/
def gruendungsGrundlage (tag : Datum) (g : Gruendung) : Option Nat :=
  match fassung tag with
  | none => none
  | some f =>
    if g.einPersonenErklaerung && !g.gmbhBisVierNatuerliche then none
    else if g.mindestinhaltFall f then some 50000
    else match f with
      | .nennbetrag => some g.kapitalGrundlage
      | .neugruendung2013 =>
        if g.einPersonenErklaerung && g.neufoeg && g.entwurfOhneAenderung then
          if g.stammkapital < 3500000 then some 100000 else none
        else some g.kapitalGrundlage
      | .neugruendung2014 =>
        some (if g.einPersonenErklaerung && g.neufoeg && g.entwurfOhneAenderung then 100000 else g.kapitalGrundlage)
      | _ => some (if g.gmbhBisVierNatuerliche then g.stammkapital / 2 else g.kapitalGrundlage)

/-- Eine Ein-Personen-GmbH mit 10 000 Euro Stammkapital, nur Mindestinhalt. -/
def beispielGmbH : Gruendung :=
  ⟨1000000, none, true, true, 1000000, true, false, false, false⟩

/-! ## Beispiele an den Grenzen -/

/-- Die Fassungsgrenzen. -/
example : fassung ⟨2013, 6, 30⟩ = some .nennbetrag ∧ fassung ⟨2013, 7, 1⟩ = some .neugruendung2013 ∧
    fassung ⟨2014, 2, 28⟩ = some .neugruendung2013 ∧ fassung ⟨2014, 3, 1⟩ = some .neugruendung2014 ∧
    fassung ⟨2017, 6, 30⟩ = some .neugruendung2014 ∧ fassung ⟨2017, 7, 1⟩ = some .halb2017 ∧
    fassung ⟨2023, 12, 31⟩ = some .halb2017 ∧ fassung ⟨2024, 1, 1⟩ = some .seit2024 ∧
    fassung ⟨1973, 12, 31⟩ = none := by decide

/-- Abs 2 bis 4 und 9. -/
example : hoehereLeistung 100 250 = 250 ∧ vorrang 100 250 = 100 ∧ freilassung 500 300 = 300 ∧
    nichtNotiert 1000 none = 1000 ∧ nichtNotiert 1000 (some 1500) = 1500 ∧ nichtNotiert 1000 (some 800) = 1000 := by
  decide

/-- Abs 7: Gesamtwert. -/
example : teilung [100, 200, 300] = 600 := by decide

/-- Abs 10: Verkauf und Nichtverkauf; vor 2009 nichts. -/
example : feilbietungGrundlage ⟨2024, 1, 1⟩ (some 900) 500 = some 900 ∧
    feilbietungGrundlage ⟨2024, 1, 1⟩ none 500 = some 250 ∧
    feilbietungGrundlage ⟨2008, 12, 31⟩ none 500 = none := by decide

/-- Abs 8: die alte Regel 2013 bis 2017, begünstigte Neugründung mit dem Stammkapital `k`. -/
def beispielNeu (k : Nat) : Gruendung :=
  ⟨k, none, true, true, k, true, false, true, true⟩

/-- An der Grenze 35 000 Euro („nicht erreicht“, bis Februar 2014): 34 999,99 Euro ergeben 1 000 Euro, 35 000 Euro
sind offen; seit März 2014 gibt es die Grenze nicht mehr. -/
example : gruendungsGrundlage ⟨2014, 2, 28⟩ (beispielNeu 3499999) = some 100000 ∧
    gruendungsGrundlage ⟨2014, 2, 28⟩ (beispielNeu 3500000) = none ∧
    gruendungsGrundlage ⟨2014, 3, 1⟩ (beispielNeu 3500000) = some 100000 ∧
    gruendungsGrundlage ⟨2015, 1, 1⟩ (beispielNeu 7000000) = some 100000 := by decide

/-- Die 1 000 Euro verlangen Ein-Personen-Erklärung, Neugründungsförderung und Entwurf, vor und nach März 2014. -/
example : [⟨2014, 2, 28⟩, ⟨2015, 1, 1⟩].all (fun t =>
    decide (gruendungsGrundlage t { beispielNeu 3000000 with einPersonenErklaerung := false } = some 3000000) &&
    decide (gruendungsGrundlage t { beispielNeu 3000000 with neufoeg := false } = some 3000000) &&
    decide (gruendungsGrundlage t { beispielNeu 3000000 with entwurfOhneAenderung := false } = some 3000000)) = true := by
  decide

/-- Ohne Ein-Personen-Erklärung und ohne GmbH-Fall: Ausgabebetrag vor Nennbetrag. -/
example : gruendungsGrundlage ⟨2024, 5, 1⟩ ⟨100000, some 150000, false, false, 100000, false, false, false, false⟩ =
    some 150000 := by decide

/-- Eine Ein-Personen-Erklärung ist immer ein Fall des Abs 8 Satz 3; beides verneint ist widersprüchlich. -/
example : gruendungsGrundlage ⟨2024, 5, 1⟩ { beispielGmbH with gmbhBisVierNatuerliche := false } = none := by decide

/-! ## Sätze -/

/-- Abs 1: Schulden ändern die Bemessungsgrundlage nie. -/
theorem schulden_unerheblich (w s t : Nat) : bruttoWert w s = bruttoWert w t := rfl

example : bruttoWert 1000 0 = bruttoWert 1000 900 := schulden_unerheblich 1000 0 900

/-- Abs 5: Bei unbestimmter Dauer zählt der dreifache Jahresbetrag, gleich wie lange der Vertrag läuft. -/
theorem dauer_unbestimmt_dreifach (j : Nat) : dauervertrag (.unbestimmt j) = dauervertrag (.bestimmt (3 * j)) := rfl

example : dauervertrag (.unbestimmt 1200000) = 3600000 := by decide

/-- Abs 6: Ein Ehepakt, der nur das übergebene Vermögen betrifft, erhöht die Grundlage nicht; anderes Vermögen wird
genau mit seinem Wert zugerechnet. -/
theorem uebergabe_ehepakt (w z : Nat) :
    uebergabeGrundlage w (some 0) = uebergabeGrundlage w none ∧ uebergabeGrundlage w (some z) = w + z := by
  simp [uebergabeGrundlage]

example : uebergabeGrundlage 50000000 (some 2000000) = 52000000 := by decide

/-- Abs 8 Satz 3 (seit 2017): Fällt die Gründung unter die GmbH-Regel und nicht unter Abs 8a, zählt das halbe
Stammkapital, unabhängig vom Nennbetrag. -/
theorem gruendung_halbes_stammkapital (g : Gruendung) (h : g.gmbhBisVierNatuerliche = true)
    (hm : g.nurMindestinhalt = false) (tag : Datum) (ht : fassung tag = some .halb2017 ∨ fassung tag = some .seit2024) :
    gruendungsGrundlage tag g = some (g.stammkapital / 2) := by
  rcases ht with ht | ht <;> simp [gruendungsGrundlage, ht, Gruendung.mindestinhaltFall, hm, h]

example : gruendungsGrundlage ⟨2024, 1, 1⟩ { beispielGmbH with nurMindestinhalt := false } = some 500000 := by decide

/-- Abs 8a (seit 2024): Bei bloßem Mindestinhalt zählen 500 Euro, wie hoch auch das Stammkapital ist. -/
theorem mindestinhalt_500 (g : Gruendung) (h0 : g.gmbhBisVierNatuerliche = true) (h1 : g.einPersonenErklaerung = true) (h2 : g.nurMindestinhalt = true)
    (h3 : g.mitGruendungsprivileg = false) (tag : Datum) (ht : fassung tag = some .seit2024) :
    gruendungsGrundlage tag g = some 50000 := by
  simp [gruendungsGrundlage, ht, Gruendung.mindestinhaltFall, h0, h1, h2, h3]

example : gruendungsGrundlage ⟨2024, 1, 1⟩ beispielGmbH = some 50000 := by decide

/-- Die Regelung der Gründungsprivilegierung nimmt ab 2024 die 500-Euro-Bewertung weg, bis 2023 nicht. -/
theorem gruendungsprivileg_stichtag :
    gruendungsGrundlage ⟨2023, 12, 31⟩ { beispielGmbH with mitGruendungsprivileg := true } = some 50000 ∧
    gruendungsGrundlage ⟨2024, 1, 1⟩ { beispielGmbH with mitGruendungsprivileg := true } = some 500000 := by decide

/-- Vor dem 1. Juli 2013 gibt es weder die halbe noch die 500-Euro-Bewertung. -/
theorem vor_2013_nennbetrag :
    gruendungsGrundlage ⟨2013, 6, 30⟩ beispielGmbH = some 1000000 := by decide

end AustrianLawLean.NTG.Bemessung
