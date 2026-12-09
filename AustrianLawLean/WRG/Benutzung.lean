/-!
# Wasserrechtsgesetz 1959: Gemeingebrauch, Bewilligung der Wasserbenutzung, Grundwasser (§§ 8, 9, 10)

Fassung: RIS, geltende Fassung am 9. Dezember 2026, CC BY 4.0. Wasserrechtsgesetz 1959 (WRG 1959), BGBl. Nr. 215/1959:
§ 8 (`NOR12141085`), § 9 (`NOR12141150`), § 10 (`NOR12141151`). Die Liste der Bestimmungen des Gesetzes in der Fassung vom
1. Jänner 2030 (`--datum 2030-01-01`) trägt dieselben Dokumentnummern; eine kundgemachte künftige Fassung dieser Paragraphen gibt es nicht.

Zitate:
* **§ 8 Abs 1 WRG:** „In öffentlichen Gewässern ist der gewöhnliche ohne besondere Vorrichtungen vorgenommene, die gleiche Benutzung durch andere nicht
  ausschließende Gebrauch des Wassers, wie insbesondere zum Baden, Waschen, Tränken, Schwemmen, Schöpfen, dann die Gewinnung von Pflanzen, Schlamm, Erde, Sand,
  Schotter, Steinen und Eis, schließlich die Benutzung der Eisdecke überhaupt, soweit dadurch weder der Wasserlauf, die Beschaffenheit des Wassers oder die Ufer
  gefährdet noch ein Recht verletzt oder ein öffentliches Interesse beeinträchtigt noch jemandem ein Schaden zugefügt wird, ohne besondere Bewilligung der
  Wasserrechtsbehörde unentgeltlich erlaubt.“
* **§ 8 Abs 2 WRG:** „Der Gebrauch des Wassers der privaten Flüsse, Bäche und Seen zum Tränken und zum Schöpfen mit Handgefäßen ist, soweit er ohne Verletzung von
  Rechten oder öffentlicher oder privater Interessen mit Benutzung der dazu erlaubten Zugänge stattfinden kann, jedermann ohne besondere Erlaubnis und ohne
  Bewilligung der Wasserrechtsbehörde unentgeltlich gestattet.“
* **§ 9 Abs 1 WRG:** „Einer Bewilligung der Wasserrechtsbehörde bedarf jede über den Gemeingebrauch (§ 8) hinausgehende Benutzung der öffentlichen Gewässer sowie die
  Errichtung oder Änderung der zur Benutzung der Gewässer dienenden Anlagen. Auf Antrag hat die Behörde festzustellen ob eine bestimmte Benutzung eines öffentlichen
  Gewässers über den Gemeingebrauch hinausgeht.“
* **§ 9 Abs 2 WRG:** „Die Benutzung der privaten Tagwässer sowie die Errichtung oder Änderung der hiezu dienenden Anlagen bedarf dann einer Bewilligung der
  Wasserrechtsbehörde, wenn hiedurch auf fremde Rechte oder infolge eines Zusammenhanges mit öffentlichen Gewässern oder fremden Privatgewässern auf das Gefälle, auf den
  Lauf oder die Beschaffenheit des Wassers, namentlich in gesundheitsschädlicher Weise, oder auf die Höhe des Wasserstandes in diesen Gewässern Einfluß geübt oder eine
  Gefährdung der Ufer, eine Überschwemmung oder Versumpfung fremder Grundstücke herbeigeführt werden kann.“
* **§ 10 Abs 1 WRG:** „Der Grundeigentümer bedarf zur Benutzung des Grundwassers für den notwendigen Haus- und Wirtschaftsbedarf keiner Bewilligung der
  Wasserrechtsbehörde wenn die Förderung nur durch handbetriebene Pump- oder Schöpfwerke erfolgt oder wenn die Entnahme in einem angemessenen Verhältnis zum eigenen
  Grunde steht.“
* **§ 10 Abs 2 WRG:** „In allen anderen Fällen ist zur Erschließung oder Benutzung des Grundwassers und zu den damit im Zusammenhang stehenden Eingriffen in den
  Grundwasserhaushalt sowie zur Errichtung oder Änderung der hiefür dienenden Anlagen die Bewilligung der Wasserrechtsbehörde erforderlich.“
