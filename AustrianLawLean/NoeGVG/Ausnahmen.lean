import AustrianLawLean.NoeGVG.Genehmigung
import AustrianLawLean.Grundlagen.Datum

/-!
# NÖ GVG 2007: Geltungsbereich, land- und forstwirtschaftliches Grundstück, weitere Ausnahmen (§§ 2, 3 Z 1, 4 Abs 2, 5 Abs 1 Z 1 und 2)

Fassung: RIS, NÖ Grundverkehrsgesetz 2007 (NÖ GVG), Gesetzesnummer `20001061`, CC BY 4.0. Dokumentnummern:
§ 2 (`LNO40012332`), § 3 (`LNO40041027`, in Kraft seit 7. Mai 2019), § 4 (`LNO40041028`), § 5 (`LNO40041029`, seit
7. Mai 2019).

Zitate (wörtlich, RIS):
* **§ 2:** „Dieses Gesetz gilt für Rechtsgeschäfte unter Lebenden über den Erwerb von Rechten an 1. land- und
  forstwirtschaftlichen Grundstücken, sowie an den dem land- und forstwirtschaftlichen Betrieb dienenden Wohngebäuden und
  Wirtschaftsbauwerken oder Teilen dieser Bauwerke; 2. allen Grundstücken sowie an Bauwerken oder Teilen von Bauwerken,
  wie Wohnungen, wenn ausländische Personen Rechte erwerben.“
* **§ 3 Z 1:** „ein Grundstück, das im Flächenwidmungsplan als Grünland/Land- und Forstwirtschaft oder als
  Grünland/Land- und forstwirtschaftliche Hofstelle oder als Grünland/Freihaltefläche gewidmet ist, wenn es gegenwärtig
  zu einem land- und forstwirtschaftlichen Betrieb gehört oder land- und forstwirtschaftlich genutzt ist.“ „Eine
  Aussetzung der land- und forstwirtschaftlichen Bewirtschaftung“ eines Grundstücks
  „beendet die Eigenschaft als land- und forstwirtschaftliches Grundstück solange nicht, als dieses nicht rechtmäßig
  einem anderen Zweck zugeführt wird.“
  „Kein land- und forstwirtschaftliches Grundstück ist ein Grundstück, das im Eisenbahnbuch eingetragen ist.“
* **§ 4 Abs 2:** „wenn durch sie derselbe wirtschaftliche Zweck erreicht wird, wie durch ein in Abs. 1 angeführtes
  Rechtsgeschäft (Umgehungsgeschäfte).“
* **§ 5 Abs 1 Z 1:** „Eigentum nach § 13 (Abschreibung geringwertiger Trennstücke) oder § 15 (Sonderbestimmungen für die
  Verbücherung von Straßen-, Weg-, Eisenbahn- und Wasserbauanlagen) des Liegenschaftsteilungsgesetzes, BGBl. Nr. 3/1930
  in der Fassung BGBl. I Nr. 190/2013, übertragen wird“
* **§ 5 Abs 1 Z 2:** „das Rechtsgeschäft ausschließlich die Einräumung von Geh-, Fahr-, Bringungs- oder Leitungsrechten,
  Gebäudedienstbarkeiten oder agrarbehördlich regulierte Nutzungsrechte zum Inhalt hat“

## Geltungsbeginn

Die Funktionen mit `stichtag` (Tag des Vertragsabschlusses) sagen vor dem 7. Mai 2019 `none` (§ 39 Abs 3: für früher
geschlossene Geschäfte gilt die frühere Fassung).

## Rechtsprechung

Keine zu den hier modellierten Ausnahmen gefunden. Abgefragt am 28. 12. 2026, ‚GVG NÖ 2007 §5‘: VwGH kein Treffer; LVwG
Niederösterreich zwei Entscheidungen, eine zu § 5 Abs 1 Z 5 (LVwG-AV-868/001-2016), eine zur Grundversorgung
(LVwG-AV-634/001-2016). OGH nicht abgefragt; zu §§ 2 bis 4 nicht gesucht.

## Lesarten

