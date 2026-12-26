import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.NoeGVG.Erwerber

/-!
# K-GVG 2002: Grundstücksbegriff, Freizeitwohnsitz, Angehörige, Landwirt, Aufstockung (§§ 3, 5, 5a, 10)

Fassung: RIS, Kärntner Grundverkehrsgesetz 2002, Gesetzesnummer 20000167, abgefragt am 26. Dezember 2026.
Dokumentnummern: § 3 (`LKT40016619`, ab 1. Jänner 2022), § 4 (`LKT40004063`), § 5 (`LKT40004064`, ab 1. April 2004),
§ 5a (`LKT40007464`, ab 1. September 2012), § 10 (`LKT40007466`, ab 1. September 2012).

Zitate (wörtlich, RIS):
* **§ 3 Abs 1 lit a (Auszug):** „Grundstücke, die im Flächenwidmungsplan für die Land- und Forstwirtschaft oder als Grünland -
  Erholung, ohne dass eine spezifische Erholungsnutzung festgelegt ist (§ 27 Abs. 2 Z 3 K-ROG 2021), bestimmt sind,
  sofern diese 1. zu einem land- oder forstwirtschaftlichen Betrieb gehören oder 2. land- oder forstwirtschaftlich genutzt
  sind oder 3. land- oder forstwirtschaftlich genutzt waren und weiterhin land- oder forstwirtschaftlich nutzbar sind“;
  lit b: Dorfgebiet mit land- oder forstwirtschaftlichen Wohn- oder Wirtschaftsgebäuden; lit c: nicht unter lit a oder b
  fallende Grundstücke, die zusammen mit solchen Gegenstand eines Rechtsgeschäftes sind und den Voraussetzungen der lit a
  Z 1, 2 oder 3 entsprechen.
* **§ 3 Abs 2 (Auszug):** „Keine land- oder forstwirtschaftlichen Grundstücke sind jedenfalls: a) Baugrundstücke, und zwar 1.
  alle bebauten oder in einem Flächenwidmungsplan als zur Bebauung bestimmten Grundstücke, sofern nicht ein Fall nach
  Abs. 1 lit. b vorliegt“, „und 2. alle tatsächlich mit Gebäuden, die für Wohnzwecke geeignet sind, bebauten Grundstücke
  außerhalb des in einem Flächenwidmungsplan ausgewiesenen Baulandes, soweit es sich nicht um land- oder
  forstwirtschaftliche Grundstücke (Abs. 1) handelt“; lit b: Grundstücke im Eisenbahnbuch.
* **§ 5 Abs 2:** „Die Nutzung als Freizeitwohnsitz ist jedenfalls auch dann anzunehmen, wenn ein Wohnsitz im Sinne des § 4
  nicht vorliegt oder wenn keine unbedingte Notwendigkeit an einer Wohnnutzung besteht.“
* **§ 5 Abs 3:** „Die Begründung eines Freizeitwohnsitzes liegt jedenfalls nicht vor bei der Wohnsitznahme in
  Gastgewerbebetrieben oder in Wohnräumen, die im Rahmen der Privatzimmervermietung vermietet werden.“
* **§ 5a Abs 1:** „Angehörige im Sinne dieses Gesetzes sind a) der Ehegatte; b) die Verwandten in gerader Linie und die
  Verwandten zweiten, dritten und vierten Grades in der Seitenlinie; c) die Verschwägerten in gerader Linie und die
  Verschwägerten zweiten Grades in der Seitenlinie; d) die Wahleltern und Wahlkinder und die Pflegeeltern und
  Pflegekinder; e) der eingetragene Partner.“
* **§ 10 Abs 4:** „Als Landwirt im Sinne dieses Gesetzes ist anzusehen, wer einen land- oder forstwirtschaftlichen Betrieb als
  selbständige Wirtschaftseinheit allein oder zusammen mit Angehörigen oder landwirtschaftlichen Dienstnehmern
  bewirtschaftet und daraus seinen Lebensunterhalt oder den seiner Angehörigen zur Gänze, vorwiegend oder doch zu einem
  Teil bestreitet (bäuerlicher Voll-, Zu- oder Nebenerwerbsbetrieb). Als Landwirt gilt auch, wer nach Erwerb des Betriebes
  oder von Grundstücken in gleicher Weise tätig sein will, sofern er auf Grund praktischer Tätigkeit oder fachlicher
  Ausbildung die hiezu erforderlichen Fähigkeiten besitzt.“