* **§ 10 Abs 3 WRG:** „Artesische Brunnen bedürfen jedenfalls der Bewilligung nach Abs. 2.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WRG 1959 §9" --gericht Vwgh --text` (219 Treffer, die ersten zehn gelesen).
* **VwGH Ra 2024/07/0128 (13. 5. 2024), Rechtssatz (Stammrechtssatz, GRS wie 98/07/0034):** „Dies bewirkt lediglich, daß das Projekt nicht verwirklicht werden darf, solange
  nicht alle erforderlichen wasserrechtlichen Bewilligungen vorliegen.“ Der Satz steht im Zusammenhang einer Bewilligung nach § 9 ohne die nach § 32. Er trägt hier die Vorsicht
  bei den Ergebnissen: Das Ergebnis ‚keine Bewilligung nach § 9‘ (`Ergebnis.keineBewilligungNachParagraph9`) sagt nichts über andere wasserrechtliche Bewilligungen.
  Die Strafbarkeit der Errichtung einer Anlage ohne Benutzung (Ra 2021/07/0005) steht in `WRG.Strafen`.

## Modellannahmen

* Die Merkmale des Gemeingebrauchs nach § 8 Abs 1 sind Eingaben (Wahrheitswerte); ob eine Nutzung „gewöhnlich“ ist, ob eine Vorrichtung eine „besondere“ ist
  oder ob ein öffentliches Interesse beeinträchtigt wird, sind unbestimmte Rechtsbegriffe, die das Modell nicht entscheidet. Die Beispiele („insbesondere zum Baden, Waschen …“)
  sind keine abschließende Liste und stehen nicht im Modell.
* Der Gemeingebrauch nach § 8 Abs 1 gilt für **öffentliche** Gewässer; für private Gewässer gibt § 8 Abs 2 nur das Tränken und das Schöpfen mit Handgefäßen (`Ergebnis.gemeingebrauch`
  steht in beiden Fällen für ‚ohne Bewilligung und unentgeltlich gestattet‘).
* § 9 Abs 2: Die Möglichkeit der dort genannten Einwirkungen ist eine Eingabe (`einflussMoeglich`).
* § 10 Abs 1: Der notwendige Haus- und Wirtschaftsbedarf und das angemessene Verhältnis zum eigenen Grund sind unbestimmte Begriffe und Eingaben.

## Befunde

* **Pumpe oder Hand (`handpumpe_und_motorpumpe`):** Der Grundeigentümer, der für den notwendigen Haus- und Wirtschaftsbedarf Grundwasser nur mit einer handbetriebenen Pumpe fördert, braucht
  keine Bewilligung; fördert er mit Motor und steht die Entnahme nicht in einem angemessenen Verhältnis zum eigenen Grund, braucht er sie (`beurteileGrundwasser`).
* **Artesisch geht vor (`artesisch_immer_bewilligungspflichtig`):** Ein artesischer Brunnen ist unabhängig von den Merkmalen des § 10 Abs 1 bewilligungspflichtig (§ 10 Abs 3).
* **Gemeingebrauch nur, wenn alles zutrifft (`gemeingebrauch_oeffentlich_iff`):** Für ein öffentliches Gewässer ist der Gemeingebrauch genau dann gegeben, wenn alle sieben Merkmale
  des § 8 Abs 1 erfüllt sind; fehlt ein einziges, ist die Benutzung bewilligungspflichtig (`ohne_vorrichtungen_nie_gemeingebrauch`).
* **Keine Bewilligung nach § 9 heißt nicht „erlaubt“:** Das Ergebnis für ein privates Tagwasser ohne Einwirkung ist eigens benannt (`Ergebnis.keineBewilligungNachParagraph9`),
  nicht `gemeingebrauch`.

## Nicht modelliert

* Wasserpolizeiliche Anordnungen zum Gemeingebrauch (§ 8 Abs 4) und der Werkskanal (Abs 3), die Hälfte der Wassermenge bei gegenüberliegenden Ufern (§ 9 Abs 3), die Regelung nach Billigkeit
  bei Beeinträchtigung anderer Grundwassernutzungen (§ 10 Abs 4), das Feststellungsverfahren des § 9 Abs 1 Satz 2.
* Die Maße der Bewilligung (§ 11), das Verhältnis zu den sonstigen Bewilligungen (§ 32 und andere), Landesrecht zu Wasserbenutzung, Anzeigepflichten.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WRG.Benutzung

/-- Die Art des Gewässers, auf die es für § 8 und § 9 ankommt. -/
inductive Gewaesser where
  /-- Ein öffentliches Gewässer (§ 8 Abs 1, § 9 Abs 1). -/
  | oeffentlich
  /-- Ein privates Tagwasser (§ 9 Abs 2) oder ein privater Fluss, Bach oder See (§ 8 Abs 2). -/
  | privat
  deriving DecidableEq, Repr