* § 3 Z 1: Die Widmung ist auch bei ausgesetzter Bewirtschaftung nötig. Ein Grundstück, das nie zu einem Betrieb gehörte
  und nie land- und forstwirtschaftlich genutzt wurde, wird durch eine „Aussetzung“ nicht erfasst.
* § 5 Abs 1 Z 1 spricht von Eigentum; er wirkt nur bei Eigentumsübertragung.

## Nicht modelliert

* § 2 Z 1: ob ein Wohngebäude oder Bauwerk dem Betrieb dient (`Objekt.betriebsgebaeude` ist Eingabe).
* § 3 Z 2 bis 6 (Landwirt, Betrieb, Interessent, Grundbesitz, ausländische Personen): `NoeGVG.Erwerber` und
  `NoeGVG.Auslaender`.
* § 14: die Feststellung der Grundverkehrsbehörde, ob ein land- und forstwirtschaftliches Grundstück vorliegt. Liegt
  eine vor, gilt sie, nicht `landForst`.
* @nicht-modelliert 20001061/p4/abs1: genehmigungspflichtige Rechtsgeschäfte, in `NoeGVG.Genehmigung`.
* @nicht-modelliert 20001061/p5/abs2: Verbot von Umgehungshandlungen zur Erschleichung der Ausnahmen; ob eine vorliegt, ist Sache der
  Behörde. Die Eingaben der Ausnahmen setzen voraus, dass sie nicht erschlichen sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3 Z 1, 4 Abs 2, 5 Abs 1 Z 1 und 2 NÖ GVG 2007 | `teilung_nur_eigentum`, `dienstbarkeit_nicht_bei_eigentum`

namespace AustrianLawLean.NoeGVG.Ausnahmen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung

/-- Beginn der modellierten Fassungen der §§ 3 und 5. -/
def abFassung : Datum := ⟨2019, 5, 7⟩

/-! ## § 3 Z 1: land- und forstwirtschaftliches Grundstück -/

/-- Flächenwidmung nach § 3 Z 1. -/
inductive Widmung where
  | gruenlandLuF
  | hofstelle
  | freihalteflaeche
  | andere
  deriving DecidableEq, Repr

/-- Wie das Grundstück jetzt genutzt wird. -/
inductive Nutzung where
  /-- Gehört zu einem Betrieb oder ist land- und forstwirtschaftlich genutzt. -/
  | betriebOderGenutzt
  /-- Die Bewirtschaftung ist ausgesetzt; `andererZweck`: es wurde rechtmäßig einem anderen Zweck zugeführt. -/
  | ausgesetzt (andererZweck : Bool)
  /-- Gehörte nie zu einem Betrieb und wurde nie genutzt. -/
  | nie
  deriving DecidableEq, Repr

/-- § 3 Z 1: Ist das Grundstück land- und forstwirtschaftlich? `none` vor dem 7. Mai 2019.

    @key p3/z1 -/
def landForst (stichtag : Datum) (w : Widmung) (n : Nutzung) (eisenbahnbuch : Bool) : Option Bool :=
  if Datum.lt stichtag abFassung then none
  else some (!eisenbahnbuch && w != .andere && (match n with
    | .betriebOderGenutzt => true
    | .ausgesetzt andererZweck => !andererZweck
    | .nie => false))

/-- Ein Grundstück im Eisenbahnbuch ist nie land- und forstwirtschaftlich, gleich wie es gewidmet und genutzt ist
    (ausgewiesen: folgt unmittelbar aus der Definition). -/
theorem eisenbahn_nie_noe (stichtag : Datum) (w : Widmung) (n : Nutzung) (hs : Datum.lt stichtag abFassung = false) :
    landForst stichtag w n true = some false := by
  simp [landForst, hs]

/-- Das Aussetzen der Bewirtschaftung ändert nichts, solange kein anderer Zweck rechtmäßig begonnen hat (ausgewiesen:
    folgt unmittelbar aus der Definition). -/
theorem aussetzung_endet_nicht (stichtag : Datum) (w : Widmung) (e : Bool) :
    landForst stichtag w (.ausgesetzt false) e = landForst stichtag w .betriebOderGenutzt e := by
  simp [landForst]

