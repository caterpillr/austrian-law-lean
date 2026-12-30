import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Heizungs-, Lüftungs- und Klimaanlagengesetz 2015 (WHLKG 2015): Strafbestimmungen (§ 34)

Fassung: RIS, Gesamtfassung am 29. Dezember 2026 (Gesetzesnummer 20000505). § 34 (`LWI40018237`, seit 15. Juli 2026). Die
Fassungen ab 19. Dezember 2017 (`LWI40012094`, `LWI40013220`, `LWI40014762`) nennen dieselben Höchststrafen; geändert haben sich
die Tatbestände der Z 3 und, seit dem 1. Jänner 2019, der Ausschluss des § 33a VStG (Abs 4).

Zitate (wörtlich, gekürzt mit […]):
* **§ 34 Abs 1 Z 5** (`LWI40018237`): „den Vorschriften der §§ 20 bis 26 und 30 dieses Gesetzes zuwiderhandelt oder die auf Grund
  dieses Gesetzes in Bescheiden vorgeschriebenen Bedingungen, Befristungen und Auflagen nicht einhält,“
* **§ 34 Abs 2** (`LWI40018237`): „Verwaltungsübertretungen nach Abs. 1 werden mit Geldstrafen bis zu 21 000 Euro bestraft; für
  den Fall der Uneinbringlichkeit der Geldstrafe ist eine Ersatzfreiheitsstrafe bis zu sechs Wochen festzusetzen.“
* **§ 34 Abs 3** (`LWI40018237`): „Wer die Verwaltung eines Gebäudes oder einer Liegenschaft ausübt, ist für die Verletzung der
  der Eigentümerin oder dem Eigentümer durch dieses Gesetz oder bescheidmäßig auferlegten Pflichten an dessen Stelle
  verantwortlich, wenn die Tat ohne Veranlassung und Vorwissen der Eigentümerin oder des Eigentümers begangen wurde.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Geltungsbeginn

Modelliert ist der Rechtsstand ab dem 19. Dezember 2017. Für eine Tat davor liefert `strafrahmen` `none`. Nach § 1 Abs 2 VStG gilt
für die Strafe die Fassung zur Tatzeit, außer die neue ist für den Täter günstiger; die Höchststrafe ist in allen gelesenen
Fassungen gleich.

Für die am 15. Juli 2026 anhängigen Verfahren gelten nach Art V des LGBl. Nr. 25/2026 die bisherigen Bestimmungen; `genannt`
setzt voraus, dass kein solches Verfahren vorliegt.

## Allgemeines Verwaltungsstrafrecht

Verfolgungsverjährung nach § 31 Abs 1 VStG (ein Jahr) und die übrigen Regeln des VStG gelten; sie sind hier nicht abgebildet. § 33a
VStG („Beraten“ statt Strafen) ist nach Abs 4 ausgeschlossen.

## Rechtsprechung

Am 30. Dezember 2026 abgefragt: VwGH (Norm ‚WHLKG‘, Norm ‚WHeizG‘, Volltext), LVwG (Norm ‚WHLKG‘, Volltext), VfGH (Norm
‚WHLKG‘): jeweils keine Treffer. Dieses Modul trifft keine Rechtsprechungsaussage.

## Befunde

* Die Höchststrafe ist seit 2017 unverändert: 21 000 Euro, Ersatzfreiheitsstrafe bis zu sechs Wochen (`whlkg_strafe_hoechstens`).
* Die Z 1 bis 5 des § 34 Abs 1 nennen § 12 (Errichtung und Anzeigen), § 14 (Betrieb), § 14a Abs 1, § 14b (Gebäudeautomatisierung)
  und § 14c (Gebäudedaten) nicht. Das ist aus der Tabelle `genannt` abgelesen, die den Wortlaut wiedergibt (`ungenannte_pflichten`). Die Nichterfüllung eines rechtskräftigen Auftrags (Z 7) und von Bescheidauflagen (Z 5) bleibt davon
  unberührt. Das Verbot bestimmter Brennstoffe (§ 19) wird über § 20 Abs 1 Z 3 erfasst.

## Nicht modelliert

* Die Tatbestände des Abs 1 Z 4, 6 und 7 (Bescheide, unbefugte Überprüfung, rechtskräftige Aufträge), Abs 3 Satz 2 (Mitverantwortung bei mangelnder Sorgfalt).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: § 34 Abs 1 bis 3 WHLKG 2015 | `whlkg_strafe_hoechstens`, `verwaltung_an_stelle`, `ungenannte_pflichten`

namespace AustrianLawLean.WHLKG.Strafen

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Der Strafrahmen: Geldstrafe in Cent, Ersatzfreiheitsstrafe in Wochen. -/
structure Rahmen where
  geldHoechstCent : Nat
  ersatzWochen : Nat
  deriving DecidableEq, Repr

/-- Beginn des modellierten Rechtsstands. -/
def giltAb : Datum := ⟨2017, 12, 19⟩