/-- Die Merkmale des Gemeingebrauchs nach § 8 Abs 1 WRG: Eine Benutzung ist Gemeingebrauch, wenn alle zutreffen. -/
structure Benutzung where
  /-- „gewöhnliche“ Benutzung (§ 8 Abs 1). -/
  gewoehnlich : Bool
  /-- „ohne besondere Vorrichtungen vorgenommene“ Benutzung (§ 8 Abs 1). -/
  ohneBesondereVorrichtungen : Bool
  /-- Die gleiche Benutzung durch andere wird „nicht ausgeschlossen“ (§ 8 Abs 1). -/
  gleicheBenutzungDurchAndereMoeglich : Bool
  /-- Weder Wasserlauf, noch Beschaffenheit des Wassers, noch die Ufer werden gefährdet (§ 8 Abs 1). -/
  nichtGefaehrdetLaufBeschaffenheitUfer : Bool
  /-- Es wird kein Recht verletzt (§ 8 Abs 1). -/
  keinRechtVerletzt : Bool
  /-- Ein öffentliches Interesse wird nicht beeinträchtigt (§ 8 Abs 1). -/
  oeffentlichesInteresseNichtBeeintraechtigt : Bool
  /-- Niemandem wird ein Schaden zugefügt (§ 8 Abs 1). -/
  keinSchaden : Bool
  /-- Nur Tränken oder Schöpfen mit Handgefäßen (für § 8 Abs 2). -/
  nurTraenkenOderSchoepfenMitHandgefaessen : Bool := false
  /-- Ohne Verletzung von Rechten oder öffentlicher oder privater Interessen und mit Benutzung der dazu erlaubten Zugänge möglich (für § 8 Abs 2). -/
  ohneVerletzungUndMitErlaubtemZugang : Bool := false
  deriving DecidableEq, Repr

/-- § 8 Abs 1 WRG: Gemeingebrauch an einem öffentlichen Gewässer: alle sieben Merkmale treffen zu. -/
def istGemeingebrauchOeffentlich (b : Benutzung) : Bool :=
  b.gewoehnlich && b.ohneBesondereVorrichtungen && b.gleicheBenutzungDurchAndereMoeglich && b.nichtGefaehrdetLaufBeschaffenheitUfer &&
    b.keinRechtVerletzt && b.oeffentlichesInteresseNichtBeeintraechtigt && b.keinSchaden

/-- § 8 Abs 2 WRG: Gebrauch des Wassers privater Flüsse, Bäche und Seen: nur zum Tränken und zum Schöpfen mit Handgefäßen, soweit ohne Verletzung von Rechten oder
    Interessen und mit Benutzung der erlaubten Zugänge. -/
def istGestattetPrivat (b : Benutzung) : Bool :=
  b.nurTraenkenOderSchoepfenMitHandgefaessen && b.ohneVerletzungUndMitErlaubtemZugang

/-- Das Ergebnis der Prüfung der Bewilligungspflicht der Benutzung eines Gewässers nach den §§ 8 und 9. -/
inductive Ergebnis where
  /-- Ohne Bewilligung und unentgeltlich erlaubt: Gemeingebrauch (§ 8 Abs 1, für private Gewässer Abs 2). -/
  | gemeingebrauch
  /-- Eine Bewilligung der Wasserrechtsbehörde ist erforderlich (§ 9 Abs 1 oder Abs 2). -/
  | bewilligungspflichtig
  /-- Keine Bewilligung nach § 9 Abs 2, weil die dort genannten Einwirkungen nicht möglich sind. Das heißt nicht, dass die Benutzung erlaubt ist: andere
      Bewilligungen und Rechte bleiben unberührt (siehe Dateikopf, Rechtsprechung). -/
  | keineBewilligungNachParagraph9
  deriving DecidableEq, Repr

/-- §§ 8 und 9 WRG: Bewilligungspflicht der Benutzung. Öffentliches Gewässer: Gemeingebrauch, sonst bewilligungspflichtig (§ 9 Abs 1). Privates Gewässer: Tränken und Schöpfen mit
    Handgefäßen sind Gemeingebrauch (§ 8 Abs 2); sonst ist die Benutzung bewilligungspflichtig, wenn die in § 9 Abs 2 genannten Einwirkungen möglich sind
    (`einflussMoeglich`), andernfalls gibt es keine Bewilligung nach § 9. -/
def beurteile (g : Gewaesser) (b : Benutzung) (einflussMoeglich : Bool) : Ergebnis :=
  match g with
  | .oeffentlich => if istGemeingebrauchOeffentlich b then .gemeingebrauch else .bewilligungspflichtig
  | .privat =>
      if istGestattetPrivat b then .gemeingebrauch
      else if einflussMoeglich then .bewilligungspflichtig
      else .keineBewilligungNachParagraph9