example : landForst ⟨2026, 1, 1⟩ .gruenlandLuF .betriebOderGenutzt false = some true
    ∧ landForst ⟨2026, 1, 1⟩ .hofstelle (.ausgesetzt false) false = some true
    ∧ landForst ⟨2026, 1, 1⟩ .freihalteflaeche (.ausgesetzt true) false = some false
    ∧ landForst ⟨2026, 1, 1⟩ .andere .betriebOderGenutzt false = some false
    ∧ landForst ⟨2026, 1, 1⟩ .gruenlandLuF .nie false = some false
    ∧ landForst ⟨2019, 5, 6⟩ .gruenlandLuF .betriebOderGenutzt false = none
    ∧ landForst ⟨2019, 5, 7⟩ .gruenlandLuF .betriebOderGenutzt false = some true := by decide

/-! ## § 2: Geltungsbereich -/

/-- Worüber das Rechtsgeschäft Rechte erwirbt. -/
structure Objekt where
  /-- § 2 Z 1: ein land- und forstwirtschaftliches Grundstück. -/
  lufGrundstueck : Bool
  /-- § 2 Z 1: Wohngebäude oder Wirtschaftsbauwerk (oder Teil), das dem land- und forstwirtschaftlichen Betrieb dient. -/
  betriebsgebaeude : Bool
  /-- § 2 Z 2: eine ausländische Person erwirbt, die nicht nach § 15 gleichgestellt ist (etwa nach Unionsrecht). -/
  auslaendisch : Bool
  deriving Repr

/-- § 2: Gilt das Gesetz für das Rechtsgeschäft unter Lebenden?

    @key p2/t1
    @key p2/z1
    @key p2/z2 -/
def giltFuer (o : Objekt) : Bool := o.lufGrundstueck || o.betriebsgebaeude || o.auslaendisch

/-- Nicht gleichgestellte ausländische Personen (§ 15) sind mit jedem Grundstück und jeder Wohnung erfasst (ausgewiesen:
    folgt aus der Definition). -/
theorem auslaender_immer (o : Objekt) (h : o.auslaendisch = true) : giltFuer o = true := by
  simp [giltFuer, h]

example : giltFuer { lufGrundstueck := false, betriebsgebaeude := false, auslaendisch := false } = false
    ∧ giltFuer { lufGrundstueck := false, betriebsgebaeude := true, auslaendisch := false } = true
    ∧ giltFuer { lufGrundstueck := false, betriebsgebaeude := false, auslaendisch := true } = true := by decide

/-! ## § 5 Abs 1 Z 1 und 2 -/

/-- Die Tatsachen der Z 1 und 2. -/
structure Zusatz where
  /-- Z 1: Eigentum geht nach § 13 oder § 15 Liegenschaftsteilungsgesetz über. -/
  liegenschaftsteilung : Bool
  /-- Z 2: ausschließlich Wege-, Leitungsrechte, Gebäudedienstbarkeiten oder agrarbehördlich regulierte Nutzungsrechte. -/
  nurDienstbarkeiten : Bool
  deriving Repr

/-- § 5 Abs 1 Z 1 und 2; Z 1 nur bei Eigentum, Z 2 nie bei Eigentum (eine Übertragung ist nicht ‚ausschließlich die
    Einräumung‘ solcher Rechte).

    @key p5/abs1/z1
    @key p5/abs1/z2 -/
def weitereAusnahme (art : Genehmigung.Art) (z : Zusatz) : Bool :=
  (art == .eigentum && z.liegenschaftsteilung) || (art != .eigentum && z.nurDienstbarkeiten)

/-- `NoeGVG.Genehmigung.ergebnis` mit den Ausnahmen der Z 1 und 2 davor. `none` vor dem 7. Mai 2019. -/
def ergebnis (stichtag : Datum) (r : Genehmigung.Rechtsgeschaeft) (z : Zusatz) (w : Genehmigung.Wertungen) :
    Option Genehmigung.Ergebnis :=
  if Datum.lt stichtag abFassung then none
  else some (if weitereAusnahme r.art z then .frei else Genehmigung.ergebnis r w)

