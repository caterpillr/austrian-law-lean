import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Seeversicherung: Versicherungswert je Gegenstand (§§ 794 bis 803 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 794 (`NOR12022331`), § 795 (`NOR12022332`), § 796 (`NOR12022333`), § 797 (`NOR12022334`), § 798 (`NOR12022335`), § 799 (`NOR12022336`), § 800 (`NOR12022337`), § 801 (`NOR12022338`), § 802 (`NOR12022339`), § 803 (`NOR12022340`).

Weiter zitiert (nicht Gegenstand dieses Moduls): Verweisziel in § 797 Abs 2: § 619 (`NOR12022153`). Zur Bodmerei: früherer § 679 (`NOR12022216`), Fassung bis 31. Dezember 2006.

Zum Vergleich und zum Ausschluss zitiert (geltende Fassung vom 24. Dezember 2026), VersVG (Gesetzesnummer `10001979`): § 186 (`NOR12037726`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt ‚Versicherung gegen die Gefahren der Seeschifffahrt‘, Erster Titel. Laut RIS in Kraft seit 1. März 1939. **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen).

**Versicherungsvertragsgesetz.** Das VersVG ist auf die Seeversicherung nicht anzuwenden (§ 186 VersVG). Seine Regeln werden nicht übernommen.

**Verweise.** § 619 Abs 1 nennt als übliche Fracht „die am Abladungsorte zur Abladungszeit übliche Fracht“; das Verweisziel besteht. Die §§ 679 bis 699 (Bodmerei) sind mit 31. Dezember 2006 außer Kraft getreten (§ 906 Abs 14); die §§ 779, 803 nennen Bodmereigelder weiter. Eine eigene Fehlerseite entsteht hier nicht.

Zitate:
* **§ 794 UGB:**
  * § 794: „Wenn in einem Vertrage mehrere Gegenstände oder eine Gesamtheit von Gegenständen unter einer Versicherungssumme begriffen, aber für einzelne dieser Gegenstände besondere Taxen vereinbart sind, so gelten die Gegenstände, welche besonders taxiert sind, auch als abgesondert versichert.“
* **§ 795 UGB:**
  * § 795 Abs 1: „Als Versicherungswert des Schiffes gilt, wenn die Parteien nicht eine andere Grundlage für die Schätzung vereinbaren, der Wert, welchen das Schiff in dem Zeitpunkte hat, in welchem die Gefahr für den Versicherer zu laufen beginnt.“
  * § 795 Abs 2: „Diese Vorschrift kommt auch zur Anwendung, wenn der Versicherungswert des Schiffes taxiert ist.“
* **§ 796 UGB:**
  * § 796 Satz 1: „Die Ausrüstungskosten, die Heuer und die Versicherungskosten können zugleich mit dem Schiffe oder durch Versicherung der Bruttofracht oder besonders versichert werden.“
  * § 796 Satz 2: „Sie gelten nur dann als mit dem Schiffe versichert, wenn es besonders vereinbart ist.“
* **§ 797 UGB:**
  * § 797 Abs 1: „Die Fracht kann bis zu ihrem Bruttobetrage versichert werden.“
  * § 797 Abs 2: „Als Versicherungswert der Fracht gilt der Betrag der in den Frachtverträgen bedungenen Fracht und, wenn eine bestimmte Fracht nicht bedungen ist oder soweit Güter für Rechnung des Reeders verschifft sind, der Betrag der üblichen Fracht (§ 619).“
* **§ 798 UGB:**
  * § 798 Abs 1: „Ist bei der Versicherung der Fracht nicht bestimmt, ob sie ganz oder ob nur ein Teil versichert werden soll, so gilt die ganze Fracht als versichert.“
  * § 798 Abs 2: „Ist nicht bestimmt, ob die Brutto- oder die Nettofracht versichert werden soll, so gilt die Bruttofracht als versichert.“
  * § 798 Abs 3: „Sind die Fracht der Hinreise und die Fracht der Rückreise unter einer Versicherungssumme versichert, ohne daß bestimmt ist, welcher Teil der Versicherungssumme auf die Fracht der Hinreise und welcher Teil auf die Fracht der Rückreise fallen soll, so wird die Hälfte auf die Fracht der Hinreise, die Hälfte auf die Fracht der Rückreise gerechnet.“
* **§ 799 UGB:**
  * § 799 Abs 1: „Als Versicherungswert der Güter gilt, wenn die Parteien nicht eine andere Grundlage für die Schätzung vereinbaren, derjenige Wert, welchen die Güter am Orte und zur Zeit der Abladung haben, unter Hinzurechnung aller Kosten bis an Bord einschließlich der Versicherungskosten.“
  * § 799 Abs 2: „Die Fracht sowie die Kosten während der Reise und am Bestimmungsorte werden nur hinzugerechnet, sofern es vereinbart ist.“
  * § 799 Abs 3: „Diese Vorschriften kommen auch zur Anwendung, wenn der Versicherungswert der Güter taxiert ist.“
* **§ 800 UGB:**
  * § 800: „Sind die Ausrüstungskosten oder die Heuer, sei es selbständig, sei es durch Versicherung der Bruttofracht, versichert oder sind bei der Versicherung von Gütern die Fracht oder die Kosten während der Reise und am Bestimmungsorte versichert, so leistet der Versicherer für denjenigen Teil der Kosten, der Heuer oder der Fracht keinen Ersatz, welcher infolge eines Unfalls erspart wird.“
* **§ 801 UGB:**
  * § 801 Abs 1: „Bei der Versicherung von Gütern ist der imaginäre Gewinn oder die Provision, auch wenn der Versicherungswert der Güter taxiert ist, als mitversichert nur anzusehen, sofern es im Vertrage bestimmt ist.“
  * § 801 Abs 2 Satz 1: „Ist im Falle der Mitversicherung des imaginären Gewinns der Versicherungswert taxiert, aber nicht bestimmt, welcher Teil der Taxe sich auf den imaginären Gewinn beziehen soll, so wird angenommen, daß zehn Prozent der Taxe auf den imaginären Gewinn fallen.“
  * § 801 Abs 2 Satz 2: „Wenn im Falle der Mitversicherung des imaginären Gewinns der Versicherungswert nicht taxiert ist, so werden als imaginärer Gewinn zehn Prozent des Versicherungswertes der Güter (§ 799) als versichert betrachtet.“
  * § 801 Abs 3: „Die Vorschriften des Abs. 2 kommen auch im Falle der Mitversicherung der Provision mit der Maßgabe zur Anwendung, daß an die Stelle der zehn Prozent zwei Prozent treten.“
* **§ 802 UGB:**
  * § 802: „Ist der imaginäre Gewinn oder die Provision selbständig versichert, der Versicherungswert jedoch nicht taxiert, so wird im Zweifel angenommen, daß die Versicherungssumme zugleich als Taxe des Versicherungswerts gelten soll.“
* **§ 803 UGB:**
  * § 803 Abs 1: „Die Bodmereigelder können einschließlich der Bodmereiprämie für den Bodmereigläubiger versichert werden.“
  * § 803 Abs 2 Satz 1: „Ist bei der Versicherung von Bodmereigeldern nicht angegeben, welche Gegenstände verbodmet sind, so wird angenommen, daß Bodmereigelder auf Schiff, Fracht und Ladung versichert sind.“
  * § 803 Abs 2 Satz 2: „Hierauf kann sich, wenn in Wirklichkeit nicht alle diese Gegenstände verbodmet sind, nur der Versicherer berufen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur, Justiz, Rechtssätze): je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen dieses Pakets (§§ 779 bis 814): 0 Treffer. Wortsuchen (Justiz, VwGH, VfGH; Rechtssätze und Entscheidungstexte): ‚Seeversicherung‘ 0 Rechtssätze und 2 Entscheidungstexte der Justiz, ‚Transportversicherung‘ 33 und 120 (Justiz; im Land- und Binnenverkehr, nicht zur Seeversicherung durchgesehen), VwGH und VfGH zur Seeversicherung 0. Zu §§ 794 bis 803 nichts.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 797 Abs 2 nennt den Fall der nicht bedungenen Fracht und ‚soweit‘ Reedergüter; das Modell addiert die übliche Fracht der Reedergüter zur bedungenen.