/-- Sachverhalt der Grundwassernutzung nach § 10 WRG. -/
structure Grundwassernutzung where
  /-- Die nutzende Person ist Grundeigentümer (§ 10 Abs 1). -/
  grundeigentuemer : Bool
  /-- Die Benutzung dient dem notwendigen Haus- und Wirtschaftsbedarf (§ 10 Abs 1). -/
  notwendigerHausUndWirtschaftsbedarf : Bool
  /-- Die Förderung erfolgt nur durch handbetriebene Pump- oder Schöpfwerke (§ 10 Abs 1). -/
  nurHandbetriebeneFoerderung : Bool
  /-- Die Entnahme steht in einem angemessenen Verhältnis zum eigenen Grund (§ 10 Abs 1). -/
  angemessenZumEigenenGrund : Bool
  /-- Es ist ein artesischer Brunnen (§ 10 Abs 3). -/
  artesisch : Bool
  deriving DecidableEq, Repr

/-- Das Ergebnis für das Grundwasser. -/
inductive GrundwasserErgebnis where
  /-- Keine Bewilligung der Wasserrechtsbehörde nach § 10 (Abs 1); andere Bewilligungen bleiben unberührt. -/
  | keineBewilligungNachParagraph10
  /-- Die Bewilligung der Wasserrechtsbehörde ist erforderlich (§ 10 Abs 2 oder Abs 3). -/
  | bewilligungspflichtig
  deriving DecidableEq, Repr

/-- § 10 WRG: Artesische Brunnen sind immer bewilligungspflichtig (Abs 3). Sonst braucht der Grundeigentümer für den notwendigen Haus- und Wirtschaftsbedarf keine
    Bewilligung, wenn nur handbetrieben gefördert wird oder die Entnahme in einem angemessenen Verhältnis zum eigenen Grund steht (Abs 1); in allen anderen Fällen ist
    die Bewilligung erforderlich (Abs 2). -/
def beurteileGrundwasser (g : Grundwassernutzung) : GrundwasserErgebnis :=
  if g.artesisch then .bewilligungspflichtig
  else if g.grundeigentuemer && g.notwendigerHausUndWirtschaftsbedarf && (g.nurHandbetriebeneFoerderung || g.angemessenZumEigenenGrund) then
    .keineBewilligungNachParagraph10
  else .bewilligungspflichtig

/-- § 8 Abs 1 und § 9 Abs 1 WRG: Für ein öffentliches Gewässer ist die Benutzung genau dann Gemeingebrauch, wenn alle sieben Merkmale zutreffen, gleich ob Einflüsse im Sinn des § 9 Abs 2 möglich sind (die gelten nur für
    private Gewässer; Definitionssatz, ausgewiesen: entfaltet `beurteile`). -/
theorem gemeingebrauch_oeffentlich_iff (b : Benutzung) (e : Bool) :
    beurteile .oeffentlich b e = .gemeingebrauch ↔ istGemeingebrauchOeffentlich b = true := by
  unfold beurteile
  cases h : istGemeingebrauchOeffentlich b <;> simp

/-- Verwendet die Benutzung besondere Vorrichtungen, so ist sie an einem öffentlichen Gewässer nie Gemeingebrauch, sondern bewilligungspflichtig (§ 8 Abs 1, § 9 Abs 1; Definitionssatz, ausgewiesen: entfaltet `beurteile`). -/
theorem ohne_vorrichtungen_nie_gemeingebrauch (b : Benutzung) (h : b.ohneBesondereVorrichtungen = false) (e : Bool) :
    beurteile .oeffentlich b e = .bewilligungspflichtig := by
  unfold beurteile istGemeingebrauchOeffentlich
  simp [h]

/-- § 10 Abs 3 WRG: Ein artesischer Brunnen ist bewilligungspflichtig, welche Merkmale des Abs 1 auch vorliegen (Definitionssatz, ausgewiesen: entfaltet `beurteileGrundwasser`). -/
theorem artesisch_immer_bewilligungspflichtig (g : Grundwassernutzung) (h : g.artesisch = true) :
    beurteileGrundwasser g = .bewilligungspflichtig := by
  unfold beurteileGrundwasser
  simp [h]

/-- § 10 Abs 1 WRG: Wer nicht Grundeigentümer ist, hat die Befreiung nicht (Definitionssatz, ausgewiesen: entfaltet `beurteileGrundwasser`). -/
theorem nichtEigentuemer_bewilligungspflichtig (g : Grundwassernutzung) (h : g.grundeigentuemer = false) :
    beurteileGrundwasser g = .bewilligungspflichtig := by
  unfold beurteileGrundwasser
  simp [h]