/-- Ausgewiesen (folgt unmittelbar aus den Definitionen): Steht eine der Ausnahmen fest, sind die Wertungen des § 6 ohne Bedeutung. -/
theorem ausnahme_macht_frei_noe (stichtag : Datum) (r : Genehmigung.Rechtsgeschaeft) (z : Zusatz) (w : Genehmigung.Wertungen)
    (hs : Datum.lt stichtag abFassung = false) (h : weitereAusnahme r.art z = true) :
    ergebnis stichtag r z w = some .frei := by
  simp [ergebnis, hs, h]

/-- Z 1 wirkt bei einer Überlassung zur Nutzung nicht. -/
theorem teilung_nur_eigentum (z : Zusatz) (h : z.nurDienstbarkeiten = false) : weitereAusnahme .nutzung z = false := by
  have e : (Genehmigung.Art.nutzung == Genehmigung.Art.eigentum) = false := by decide
  simp [weitereAusnahme, h, e]

/-- Bei einer Eigentumsübertragung hilft Z 2 nicht. -/
theorem dienstbarkeit_nicht_bei_eigentum (z : Zusatz) (h : z.liegenschaftsteilung = false) :
    weitereAusnahme .eigentum z = false := by
  simp [weitereAusnahme, h]

/-- Ein Acker von 5 000 m² (außerhalb des Weinbaus) ohne andere Ausnahme. -/
def musterAcker : Genehmigung.Rechtsgeschaeft :=
  { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
    angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 5000, weinbauflur := false, ueberlassungM2 := 0,
    agrarbehoerde := false }

example : ergebnis ⟨2026, 1, 1⟩ musterAcker { liegenschaftsteilung := true, nurDienstbarkeiten := false }
    { preisUeberhoeht := .ja } = some .frei := ausnahme_macht_frei_noe _ _ _ _ (by decide) (by decide)

example : ergebnis ⟨2026, 1, 1⟩ musterAcker { liegenschaftsteilung := false, nurDienstbarkeiten := false }
    {} = some .offen := by decide

example : weitereAusnahme .eigentum { liegenschaftsteilung := true, nurDienstbarkeiten := false } = true
    ∧ weitereAusnahme .nutzung { liegenschaftsteilung := true, nurDienstbarkeiten := false } = false
    ∧ weitereAusnahme .nutzung { liegenschaftsteilung := false, nurDienstbarkeiten := true } = true := by decide

/-! ## § 4 Abs 2: Umgehungsgeschäfte -/

/-- § 4 Abs 2: Braucht ein anderes Rechtsgeschäft über ein land- und forstwirtschaftliches Grundstück eine Genehmigung?
    Ob es „derselbe wirtschaftliche Zweck“ ist, der erreicht wie eine Übertragung oder Überlassung, ist eine Wertung.
    `ausgenommen`: eine Ausnahme des § 5 Abs 1 steht fest; sie befreit auch das Umgehungsgeschäft, weil es ein
    Rechtsgeschäft nach § 4 ist.

    @key p4/abs2 -/
def anderesGeschaeftPflichtig (lufGrundstueck ausgenommen : Bool) (selberZweck : Wertung) : Wertung :=
  if !lufGrundstueck || ausgenommen then .nein else selberZweck

/-- Ausgewiesen (folgt unmittelbar aus den Definitionen): Eine feststehende Ausnahme befreit auch dann, wenn der Zweck noch offen ist. -/
theorem ausnahme_auch_bei_umgehung (l : Bool) (z : Wertung) : anderesGeschaeftPflichtig l true z = .nein := by
  cases l <;> rfl

/-- Ohne land- und forstwirtschaftliches Grundstück greift auch die Umgehungsregel nicht. -/
theorem ohne_luf_kein_umgehungsfall (a : Bool) (z : Wertung) : anderesGeschaeftPflichtig false a z = .nein := rfl

example : anderesGeschaeftPflichtig true false .ja = .ja ∧ anderesGeschaeftPflichtig true false .offen = .offen
    ∧ anderesGeschaeftPflichtig true true .ja = .nein ∧ anderesGeschaeftPflichtig false false .ja = .nein := by decide

end AustrianLawLean.NoeGVG.Ausnahmen