* **§ 10 Abs 2 lit b:** „der Rechtserwerber kein Landwirt im Sinne des Abs. 4 ist, es sei denn, dass bei einer Beurteilung
  nach lit. l kein Versagungsgrund vorliegt“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 26. Dezember 2026 (`ris.py judikatur`, VwGH, Norm ‚GVG Krnt 2002 §3‘: 1 Rechtssatz; ‚GVG Krnt 2002 §10‘: 9
Rechtssätze).

* VwGH 14. November 2016, Ra 2016/11/0124 (ECLI:AT:VWGH:2016:RA2016110124.L01): Für § 3 Abs 1 kommt es auf die Widmung im
  Flächenwidmungsplan an, nicht auf eine abweichende tatsächliche Nutzung (`Grundstueck.widmung`).

Zu § 10 Abs 2 lit b und l und zu Abs 4 ist darunter kein Rechtssatz; VwGH Ra 2025/11/0108 (24. März 2026) betrifft Abs 1
und Abs 2 lit e und ist hier nicht abgebildet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* § 3 Abs 2 lit a Z 1 nimmt ‚alle bebauten‘ Grundstücke außer den Fällen der lit b aus; Z 2 nimmt mit Wohngebäuden bebaute
  Grundstücke außerhalb des Baulandes nur aus, soweit sie nicht nach Abs 1 land- oder forstwirtschaftlich sind. Liest man
  Z 1 wörtlich, bleibt für diese Ausnahme kein Raum. `landForstGrundstueck` sagt für bebaute Grundstücke, die Abs 1
  erfüllen, `offen`.

## Geltungsbeginn

`none` vor der jeweiligen Fassung: § 3 vor dem 1. Jänner 2022, §§ 5a und 10 vor dem 1. September 2012.

## Befunde

* **Ein Teil genügt, anders als in Niederösterreich (`ktn_eines_von_beiden`,
  `ktn_ausbildung_oder_teil`):** Praktische Tätigkeit oder fachliche Ausbildung reicht für den künftigen Landwirt, und
  vom Betrieb muss er nur ‚zu einem Teil‘ leben.
* **Cousins sind Angehörige, Lebensgefährten nicht (`cousin_angehoerig`, `lebensgefaehrte_nicht`):** § 5a nennt den vierten Grad der Seitenlinie,
  nicht aber Lebensgefährten.
* **Gastgewerbe ist nie Freizeitwohnsitz (`gastgewerbe_nie`).**

## Nicht modelliert