* § 798 Abs 3 halbiert die Summe, ohne die Rundung eines ungeraden Cents zu regeln; das Modell gibt beide Grenzen.
* § 801 Abs 2 nennt Prozentsätze ohne Rundung. Nur Satz 1 sagt ‚aber nicht bestimmt‘; das Modell lässt als Lesart auch ohne Taxe (Satz 2) einen bestimmten Teil vorgehen.
* § 802 sagt ‚im Zweifel‘.

## Befunde

* **Befund:** Wert des Schiffs ist, wenn nichts anderes vereinbart ist, der bei Beginn der Gefahr, Wert der Güter der beim Verladen samt Kosten bis an Bord; auch eine im Vertrag festgelegte Summe (‚Taxe‘) wird daran gemessen (`schiff_794_795`, `gueter_799`).
* **Befund:** Ohne nähere Angabe ist bei der Fracht alles brutto versichert, mitversicherter erhoffter Gewinn zählt mit 10 %, Provision mit 2 %; bei Bodmereigeldern (Darlehen auf Schiff oder Ladung, die nur bei heiler Ankunft zurückzuzahlen waren) gelten Schiff, Fracht und Ladung als verpfändet (`fracht_797_798`, `gewinn_801`, `zweifel_802_803`).

## Nicht modelliert