/-- § 34 Abs 2: bis zu 21 000 Euro, Ersatzfreiheitsstrafe bis zu sechs Wochen; für eine Tat vor dem 19. Dezember 2017 `none`.
@key 20000505/p34/abs2
@nicht-modelliert 20000505/p34/abs3/satz2: Mitverantwortung bei mangelnder Sorgfalt in Auswahl oder Aufsicht, eine Wertung ohne Maß
@nicht-modelliert 20000505/p34/abs4: Ausschluss des § 33a VStG, keine eigene Rechnung -/
def strafrahmen (tat : Datum) : Option Rahmen :=
  if Datum.lt tat giltAb then none else some ⟨2100000, 6⟩

/-- Ist eine verhängte Strafe im Rahmen? `none` vor dem Stichtag. -/
def imRahmen (tat : Datum) (geldCent wochen : Nat) : Option Bool :=
  (strafrahmen tat).map (fun r => decide (geldCent ≤ r.geldHoechstCent) && decide (wochen ≤ r.ersatzWochen))

/-- Wer verantwortlich ist, wenn eine Pflicht der Eigentümerin oder des Eigentümers verletzt wird. -/
inductive Verantwortlich where
  | verwaltung
  | nichtNachAbs3
  deriving DecidableEq, Repr

/-- § 34 Abs 3 Satz 1: Die Hausverwaltung haftet an Stelle der Eigentümerin, wenn die Tat ohne deren Veranlassung und ohne ihr
Vorwissen begangen wurde. Sonst sagt Satz 1 nichts über die Verantwortung.
@key 20000505/p34/abs3/satz1 -/
def anStelle (verwaltet veranlasstDurchEigentuemer vorwissenDesEigentuemers : Bool) : Verantwortlich :=
  if verwaltet && !veranlasstDurchEigentuemer && !vorwissenDesEigentuemers then .verwaltung else .nichtNachAbs3

/-- Vorschriften des Gesetzes, die eine Pflicht oder ein Verbot enthalten. -/
inductive Vorschrift where
  | p3
  | p11a
  | p11iAbs1
  | p12
  | p14
  | p14aAbs1
  | p14aAbs3
  | p14b
  | p14c
  | p20
  | p20a
  | p21
  | p22
  | p22a
  | p23
  | p23a
  | p24
  | p25
  | p26
  | p30
  deriving DecidableEq, Repr

/-- § 34 Abs 1 Z 1, 2, 3 und 5: Ist die Verletzung dieser Vorschrift unmittelbar genannt? Stand seit 15. Juli 2026, davor `none`.
@key 20000505/p34/abs1 -/
def genannt (tat : Datum) (v : Vorschrift) : Option Bool :=
  if Datum.lt tat ⟨2026, 7, 15⟩ then none else some
    (match v with
    | .p12 | .p14 | .p14aAbs1 | .p14b | .p14c => false
    | _ => true)

/-! ## Sätze -/

/-- Seit dem 19. Dezember 2017 ist jede Geldstrafe über 21 000 Euro außerhalb des Rahmens. -/
theorem whlkg_strafe_hoechstens (tat : Datum) (g w : Nat) (ht : Datum.lt tat giltAb = false) (h : 2100000 < g) :
    imRahmen tat g w = some false := by
  have : ¬ g ≤ 2100000 := by omega
  simp [imRahmen, strafrahmen, ht, this]

example : imRahmen ⟨2026, 12, 29⟩ 2100001 0 = some false := whlkg_strafe_hoechstens _ _ _ (by decide) (by omega)

/-- Die Grenzen des Rahmens: 21 000 Euro und sechs Wochen sind noch zulässig. -/
theorem whlkg_rahmen_grenzen :
    imRahmen ⟨2026, 12, 29⟩ 2100000 6 = some true ∧ imRahmen ⟨2026, 12, 29⟩ 2100000 7 = some false ∧
    imRahmen ⟨2017, 12, 19⟩ 1 1 = some true ∧ imRahmen ⟨2017, 12, 18⟩ 1 1 = none := by
  decide

/-- Die Verwaltung haftet an Stelle der Eigentümerin nur ohne Veranlassung und ohne Vorwissen. -/
theorem verwaltung_an_stelle :
    anStelle true false false = .verwaltung ∧ anStelle true true false = .nichtNachAbs3 ∧
    anStelle true false true = .nichtNachAbs3 ∧ anStelle false false false = .nichtNachAbs3 := by
  decide

/-- Abgelesen aus `genannt`: §§ 12, 14, 14a Abs 1, 14b und 14c sind in den Z 1 bis 5 nicht genannt, § 14a Abs 3 und die
Überprüfungspflichten schon. -/
theorem ungenannte_pflichten :
    let t : Datum := ⟨2026, 12, 30⟩
    genannt t .p12 = some false ∧ genannt t .p14 = some false ∧ genannt t .p14aAbs1 = some false ∧
    genannt t .p14b = some false ∧ genannt t .p14c = some false ∧
    genannt t .p14aAbs3 = some true ∧ genannt t .p22a = some true ∧ genannt t .p20 = some true ∧
    genannt ⟨2026, 7, 14⟩ .p20 = none := by decide

end AustrianLawLean.WHLKG.Strafen