* § 4 (Wohnsitz) ist Eingabe.
* § 10 Abs 2 lit a, c, d, f bis k (Wertungen in `KGVG.Genehmigung`), die Preisgrenze der lit l (`KGVG.Verfahren`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 5a, 10 K-GVG | `ktn_eines_von_beiden`, `cousin_angehoerig`

namespace AustrianLawLean.KGVG.Erwerber

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Beginn der Fassung des § 3. -/
def paragraph3Ab : Datum := ⟨2022, 1, 1⟩

/-- Beginn der Fassung des § 5. -/
def paragraph5Ab : Datum := ⟨2004, 4, 1⟩

/-- Beginn der Fassung der §§ 5a und 10. -/
def paragraph10Ab : Datum := ⟨2012, 9, 1⟩

/-! ## § 3: land- oder forstwirtschaftliches Grundstück -/

/-- Widmung nach dem Flächenwidmungsplan. -/
inductive Widmung where
  /-- Für die Land- und Forstwirtschaft, oder Grünland Erholung ohne spezifische Erholungsnutzung. -/
  | landForst
  /-- Dorfgebiet. -/
  | dorfgebiet
  /-- Zur Bebauung bestimmt (Bauland), außer Dorfgebiet. -/
  | bauland
  /-- Andere Widmung. -/
  | sonstige
  deriving DecidableEq, Repr

/-- Tatsachen nach § 3. -/
structure Grundstueck where
  widmung : Widmung
  /-- Gehört zu einem land- oder forstwirtschaftlichen Betrieb (lit a Z 1). -/
  betriebszugehoerig : Bool
  /-- Wird land- oder forstwirtschaftlich genutzt (Z 2). -/
  genutzt : Bool
  /-- War so genutzt und ist weiterhin so nutzbar (Z 3). -/
  nutzbarGewesen : Bool
  /-- Es stehen land- oder forstwirtschaftliche Wohn- oder Wirtschaftsgebäude darauf. -/
  hofgebaeude : Bool
  /-- Bebaut (Abs 2 lit a Z 1). -/
  bebaut : Bool
  /-- Wird zusammen mit einem Grundstück nach lit a oder b Gegenstand des Rechtsgeschäfts (lit c). -/
  zusammenMitAoderB : Bool
  /-- Im Eisenbahnbuch (Abs 2 lit b). -/
  eisenbahnbuch : Bool
  deriving Repr

/-- § 3 Abs 1 lit a Z 1 bis 3. -/
def nutzungsmerkmal (g : Grundstueck) : Bool := g.betriebszugehoerig || g.genutzt || g.nutzbarGewesen

/-- § 3 Abs 1 lit b: Dorfgebiet mit land- oder forstwirtschaftlichen Gebäuden. -/
def litB (g : Grundstueck) : Bool := g.widmung == .dorfgebiet && g.hofgebaeude

/-- § 3 Abs 2: jedenfalls kein land- oder forstwirtschaftliches Grundstück, soweit zweifelsfrei: Eisenbahnbuch, zur
    Bebauung gewidmet oder Dorfgebiet ohne Hofgebäude. Abs 2 lit a Z 2 (Wohngebäude außerhalb des Baulandes) nimmt nichts
    weg, was nicht schon Z 1 erfasst. -/
def ausgeschlossen (g : Grundstueck) : Bool :=
  g.eisenbahnbuch || ((g.widmung == .bauland || g.widmung == .dorfgebiet) && !litB g)

/-- § 3 Abs 1 lit a, b und c. -/
def absEins (g : Grundstueck) : Bool :=
  (g.widmung == .landForst && nutzungsmerkmal g) || litB g || (g.zusammenMitAoderB && nutzungsmerkmal g)

/-- § 3: land- oder forstwirtschaftliches Grundstück. Ein bebautes Grundstück, das Abs 1 erfüllt und kein Fall der lit b
    ist, bleibt `offen`: Abs 2 lit a Z 1 nimmt ‚alle bebauten‘ aus, Z 2 setzt dagegen voraus, dass ein bebautes Grundstück
    nach Abs 1 land- oder forstwirtschaftlich sein kann. `none` vor dem 1. Jänner 2022. -/
def landForstGrundstueck (stichtag : Datum) (g : Grundstueck) : Option Wertung :=
  if Datum.lt stichtag paragraph3Ab then none
  else some (if ausgeschlossen g || !absEins g then .nein else if g.bebaut && !litB g then .offen else .ja)

/-- Ein bebautes Grundstück außerhalb der lit b ist im Modell nie ohne Weiteres land- oder forstwirtschaftlich. -/
theorem bebaut_nie_ja (stichtag : Datum) (g : Grundstueck) (hb : g.bebaut = true) (hl : litB g = false) :
    landForstGrundstueck stichtag g ≠ some .ja := by
  unfold landForstGrundstueck
  split
  · simp
  · simp only [hb, hl]
    cases ausgeschlossen g || !absEins g <;> simp

/-- Muster: ein genutzter Acker. -/
def musterAcker : Grundstueck :=
  ⟨.landForst, false, true, false, false, false, false, false⟩

/-- Muster: eine bebaute Hofstelle im Dorfgebiet, betriebszugehörig. -/
def musterHofstelle : Grundstueck :=
  ⟨.dorfgebiet, true, false, false, true, true, false, false⟩

example : landForstGrundstueck ⟨2026, 1, 1⟩ musterHofstelle = some .ja := by decide
example : landForstGrundstueck ⟨2026, 1, 1⟩ musterAcker = some .ja := by decide
example : landForstGrundstueck ⟨2026, 1, 1⟩ { musterAcker with genutzt := false } = some .nein := by decide
example : landForstGrundstueck ⟨2026, 1, 1⟩ { musterAcker with genutzt := false, nutzbarGewesen := true } = some .ja := by
  decide
example : landForstGrundstueck ⟨2026, 1, 1⟩ { musterAcker with bebaut := true } = some .offen := by decide
example : landForstGrundstueck ⟨2026, 1, 1⟩ { musterAcker with bebaut := true } ≠ some .ja :=
  bebaut_nie_ja _ _ rfl (by decide)
example : landForstGrundstueck ⟨2026, 1, 1⟩ { musterAcker with widmung := .bauland } = some .nein := by decide
example : landForstGrundstueck ⟨2026, 1, 1⟩ { musterAcker with widmung := .sonstige } = some .nein := by decide
example : landForstGrundstueck ⟨2026, 1, 1⟩ { musterAcker with widmung := .sonstige, zusammenMitAoderB := true } =
    some .ja := by decide
example : landForstGrundstueck ⟨2026, 1, 1⟩ { musterAcker with eisenbahnbuch := true } = some .nein := by decide
example : landForstGrundstueck ⟨2021, 12, 31⟩ musterAcker = none := by decide

/-! ## § 5: Freizeitwohnsitz -/

/-- § 5 Abs 1 bis 3: Liegt ein Freizeitwohnsitz vor? `wohnsitz`: Wohnsitz im Sinne des § 4; `notwendig`: unbedingte
    Notwendigkeit an der Wohnnutzung. `none` vor dem 1. April 2004. -/
def freizeitwohnsitz (stichtag : Datum) (gastgewerbeOderPrivatzimmer : Bool) (wohnsitz notwendig : Wertung) : Option Wertung :=
  if Datum.lt stichtag paragraph5Ab then none
  else some (if gastgewerbeOderPrivatzimmer then .nein
    else Wertung.oder (Wertung.nicht wohnsitz) (Wertung.nicht notwendig))

/-- Wohnen im Gastgewerbe oder Privatzimmer ist nie Freizeitwohnsitz. -/
theorem gastgewerbe_nie (stichtag : Datum) (w n : Wertung) (ht : Datum.lt stichtag paragraph5Ab = false) :
    freizeitwohnsitz stichtag true w n = some .nein := by
  unfold freizeitwohnsitz
  simp [ht]

/-- Ein Wohnsitz ohne unbedingte Notwendigkeit gilt als Freizeitwohnsitz. -/
theorem ohne_notwendigkeit (stichtag : Datum) (w : Wertung) (ht : Datum.lt stichtag paragraph5Ab = false) :
    freizeitwohnsitz stichtag false w .nein = some .ja := by
  unfold freizeitwohnsitz
  simp [ht]
  cases w <;> rfl

example : freizeitwohnsitz ⟨2026, 1, 1⟩ true .nein .nein = some .nein := gastgewerbe_nie _ _ _ (by decide)
example : freizeitwohnsitz ⟨2026, 1, 1⟩ false .ja .nein = some .ja := ohne_notwendigkeit _ _ (by decide)
example : freizeitwohnsitz ⟨2026, 1, 1⟩ false .nein .ja = some .ja := by decide
example : freizeitwohnsitz ⟨2026, 1, 1⟩ false .ja .ja = some .nein := by decide
example : freizeitwohnsitz ⟨2026, 1, 1⟩ false .ja .offen = some .offen := by decide
example : freizeitwohnsitz ⟨2004, 3, 31⟩ false .ja .ja = none := by decide

/-! ## § 5a: Angehörige -/

/-- Verwandtschaftsverhältnis. -/
inductive Beziehung where
  | ehegatte
  | eingetragenerPartner
  | lebensgefaehrte
  /-- Verwandt in gerader Linie. -/
  | geradeLinie
  /-- Verwandt in der Seitenlinie im angegebenen Grad (Geschwister 2, Onkel und Neffe 3, Cousins 4). -/
  | seitenlinie (grad : Nat)
  /-- Verschwägert in gerader Linie. -/
  | schwaegerGerade
  /-- Verschwägert in der Seitenlinie im angegebenen Grad. -/
  | schwaegerSeite (grad : Nat)
  /-- Wahl- oder Pflegeeltern und -kinder. -/
  | wahlOderPflege
  | sonstige
  deriving DecidableEq, Repr

/-- § 5a Abs 1 und 2. Abs 2 überträgt lit c sinngemäß auf eingetragene Partner; das Modell behandelt diese Schwägerschaft
    über `schwaegerGerade` und `schwaegerSeite`. `none` vor dem 1. September 2012. -/
def angehoerig (stichtag : Datum) (b : Beziehung) : Option Bool :=
  if Datum.lt stichtag paragraph10Ab then none
  else some (match b with
    | .ehegatte | .eingetragenerPartner | .geradeLinie | .schwaegerGerade | .wahlOderPflege => true
    | .seitenlinie n => decide (2 ≤ n ∧ n ≤ 4)
    | .schwaegerSeite n => decide (n = 2)
    | .lebensgefaehrte | .sonstige => false)

/-- Cousins (vierter Grad) sind Angehörige, Verwandte fünften Grades nicht. -/
theorem cousin_angehoerig (stichtag : Datum) (ht : Datum.lt stichtag paragraph10Ab = false) :
    angehoerig stichtag (.seitenlinie 4) = some true ∧ angehoerig stichtag (.seitenlinie 5) = some false := by
  unfold angehoerig
  simp [ht]

example : angehoerig ⟨2026, 1, 1⟩ (.seitenlinie 4) = some true := (cousin_angehoerig _ (by decide)).1
example : angehoerig ⟨2026, 1, 1⟩ (.schwaegerSeite 2) = some true := by decide
example : angehoerig ⟨2026, 1, 1⟩ (.schwaegerSeite 3) = some false := by decide
example : angehoerig ⟨2026, 1, 1⟩ .lebensgefaehrte = some false := by decide
example : angehoerig ⟨2026, 1, 1⟩ .eingetragenerPartner = some true := by decide
example : angehoerig ⟨2012, 8, 31⟩ .ehegatte = none := by decide

/-- Lebensgefährten sind keine Angehörigen. -/
theorem lebensgefaehrte_nicht (stichtag : Datum) (ht : Datum.lt stichtag paragraph10Ab = false) :
    angehoerig stichtag .lebensgefaehrte = some false := by
  unfold angehoerig
  simp [ht]

example : angehoerig ⟨2026, 1, 1⟩ .lebensgefaehrte = some false := lebensgefaehrte_nicht _ (by decide)

/-! ## § 10 Abs 4: Landwirt -/

/-- § 10 Abs 4: Landwirt, wenn er bewirtschaftet und zur Gänze, vorwiegend oder doch zu einem Teil davon lebt, oder nach
    dem Erwerb in gleicher Weise tätig sein will und die Fähigkeiten durch praktische Tätigkeit oder fachliche Ausbildung
    hat (`taetigkeit`, `ausbildung`: sie vermittelt die nötigen Fähigkeiten). -/
def landwirt (stichtag : Datum) (bewirtschaftet zumTeil will taetigkeit ausbildung : Wertung) : Option Wertung :=
  if Datum.lt stichtag paragraph10Ab then none
  else some (Wertung.oder (Wertung.und bewirtschaftet zumTeil)
    (Wertung.und will (Wertung.oder taetigkeit ausbildung)))

/-- Praktische Tätigkeit ohne Ausbildung genügt in Kärnten, in Niederösterreich nicht. -/
theorem ktn_eines_von_beiden (stichtag : Datum) (e : Wertung) (ht : Datum.lt stichtag NoeGVG.Erwerber.novelle2019 = false)
    (hk : Datum.lt stichtag paragraph10Ab = false) :
    landwirt stichtag .nein e .ja .ja .nein = some .ja ∧
      NoeGVG.Erwerber.landwirt stichtag true .nein e .ja .nein .ja = some .nein := by
  refine ⟨?_, NoeGVG.Erwerber.noe_verlangt_ausbildung stichtag true e .ja .ja ht⟩
  unfold landwirt
  simp [hk]
  cases e <;> rfl

example : landwirt ⟨2026, 1, 1⟩ .nein .nein .ja .ja .nein = some .ja :=
  (ktn_eines_von_beiden _ .nein (by decide) (by decide)).1
example : landwirt ⟨2026, 1, 1⟩ .ja .ja .nein .nein .nein = some .ja := by decide
example : landwirt ⟨2026, 1, 1⟩ .nein .nein .ja .nein .nein = some .nein := by decide
example : landwirt ⟨2012, 8, 31⟩ .ja .ja .ja .ja .ja = none := by decide

/-! ## § 10 Abs 2 lit b und l: Versagung zugunsten eines Nachbarbetriebs -/

/-- Fachliche Ausbildung genügt ohne praktische Tätigkeit, und ein Teil des Lebensunterhalts genügt. -/
theorem ktn_ausbildung_oder_teil (stichtag : Datum) (hk : Datum.lt stichtag paragraph10Ab = false) :
    landwirt stichtag .nein .nein .ja .nein .ja = some .ja ∧ landwirt stichtag .ja .ja .nein .nein .nein = some .ja := by
  unfold landwirt
  simp [hk]
  decide

example : landwirt ⟨2026, 1, 1⟩ .nein .nein .ja .nein .ja = some .ja := (ktn_ausbildung_oder_teil _ (by decide)).1

/-- § 10 Abs 2 lit l: Versagungsgrund, wenn das Grundstück zur Stärkung eines bedürftigen Betriebs notwendig und geeignet ist,
    dessen Inhaber den gebotenen Preis oder Pachtzins anbieten und leisten können, und das dem Interesse besser entspricht
    als die vorgesehene Verwendung. `none` vor dem 1. September 2012. -/
def litL (stichtag : Datum) (noetigUndGeeignet angebotErfuellt besserAlsVorgesehen : Wertung) : Option Wertung :=
  if Datum.lt stichtag paragraph10Ab then none
  else some (Wertung.und noetigUndGeeignet (Wertung.und angebotErfuellt besserAlsVorgesehen))

/-- § 10 Abs 2 lit b: kein Landwirt, es sei denn, bei Beurteilung nach lit l liegt kein Versagungsgrund vor. `abbauZweck`: Das Grundstück soll nur
    vorübergehend bergbaulichen Zwecken oder dem Abbau von Sand oder Schotter dienen oder ist dafür erforderlich; dann liegt
    nach § 10 Abs 1 Satz 2 jedenfalls kein Widerspruch vor. -/
def versagungLitB (stichtag : Datum) (istLandwirt noetigUndGeeignet angebotErfuellt besserAlsVorgesehen abbauZweck : Wertung) :
    Option Wertung :=
  (litL stichtag noetigUndGeeignet angebotErfuellt besserAlsVorgesehen).map
    (fun l => Wertung.und (Wertung.nicht abbauZweck) (Wertung.und (Wertung.nicht istLandwirt) l))

/-- Ohne bereiten Nachbarbetrieb wird auch ein Nichtlandwirt nicht nach lit b abgewiesen. -/
theorem ohne_angebot_kein_litB (stichtag : Datum) (l n b z : Wertung) (ht : Datum.lt stichtag paragraph10Ab = false) :
    versagungLitB stichtag l n .nein b z = some .nein := by
  unfold versagungLitB litL
  simp [ht]
  cases l <;> cases n <;> cases b <;> cases z <;> rfl

example : versagungLitB ⟨2026, 1, 1⟩ .nein .ja .ja .ja .nein = some .ja := by decide
example : versagungLitB ⟨2026, 1, 1⟩ .ja .ja .ja .ja .nein = some .nein := by decide
example : versagungLitB ⟨2026, 1, 1⟩ .nein .ja .nein .ja .nein = some .nein := ohne_angebot_kein_litB _ _ _ _ _ (by decide)
example : versagungLitB ⟨2026, 1, 1⟩ .offen .ja .ja .ja .nein = some .offen := by decide
example : versagungLitB ⟨2026, 1, 1⟩ .nein .ja .ja .ja .ja = some .nein := by decide
example : versagungLitB ⟨2012, 8, 31⟩ .nein .ja .ja .ja .nein = none := by decide
example : litL ⟨2026, 1, 1⟩ .ja .ja .offen = some .offen := by decide

end AustrianLawLean.KGVG.Erwerber