* @nicht-modelliert 10001702/p803/abs1: Zulässigkeit der Versicherung samt Prämie für den Gläubiger; eine eigene Rechnung steckt nicht darin, neue Bodmereigeschäfte gibt es nicht.
* Die Schätzung selbst (Werte sind Eingaben).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 794 bis 803 UGB (Seeversicherung: Wert von Schiff, Fracht, Gütern, Gewinn und Bodmereigeldern) | `schiff_794_795`, `fracht_797_798`, `gueter_799`, `gewinn_801`

namespace AustrianLawLean.UGB.SeeversicherungWert

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.AVG.Fristen (Tag)

/-! ## Gesondert versicherte Gegenstände und Schiff (§§ 794, 795) -/

/-- § 794: Unter einer Versicherungssumme gelten die besonders taxierten Gegenstände als abgesondert versichert. Ohne besondere Taxe sagt der Satz nichts.

@key 10001702/p794/t1 -/
def gesondertVersichert (mehrereUnterEinerSumme besondereTaxe : Bool) : Wertung :=
  if mehrereUnterEinerSumme && besondereTaxe then .ja else .offen

/-- § 795 Abs 1: Versicherungswert des Schiffes: die vereinbarte andere Schätzgrundlage, sonst der Wert zum Zeitpunkt, in dem die Gefahr für den Versicherer zu laufen beginnt.

@key 10001702/p795/abs1 -/
def schiffswert (wertAm : Tag → Nat) (gefahrbeginn : Tag) (vereinbarteGrundlageCent : Option Nat) : Nat :=
  vereinbarteGrundlageCent.getD (wertAm gefahrbeginn)

/-- § 795 Abs 2, § 799 Abs 3: Auch beim taxierten Schiff und bei taxierten Gütern gelten die Vorschriften über den Versicherungswert: Um so viel übersteigt die Taxe den danach bestimmten Wert (`schiffswert` bzw. `gueterwertCent`, jeweils samt vereinbarter anderer Schätzgrundlage).

@key 10001702/p795/abs2
@key 10001702/p799/abs3 -/
def taxeUeberWertCent (versicherungswertCent taxeCent : Nat) : Nat := taxeCent - versicherungswertCent

/-! ## Kosten und Heuer (§§ 796, 800) -/

/-- Womit Ausrüstungskosten, Heuer und Versicherungskosten versichert werden. -/
inductive Weg where
  | mitDemSchiff
  | durchBruttofracht
  | besonders
  deriving DecidableEq, Repr

/-- § 796: Die Kosten können mit dem Schiff, über die Bruttofracht oder besonders versichert sein; mit dem Schiff gelten sie **nur** bei besonderer Vereinbarung als versichert. Ob die Bruttofracht sie ohne Weiteres deckt, sagt der Satz nicht.

@key 10001702/p796/t1/satz1
@key 10001702/p796/t1/satz2 -/
def kostenMitversichert (weg : Weg) (besondersVereinbart : Bool) : Wertung :=
  match weg with
  | .mitDemSchiff => Wertung.ofBool besondersVereinbart
  | .durchBruttofracht => .offen
  | .besonders => .ja