/-- Befreit ist nur, wer Grundeigentümer ist, den notwendigen Haus- und Wirtschaftsbedarf deckt und keinen artesischen Brunnen hat (Umkehrung der Befreiung nach § 10 Abs 1 und 3; Definitionssatz, ausgewiesen: Fallunterscheidung über `beurteileGrundwasser`). -/
theorem befreit_nur_unter_bedingungen (g : Grundwassernutzung) (h : beurteileGrundwasser g = .keineBewilligungNachParagraph10) :
    g.grundeigentuemer = true ∧ g.notwendigerHausUndWirtschaftsbedarf = true ∧ g.artesisch = false := by
  unfold beurteileGrundwasser at h
  cases ha : g.artesisch <;> cases he : g.grundeigentuemer <;> cases hb : g.notwendigerHausUndWirtschaftsbedarf <;>
    cases hh : g.nurHandbetriebeneFoerderung <;> cases hz : g.angemessenZumEigenenGrund <;> simp_all

/-- Ein Bauer, der mit einer fest eingebauten Pumpanlage Wasser aus einem öffentlichen Bach zur Bewässerung entnimmt, braucht eine Bewilligung: die Pumpanlage ist eine
    besondere Vorrichtung, die Benutzung geht über den Gemeingebrauch hinaus (§ 8 Abs 1, § 9 Abs 1). Jemand, der im Sommer im Bach badet, übt dagegen Gemeingebrauch aus. -/
theorem baden_und_pumpanlage :
    beurteile .oeffentlich
      { gewoehnlich := true, ohneBesondereVorrichtungen := true, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } false = .gemeingebrauch ∧
    beurteile .oeffentlich
      { gewoehnlich := true, ohneBesondereVorrichtungen := false, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } false = .bewilligungspflichtig := by
  decide

/-- Private Gewässer (§ 8 Abs 2, § 9 Abs 2): Tränken mit Handgefäßen ist gestattet; ein Staubecken an einem privaten Tagwasser, das den Wasserstand eines
    fremden Gewässers beeinflussen kann, ist bewilligungspflichtig; ein privates Tagwasser ohne solche Einwirkungen braucht keine Bewilligung nach § 9. Alle drei Ergebnisse kommen vor. -/
theorem privat_drei_ergebnisse :
    beurteile .privat
      { gewoehnlich := true, ohneBesondereVorrichtungen := true, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true,
        nurTraenkenOderSchoepfenMitHandgefaessen := true, ohneVerletzungUndMitErlaubtemZugang := true } false = .gemeingebrauch ∧
    beurteile .privat
      { gewoehnlich := false, ohneBesondereVorrichtungen := false, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } true = .bewilligungspflichtig ∧
    beurteile .privat
      { gewoehnlich := false, ohneBesondereVorrichtungen := false, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } false = .keineBewilligungNachParagraph9 := by
  decide

/-- Beispiele zum Grundwasser (§ 10): Hauseigentümer mit Handpumpe für den Haushalt: keine Bewilligung; derselbe mit Motorpumpe und Entnahme außer Verhältnis zum eigenen Grund:
    Bewilligung; derselbe mit angemessener Entnahme und Motor: keine Bewilligung (Abs 1 verlangt „oder“); ein artesischer Brunnen: Bewilligung. Beide Ergebnisse kommen vor. -/
theorem handpumpe_und_motorpumpe :
    beurteileGrundwasser { grundeigentuemer := true, notwendigerHausUndWirtschaftsbedarf := true, nurHandbetriebeneFoerderung := true,
                           angemessenZumEigenenGrund := false, artesisch := false } = .keineBewilligungNachParagraph10 ∧
    beurteileGrundwasser { grundeigentuemer := true, notwendigerHausUndWirtschaftsbedarf := true, nurHandbetriebeneFoerderung := false,
                           angemessenZumEigenenGrund := false, artesisch := false } = .bewilligungspflichtig ∧
    beurteileGrundwasser { grundeigentuemer := true, notwendigerHausUndWirtschaftsbedarf := true, nurHandbetriebeneFoerderung := false,
                           angemessenZumEigenenGrund := true, artesisch := false } = .keineBewilligungNachParagraph10 ∧
    beurteileGrundwasser { grundeigentuemer := true, notwendigerHausUndWirtschaftsbedarf := true, nurHandbetriebeneFoerderung := true,
                           angemessenZumEigenenGrund := true, artesisch := true } = .bewilligungspflichtig := by
  decide

end AustrianLawLean.WRG.Benutzung