/-- Was § 800 erfasst. -/
inductive Deckung800 where
  /-- Ausrüstungskosten oder Heuer, selbstständig oder über die Bruttofracht versichert. -/
  | ausruestungOderHeuer
  /-- Bei Gütern mitversicherte Fracht oder Kosten der Reise und am Bestimmungsort. -/
  | gueterFrachtOderReisekosten
  | sonstige
  deriving DecidableEq, Repr

/-- § 800: Der durch einen Unfall ersparte Teil wird nicht ersetzt; nie unter null. ‚none‘: nicht diese Regel.

@key 10001702/p800/t1 -/
def ersatzOhneErsparnisCent (deckung : Deckung800) (kostenCent erspartDurchUnfallCent : Nat) : Option Nat :=
  match deckung with
  | .sonstige => none
  | _ => some (kostenCent - erspartDurchUnfallCent)

/-! ## Fracht (§§ 797, 798) -/

/-- § 797 Abs 1: Die Fracht kann bis zu ihrem Bruttobetrag versichert werden: die wirksame Summe.

@key 10001702/p797/abs1 -/
def frachtSummeBisBruttoCent (bruttoCent summeCent : Nat) : Nat := min summeCent bruttoCent

/-- § 797 Abs 2: Versicherungswert der Fracht: die in den Frachtverträgen bedungene, sonst (auch für Güter für Rechnung des Reeders) die übliche Fracht am Abladungsort zur Abladungszeit (§ 619 Abs 1). `bedungenFremdeCent := none`: keine bestimmte Fracht bedungen.

@key 10001702/p797/abs2 -/
def frachtwertCent (bedungenFremdeCent : Option Nat) (ueblichFremdeCent ueblichReederguterCent : Nat) : Nat :=
  bedungenFremdeCent.getD ueblichFremdeCent + ueblichReederguterCent

/-- Brutto oder Netto. -/
inductive Frachtart where
  | brutto
  | netto
  deriving DecidableEq, Repr

/-- § 798 Abs 1, 2: Was versichert ist. Ohne Bestimmung des Teils die ganze Fracht, ohne Bestimmung der Art die Bruttofracht.

@key 10001702/p798/abs1
@key 10001702/p798/abs2 -/
def versicherteFrachtCent (art : Option Frachtart) (teilCent : Option Nat) (bruttoCent nettoCent : Nat) : Nat :=
  let ganz := match art with
    | some .netto => nettoCent
    | _ => bruttoCent
  match teilCent with
  | some t => min t ganz
  | none => ganz

/-- § 798 Abs 3: Hin- und Rückfracht unter einer Summe ohne Aufteilung: je die Hälfte (Hinreise, Rückreise). Bei ungerader Centzahl ist der Rest nicht geregelt: beide Grenzen.

@key 10001702/p798/abs3 -/
def hinRueckCent (summeCent : Nat) : (Nat × Nat) × (Nat × Nat) :=
  ((summeCent / 2, (summeCent + 1) / 2), (summeCent / 2, (summeCent + 1) / 2))

/-! ## Güter (§§ 799, 801, 802) -/

/-- § 799: Wert der Güter am Ort und zur Zeit der Abladung, mit allen Kosten bis an Bord samt Versicherungskosten; Fracht und Kosten der Reise und am Bestimmungsort nur bei Vereinbarung. Eine andere vereinbarte Schätzgrundlage geht vor.

@key 10001702/p799/abs1
@key 10001702/p799/abs2 -/
def gueterwertCent (wertBeiAbladungCent kostenBisBordCent versicherungskostenCent frachtUndReisekostenCent : Nat)
    (reisekostenVereinbart : Bool) (vereinbarteGrundlageCent : Option Nat) : Nat :=
  vereinbarteGrundlageCent.getD
    (wertBeiAbladungCent + kostenBisBordCent + versicherungskostenCent +
      (if reisekostenVereinbart then frachtUndReisekostenCent else 0))

/-- Gewinn oder Provision. -/
inductive Zusatz where
  | imaginaererGewinn
  | provision
  deriving DecidableEq, Repr

/-- § 801: Bei der Güterversicherung ist der imaginäre Gewinn bzw. die Provision nur mitversichert, wenn es der Vertrag sagt. Ohne bestimmten Teil: 10 % bzw. 2 % der Taxe, ohne Taxe des Versicherungswerts der Güter (§ 799). Lesart: Ein bestimmter Teil geht auch ohne Taxe vor, obwohl ‚aber nicht bestimmt‘ nur in Abs 2 Satz 1 steht. Ergebnis als (abgerundet, aufgerundet).

@key 10001702/p801/abs1
@key 10001702/p801/abs2/satz1
@key 10001702/p801/abs2/satz2
@key 10001702/p801/abs3 -/
def mitversichertCent (art : Zusatz) (imVertrag : Bool) (bestimmterTeilCent : Option Nat) (taxeCent : Option Nat)
    (gueterwert : Nat) : Nat × Nat :=
  if !imVertrag then (0, 0)
  else
    match bestimmterTeilCent with
    | some t => (t, t)
    | none =>
      let basis := taxeCent.getD gueterwert
      let prozent := match art with
        | .imaginaererGewinn => 10
        | .provision => 2
      (basis * prozent / 100, (basis * prozent + 99) / 100)

/-- § 802: Selbstständig versicherter Gewinn oder Provision ohne Taxe: im Zweifel gilt die Versicherungssumme als Taxe. `gegenteilFeststeht`: der Zweifel ist ausgeräumt.

@key 10001702/p802/t1 -/
def taxeBeiSelbstaendigemGewinnCent (selbstaendig : Bool) (taxeCent : Option Nat) (summeCent : Nat)
    (gegenteilFeststeht : Wertung) : Option Nat :=
  match taxeCent with
  | some t => some t
  | none => if selbstaendig && decide (gegenteilFeststeht ≠ .ja) then some summeCent else none

/-! ## Bodmereigelder (§ 803) -/

/-- Verbodmete Gegenstände. -/
inductive Verbodmet where
  | schiff
  | fracht
  | ladung
  deriving DecidableEq, Repr

/-- § 803 Abs 2 Satz 1: Ohne Angabe: Schiff, Fracht und Ladung.

@key 10001702/p803/abs2/satz1 -/
def angenommeneGegenstaende (angegeben : Option (List Verbodmet)) : List Verbodmet :=
  angegeben.getD [.schiff, .fracht, .ladung]

/-- Wer sich auf die Annahme beruft. -/
inductive Berufender where
  | versicherer
  | anderer
  deriving DecidableEq, Repr

/-- § 803 Abs 2 Satz 2: Sind in Wirklichkeit nicht alle drei verbodmet, kann sich nur der Versicherer auf die Annahme berufen.

@key 10001702/p803/abs2/satz2 -/
def darfSichAufAnnahmeBerufen (wer : Berufender) (alleVerbodmet : Wertung) : Wertung :=
  match wer with
  | .versicherer => .ja
  | .anderer => alleVerbodmet

/-! ## Sätze -/

/-- **Befund (§§ 794, 795):** Gesondert nur mit besonderer Taxe; Schiffswert zum Gefahrbeginn, außer anderer Grundlage; die Taxe wird an diesem Wert gemessen. -/
theorem schiff_794_795 :
    gesondertVersichert true true = .ja ∧ gesondertVersichert true false = .offen ∧ gesondertVersichert false true = .offen ∧
      schiffswert (fun t => t * 100) 7 none = 700 ∧ schiffswert (fun t => t * 100) 7 (some 5) = 5 ∧
      taxeUeberWertCent (schiffswert (fun t => t * 100) 7 none) 1000 = 300 ∧
      taxeUeberWertCent (schiffswert (fun t => t * 100) 7 none) 500 = 0 ∧
      taxeUeberWertCent (schiffswert (fun t => t * 100) 7 (some 900)) 1000 = 100 := by decide

/-- **Befund (§ 796):** Mit dem Schiff nur bei besonderer Vereinbarung. -/
theorem kosten_796 :
    kostenMitversichert .mitDemSchiff true = .ja ∧ kostenMitversichert .mitDemSchiff false = .nein ∧
      kostenMitversichert .durchBruttofracht false = .offen ∧ kostenMitversichert .besonders false = .ja := by decide

/-- **Befund (§ 800):** Ersparte Kosten werden abgezogen, nie unter null. -/
theorem erspart_800 :
    ersatzOhneErsparnisCent .ausruestungOderHeuer 500 200 = some 300 ∧
      ersatzOhneErsparnisCent .gueterFrachtOderReisekosten 500 600 = some 0 ∧
      ersatzOhneErsparnisCent .sonstige 500 200 = none := by decide

/-- **Befund (§§ 797, 798):** Bis Brutto; ohne Bestimmung die ganze Bruttofracht; bedungene Fracht plus übliche für Reedergüter; Hälfte und Hälfte. -/
theorem fracht_797_798 :
    frachtSummeBisBruttoCent 1000 1200 = 1000 ∧ frachtSummeBisBruttoCent 1000 800 = 800 ∧
      frachtwertCent (some 700) 900 100 = 800 ∧ frachtwertCent none 900 100 = 1000 ∧
      versicherteFrachtCent none none 1000 600 = 1000 ∧ versicherteFrachtCent (some .netto) none 1000 600 = 600 ∧
      versicherteFrachtCent (some .brutto) none 1000 600 = 1000 ∧
      versicherteFrachtCent none (some 300) 1000 600 = 300 ∧ versicherteFrachtCent none (some 1500) 1000 600 = 1000 ∧
      hinRueckCent 1001 = ((500, 501), (500, 501)) ∧ hinRueckCent 1000 = ((500, 500), (500, 500)) := by decide

/-- **Befund (§ 799):** Kosten bis an Bord immer, Fracht und Reisekosten nur bei Vereinbarung. -/
theorem gueter_799 :
    gueterwertCent 1000 100 20 300 false none = 1120 ∧ gueterwertCent 1000 100 20 300 true none = 1420 ∧
      gueterwertCent 1000 100 20 300 true (some 5) = 5 ∧
      taxeUeberWertCent (gueterwertCent 1000 100 20 300 false none) 1500 = 380 ∧
      taxeUeberWertCent (gueterwertCent 1000 100 20 300 true none) 1500 = 80 ∧
      taxeUeberWertCent (gueterwertCent 1000 100 20 300 true (some 1400)) 1500 = 100 := by decide

/-- **Befund (§ 801):** Nur bei Abrede; 10 % Gewinn, 2 % Provision, von der Taxe, sonst vom Güterwert. -/
theorem gewinn_801 :
    mitversichertCent .imaginaererGewinn false none (some 100000) 50000 = (0, 0) ∧
      mitversichertCent .imaginaererGewinn true none (some 100000) 50000 = (10000, 10000) ∧
      mitversichertCent .imaginaererGewinn true none none 50000 = (5000, 5000) ∧
      mitversichertCent .provision true none (some 100000) 50000 = (2000, 2000) ∧
      mitversichertCent .provision true none none 55 = (1, 2) ∧
      mitversichertCent .imaginaererGewinn true (some 7) (some 100000) 50000 = (7, 7) := by decide

/-- **Befund (§ 802, § 803):** Im Zweifel ist die Summe die Taxe; bei Bodmerei ohne Angabe alle drei, und nur der Versicherer kann sich darauf berufen, wenn nicht alle verbodmet sind. -/
theorem zweifel_802_803 :
    taxeBeiSelbstaendigemGewinnCent true none 900 .nein = some 900 ∧
      taxeBeiSelbstaendigemGewinnCent true none 900 .offen = some 900 ∧
      taxeBeiSelbstaendigemGewinnCent true none 900 .ja = none ∧
      taxeBeiSelbstaendigemGewinnCent false none 900 .nein = none ∧
      taxeBeiSelbstaendigemGewinnCent false (some 5) 900 .nein = some 5 ∧
      angenommeneGegenstaende none = [.schiff, .fracht, .ladung] ∧ angenommeneGegenstaende (some [.schiff]) = [.schiff] ∧
      darfSichAufAnnahmeBerufen .versicherer .nein = .ja ∧ darfSichAufAnnahmeBerufen .anderer .nein = .nein ∧
      darfSichAufAnnahmeBerufen .anderer .ja = .ja ∧ darfSichAufAnnahmeBerufen .anderer .offen = .offen := by decide

end AustrianLawLean.UGB.SeeversicherungWert
