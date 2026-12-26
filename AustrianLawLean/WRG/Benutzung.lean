import AustrianLawLean.Grundlagen.Wertung

/-!
# Wasserrechtsgesetz 1959: Gemeingebrauch, Bewilligung der Wasserbenutzung, Grundwasser (§§ 8 bis 11)

Fassung: RIS, geltende Fassung am 26. Dezember 2026, CC BY 4.0. Wasserrechtsgesetz 1959 (WRG 1959), BGBl. Nr. 215/1959, Gesetzesnummer `10010290`:
§ 8 (`NOR12141085`), § 9 (`NOR12141150`), § 10 (`NOR12141151`), § 11 (`NOR12141152`). Die Liste der Bestimmungen des Gesetzes in der Fassung vom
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
* **§ 8 Abs 3 WRG:** „In Werkskanälen ist ein über das Schöpfen hinausgehender Gemeingebrauch (Abs. 1 oder 2) nur insoweit zulässig, als hiefür besondere polizeiliche Anordnungen (Abs. 4) bestehen.“
* **§ 9 Abs 3 WRG:** „Gehören die gegenüberliegenden Ufer eines fließenden Privatgewässers verschiedenen Eigentümern, so haben diese, wenn kein anderes nachweisbares Rechtsverhältnis obwaltet, nach der Länge ihres Uferbesitzes ein Recht auf die Benutzung der Hälfte der vorüberfließenden Wassermenge.“
* **§ 10 Abs 4 Satz 1 WRG:** „Wird durch eine Grundwasserbenutzung nach Abs. 1 der Grundwasserstand in einem solchen Maß verändert, daß rechtmäßig geübte Nutzungen des Grundwassers wesentlich beeinträchtigt werden, so hat die Wasserrechtsbehörde auf Antrag eine Regelung nach Rücksicht der Billigkeit so zu treffen, daß der Bedarf aller in Betracht kommenden Grundeigentümer bei wirtschaftlicher Wasserbenutzung möglichste Deckung findet.“
* **§ 10 Abs 4 Satz 2 WRG:** „Ein solcher Bescheid verliert seine bindende Kraft, wenn sich die Parteien in anderer Weise einigen oder wenn sich die maßgebenden Verhältnisse wesentlich ändern.“
* **§ 11 Abs 1 WRG:** „Bei Erteilung einer nach § 9 oder § 10 Abs. 2 erforderlichen Bewilligung sind jedenfalls der Ort, das Maß und die Art der Wasserbenutzung zu bestimmen.“
* **§ 11 Abs 2 WRG:** „Die Wasserrechtsbehörde kann dem Bewilligungswerber, soweit dies ausnahmsweise notwendig erscheint, die Leistung einer angemessenen Sicherstellung für die Erfüllung der Bedingungen, unter denen die Bewilligung erteilt wurde, für die ordnungsmäßige Erhaltung und für die Kosten einer allfälligen späteren Beseitigung der Anlage auferlegen, und zwar entweder für alle oder nur für einzelne der genannten Zwecke.“
* **§ 11 Abs 3 WRG:** „Ist der Grund für die Sicherstellung weggefallen, so hat die Wasserrechtsbehörde die Aufhebung der Sicherstellung zu veranlassen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WRG 1959 §9" --gericht Vwgh --text` (219 Treffer, die ersten zehn gelesen). Am 26. 12. 2026 dazu VwGH `WRG 1959 §8` (45 Treffer) und `§10` (135 Treffer), je die ersten zehn geholt.
* **VwGH Ra 2024/07/0128 (13. 5. 2024), Rechtssatz (Stammrechtssatz, GRS wie 98/07/0034):** »Dies bewirkt lediglich, dass das Projekt nicht verwirklicht werden darf, solange nicht alle erforderlichen wasserrechtlichen Bewilligungen vorliegen« Der Satz steht im Zusammenhang einer Bewilligung nach § 9 ohne die nach § 32. Er trägt hier die Vorsicht
  bei den Ergebnissen: Das Ergebnis ‚keine Bewilligung nach § 9‘ (`Ergebnis.keineBewilligungNachParagraph9`) sagt nichts über andere wasserrechtliche Bewilligungen.
  Die Strafbarkeit der Errichtung einer Anlage ohne Benutzung (Ra 2021/07/0005) steht in `WRG.Strafen`.
* **§ 10 Abs 1, VwGH Ra 2024/07/0007** (20. 2. 2024, `ECLI:AT:VWGH:2024:RA2024070007.L05`): »Nach der klaren gesetzlichen Regelung des § 10 Abs. 1 WRG 1959 ist eine begrenzte Entnahmemenge - nämlich das Vorliegen eines angemessenen Verhältnisses der Entnahme zur Grundfläche - eine Voraussetzung, die (alternativ zur Förderung nur durch handbetriebene Pump- oder Schöpfwerke) zusätzlich zur Beschränkung auf die Deckung des Haus- und Wirtschaftsbedarfs zu erfüllen ist, um sich auf die Bewilligungsfreiheit nach § 10 Abs. 1 WRG 1959 berufen zu können.« Das entspricht `beurteileGrundwasser`: Bedarf, dazu Handbetrieb oder angemessenes Verhältnis.
* **§ 10 Abs 1, VwGH Ra 2024/07/0015** (3. 2. 2025, `ECLI:AT:VWGH:2025:RA2024070015.L01`): »dieser Begriff eine Einheit darstellt, somit nur jene Wirtschaftszwecke deckt, die in unmittelbarem Zusammenhang mit der Wohnstätte betrieben wird« Der Bedarfsbegriff bleibt Eingabe.
* **§ 8 Abs 3, VwGH Ro 2017/07/0016** (27. 7. 2017, `ECLI:AT:VWGH:2017:RO2017070016.J04`): »Der eingeschränkte Gemeingebrauch (nur) des Schöpfens nach § 8 Abs. 3 WRG 1959 setzt ein aufrechtes Wasserrecht für einen Werkskanal bzw. für ein (Kraft/Trieb)werk voraus« Voraussetzung ist ein aufrechtes Wasserrecht für den Werkskanal; `werkskanalLaesstZu` setzt den Werkskanal voraus.

## Modellannahmen

* Die Merkmale des Gemeingebrauchs nach § 8 Abs 1 sind Eingaben (Wahrheitswerte); ob eine Nutzung „gewöhnlich“ ist, ob eine Vorrichtung eine „besondere“ ist
  oder ob ein öffentliches Interesse beeinträchtigt wird, sind unbestimmte Rechtsbegriffe, die das Modell nicht entscheidet. Die Beispiele („insbesondere zum Baden, Waschen …“)
  sind keine abschließende Liste und stehen nicht im Modell.
* Der Gemeingebrauch nach § 8 Abs 1 gilt für **öffentliche** Gewässer; für **private Flüsse, Bäche und Seen** gibt § 8 Abs 2 nur das Tränken und das Schöpfen mit Handgefäßen (`Ergebnis.gemeingebrauch`
  steht in beiden Fällen für ‚ohne Bewilligung und unentgeltlich gestattet‘). Für andere private Tagwässer, etwa einen Teich, gibt § 8 Abs 2 nichts: Es gelten § 9 Abs 2 und die Verfügung des Eigentümers (§ 5 Abs 2).
* Errichtung oder Änderung der zur Benutzung dienenden Anlagen: bei öffentlichen Gewässern ein eigener Auslöser (§ 9 Abs 1), bei privaten Tagwässern nur unter der Bedingung des § 9 Abs 2 (in `einflussMoeglich`
  mit umfasst, ob Benutzung oder Anlage so wirken können).
* § 9 Abs 2: Die Möglichkeit der dort genannten Einwirkungen durch Benutzung oder Anlage ist eine Eingabe (`einflussMoeglich`).
* § 10 Abs 1: Der notwendige Haus- und Wirtschaftsbedarf und das angemessene Verhältnis zum eigenen Grund sind unbestimmte Begriffe und Eingaben.

## Befunde

* **Befund in Alltagssprache (`privat_drei_ergebnisse`):** Aus einem privaten Bach darf man mit Eimern schöpfen; bei einem Teich gilt dieses Recht für alle nicht.
* **Befund in Alltagssprache (`anlage_oeffentlich_bewilligungspflichtig`):** Auch wer nur badet, braucht für einen neuen oder geänderten Steg an einem öffentlichen Gewässer eine Bewilligung.
* **Pumpe oder Hand (`handpumpe_und_motorpumpe`):** Der Grundeigentümer, der für den notwendigen Haus- und Wirtschaftsbedarf Grundwasser nur mit einer handbetriebenen Pumpe fördert, braucht
  keine Bewilligung; fördert er mit Motor und steht die Entnahme nicht in einem angemessenen Verhältnis zum eigenen Grund, braucht er sie (`beurteileGrundwasser`).
* **Artesisch geht vor (`artesisch_immer_bewilligungspflichtig`):** Ein artesischer Brunnen ist unabhängig von den Merkmalen des § 10 Abs 1 bewilligungspflichtig (§ 10 Abs 3).
* **Gemeingebrauch nur, wenn alles zutrifft (`gemeingebrauch_oeffentlich_iff`):** Für ein öffentliches Gewässer ist der Gemeingebrauch genau dann gegeben, wenn alle sieben Merkmale
  des § 8 Abs 1 erfüllt sind; fehlt ein einziges, ist die Benutzung bewilligungspflichtig (`ohne_vorrichtungen_nie_gemeingebrauch`).
* **Keine Bewilligung nach § 9 heißt nicht „erlaubt“:** Das Ergebnis für ein privates Tagwasser ohne Einwirkung ist eigens benannt (`Ergebnis.keineBewilligungNachParagraph9`),
  nicht `gemeingebrauch`.

## Nicht modelliert

* Die wasserpolizeilichen Anordnungen selbst (§ 8 Abs 4; beim Werkskanal Eingabe `anordnungBesteht`), das Feststellungsverfahren des § 9 Abs 1 Satz 2, das Verhältnis zu den sonstigen
  Bewilligungen (§ 32 und andere), Landesrecht zu Wasserbenutzung, Anzeigepflichten.
* Bei § 9 Abs 3 die Verteilung entlang der Uferstrecke („nach der Länge ihres Uferbesitzes“): Das Modell gibt die Hälfte je Uferseite aus, wenn die Ufer verschiedenen Eigentümern gehören.
* @nicht-modelliert p8/abs4: Befugnis der Behörde, Anordnungen zu treffen; der Inhalt steht in der Anordnung
* @nicht-modelliert p9/abs1/satz2: Feststellungsverfahren auf Antrag ohne eigene Rechtsfolge im Modell

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 8 bis 11 WRG (Gemeingebrauch, Bewilligungspflicht der Benutzung, Grundwasser), VwGH Ra 2024/07/0128 | `gemeingebrauch_oeffentlich_iff`, `ohne_vorrichtungen_nie_gemeingebrauch`, `artesisch_immer_bewilligungspflichtig`, `nichtEigentuemer_bewilligungspflichtig`, `befreit_nur_unter_bedingungen`

namespace AustrianLawLean.WRG.Benutzung

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Die Art des Gewässers, auf die es für § 8 und § 9 ankommt. -/
inductive Gewaesser where
  /-- Ein öffentliches Gewässer (§ 8 Abs 1, § 9 Abs 1). -/
  | oeffentlich
  /-- Ein privater Fluss, Bach oder See (§ 8 Abs 2, § 9 Abs 2). -/
  | privatFlussBachSee
  /-- Ein anderes privates Tagwasser, etwa ein Teich (§ 9 Abs 2; § 8 Abs 2 gilt nicht). -/
  | privatSonstiges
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

/-- § 8 Abs 1 WRG: Gemeingebrauch an einem öffentlichen Gewässer: alle sieben Merkmale treffen zu.
    @key p8/abs1 -/
def istGemeingebrauchOeffentlich (b : Benutzung) : Bool :=
  b.gewoehnlich && b.ohneBesondereVorrichtungen && b.gleicheBenutzungDurchAndereMoeglich && b.nichtGefaehrdetLaufBeschaffenheitUfer &&
    b.keinRechtVerletzt && b.oeffentlichesInteresseNichtBeeintraechtigt && b.keinSchaden

/-- § 8 Abs 2 WRG: Gebrauch des Wassers privater Flüsse, Bäche und Seen: nur zum Tränken und zum Schöpfen mit Handgefäßen, soweit ohne Verletzung von Rechten oder
    Interessen und mit Benutzung der erlaubten Zugänge.
    @key p8/abs2 -/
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

/-- §§ 8 und 9 WRG: Bewilligungspflicht. `anlage`: Die zur Benutzung dienenden Anlagen werden errichtet oder geändert. Öffentliches Gewässer: Gemeingebrauch ohne Anlage, sonst bewilligungspflichtig
    (§ 9 Abs 1). Privater Fluss, Bach oder See: Tränken und Schöpfen mit Handgefäßen ohne Anlage sind gestattet (§ 8 Abs 2). Sonst bei privaten Tagwässern bewilligungspflichtig, wenn Benutzung oder Anlage
    die in § 9 Abs 2 genannten Einwirkungen haben können (`einflussMoeglich`), andernfalls keine Bewilligung nach § 9.
    @key p9/abs1/satz1
    @key p9/abs2 -/
def beurteile (g : Gewaesser) (b : Benutzung) (einflussMoeglich anlage : Bool) : Ergebnis :=
  match g with
  | .oeffentlich => if istGemeingebrauchOeffentlich b && !anlage then .gemeingebrauch else .bewilligungspflichtig
  | .privatFlussBachSee =>
      if istGestattetPrivat b && !anlage then .gemeingebrauch
      else if einflussMoeglich then .bewilligungspflichtig
      else .keineBewilligungNachParagraph9
  | .privatSonstiges => if einflussMoeglich then .bewilligungspflichtig else .keineBewilligungNachParagraph9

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
    die Bewilligung erforderlich (Abs 2).
    @key p10/abs1
    @key p10/abs2
    @key p10/abs3 -/
def beurteileGrundwasser (g : Grundwassernutzung) : GrundwasserErgebnis :=
  if g.artesisch then .bewilligungspflichtig
  else if g.grundeigentuemer && g.notwendigerHausUndWirtschaftsbedarf && (g.nurHandbetriebeneFoerderung || g.angemessenZumEigenenGrund) then
    .keineBewilligungNachParagraph10
  else .bewilligungspflichtig

/-- § 8 Abs 1 und § 9 Abs 1 WRG: Ohne Errichtung oder Änderung einer Anlage ist die Benutzung eines öffentlichen Gewässers genau dann Gemeingebrauch, wenn alle sieben Merkmale zutreffen, gleich ob Einflüsse im Sinn
    des § 9 Abs 2 möglich sind (die gelten nur für private Gewässer; Definitionssatz, ausgewiesen: entfaltet `beurteile`). -/
theorem gemeingebrauch_oeffentlich_iff (b : Benutzung) (e : Bool) :
    beurteile .oeffentlich b e false = .gemeingebrauch ↔ istGemeingebrauchOeffentlich b = true := by
  unfold beurteile
  cases h : istGemeingebrauchOeffentlich b <;> simp

/-- Verwendet die Benutzung besondere Vorrichtungen, so ist sie an einem öffentlichen Gewässer nie Gemeingebrauch, sondern bewilligungspflichtig (§ 8 Abs 1, § 9 Abs 1; Definitionssatz, ausgewiesen: entfaltet `beurteile`). -/
theorem ohne_vorrichtungen_nie_gemeingebrauch (b : Benutzung) (h : b.ohneBesondereVorrichtungen = false) (e a : Bool) :
    beurteile .oeffentlich b e a = .bewilligungspflichtig := by
  unfold beurteile istGemeingebrauchOeffentlich
  simp [h]

/-- § 9 Abs 1 WRG: Wer an einem öffentlichen Gewässer eine Anlage errichtet oder ändert, braucht die Bewilligung, auch wenn die Benutzung Gemeingebrauch wäre (Definitionssatz, ausgewiesen: entfaltet `beurteile`). -/
theorem anlage_oeffentlich_bewilligungspflichtig (b : Benutzung) (e : Bool) : beurteile .oeffentlich b e true = .bewilligungspflichtig := by
  unfold beurteile
  cases istGemeingebrauchOeffentlich b <;> simp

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
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } false false = .gemeingebrauch ∧
    beurteile .oeffentlich
      { gewoehnlich := true, ohneBesondereVorrichtungen := false, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } false false = .bewilligungspflichtig := by
  decide

/-- Private Gewässer (§ 8 Abs 2, § 9 Abs 2): Tränken mit Handgefäßen ist am Fluss, Bach oder See gestattet, am Teich nicht von § 8 Abs 2 erfasst; ein Staubecken an einem privaten Tagwasser, das den Wasserstand eines
    fremden Gewässers beeinflussen kann, ist bewilligungspflichtig; ein privates Tagwasser ohne solche Einwirkungen braucht keine Bewilligung nach § 9. -/
theorem privat_drei_ergebnisse :
    beurteile .privatFlussBachSee
      { gewoehnlich := true, ohneBesondereVorrichtungen := true, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true,
        nurTraenkenOderSchoepfenMitHandgefaessen := true, ohneVerletzungUndMitErlaubtemZugang := true } false false = .gemeingebrauch ∧
    beurteile .privatSonstiges
      { gewoehnlich := true, ohneBesondereVorrichtungen := true, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true,
        nurTraenkenOderSchoepfenMitHandgefaessen := true, ohneVerletzungUndMitErlaubtemZugang := true } false false = .keineBewilligungNachParagraph9 ∧
    beurteile .privatFlussBachSee
      { gewoehnlich := true, ohneBesondereVorrichtungen := true, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true,
        nurTraenkenOderSchoepfenMitHandgefaessen := true, ohneVerletzungUndMitErlaubtemZugang := true } false true = .keineBewilligungNachParagraph9 ∧
    beurteile .privatSonstiges
      { gewoehnlich := false, ohneBesondereVorrichtungen := false, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } true true = .bewilligungspflichtig ∧
    beurteile .privatFlussBachSee
      { gewoehnlich := false, ohneBesondereVorrichtungen := false, gleicheBenutzungDurchAndereMoeglich := true, nichtGefaehrdetLaufBeschaffenheitUfer := true,
        keinRechtVerletzt := true, oeffentlichesInteresseNichtBeeintraechtigt := true, keinSchaden := true } false false = .keineBewilligungNachParagraph9 := by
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

/-- § 8 Abs 3 WRG: Steht die Schranke für Werkskanäle dem Gebrauch entgegen? `ja` heißt: Abs 3 lässt ihn zu. Das Schöpfen ist nicht beschränkt; jeder Gebrauch darüber hinaus nur,
    soweit besondere polizeiliche Anordnungen (Abs 4) ihn zulassen. Ob er im Übrigen Gemeingebrauch ist, sagen die Abs 1 und 2.
    @key p8/abs3 -/
def werkskanalLaesstZu (nurSchoepfen : Bool) (anordnungBesteht : Wertung) : Wertung :=
  if nurSchoepfen then .ja else anordnungBesteht

/-- Die Antwort zur Wassermenge an einem fließenden Privatgewässer mit gegenüberliegenden Ufern. -/
inductive Haelfte where
  /-- Die Hälfte der vorüberfließenden Wassermenge (abgerundet). -/
  | recht (menge : Nat)
  /-- § 9 Abs 3 gibt das Recht nicht: Die Ufer gehören demselben Eigentümer oder es besteht ein anderes nachweisbares Rechtsverhältnis. -/
  | nichtNachAbs3
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 9 Abs 3 WRG: Gehören die gegenüberliegenden Ufer eines fließenden Privatgewässers verschiedenen Eigentümern, hat jede Uferseite ohne anderes nachweisbares Rechtsverhältnis
    ein Recht auf die Hälfte der vorüberfließenden Wassermenge.
    @key p9/abs3 -/
def uferHaelfte (verschiedeneEigentuemer : Bool) (anderesRechtsverhaeltnis : Wertung) (menge : Nat) : Haelfte :=
  if !verschiedeneEigentuemer then .nichtNachAbs3
  else match anderesRechtsverhaeltnis with
  | .nein => .recht (menge / 2)
  | .ja => .nichtNachAbs3
  | .offen => .offen

/-- § 10 Abs 4 Satz 1 WRG: Hat die Behörde auf Antrag eine Regelung nach Billigkeit zu treffen? Nötig sind eine Grundwasserbenutzung nach Abs 1, die den Grundwasserstand so verändert,
    dass rechtmäßig geübte Nutzungen wesentlich beeinträchtigt werden, und ein Antrag.
    @key p10/abs4/satz1 -/
def regelungNachBilligkeit (nutzungNachAbs1 antrag : Bool) (rechtmaessigeNutzungWesentlichBeeintraechtigt : Wertung) : Wertung :=
  if nutzungNachAbs1 && antrag then rechtmaessigeNutzungWesentlichBeeintraechtigt else .nein

/-- § 10 Abs 4 Satz 2 WRG: Bindet der Bescheid noch? Er verliert die Bindung bei anderer Einigung oder wesentlicher Änderung der Verhältnisse.
    @key p10/abs4/satz2 -/
def bescheidBindet (parteienAndersGeeinigt : Bool) (verhaeltnisseWesentlichGeaendert : Wertung) : Wertung :=
  if parteienAndersGeeinigt then .nein else verhaeltnisseWesentlichGeaendert.nicht

/-- § 11 Abs 1 WRG: Bestimmt der Bewilligungsbescheid alles, was er jedenfalls bestimmen muss (Ort, Maß und Art)? `true` ist nur diese Vollständigkeit, nicht die Rechtmäßigkeit.
    @key p11/abs1 -/
def bestimmtOrtMassArt (ort mass art : Bool) : Bool := ort && mass && art

/-- Die Antwort zur Sicherstellung nach § 11 Abs 2 und 3. -/
inductive Sicherstellung where
  /-- Die Behörde kann eine angemessene Sicherstellung auferlegen (Ermessen). -/
  | kannAuferlegen
  /-- Die Voraussetzungen fehlen. -/
  | nichtAuferlegen
  /-- Die auferlegte Sicherstellung bleibt: Der Grund besteht noch. -/
  | bleibt
  /-- Der Grund ist weggefallen: Die Aufhebung ist zu veranlassen (Abs 3). -/
  | aufzuheben
  /-- Offen. -/
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 2 und 3 WRG. `ausnahmsweiseNotwendig` beschreibt vor dem Auferlegen, ob die Sicherstellung ausnahmsweise notwendig erscheint, danach, ob der Grund noch besteht.
    @key p11/abs2
    @key p11/abs3 -/
def sicherstellung (bereitsAuferlegt : Bool) (grund : Wertung) : Sicherstellung :=
  match bereitsAuferlegt, grund with
  | _, .offen => .offen
  | false, .ja => .kannAuferlegen
  | false, .nein => .nichtAuferlegen
  | true, .ja => .bleibt
  | true, .nein => .aufzuheben

/-- Im Werkskanal ist das Schöpfen frei, alles darüber nur mit Anordnung. -/
theorem werkskanal_schoepfen :
    werkskanalLaesstZu true .nein = .ja ∧ werkskanalLaesstZu false .nein = .nein ∧ werkskanalLaesstZu false .ja = .ja ∧ werkskanalLaesstZu false .offen = .offen := by
  decide

/-- Gegenüberliegende Ufer verschiedener Eigentümer: je die Hälfte; bei einem Eigentümer oder anderem Rechtsverhältnis nicht; ungeklärt offen. -/
theorem uferhaelfte_beispiele :
    uferHaelfte true .nein 101 = .recht 50 ∧ uferHaelfte false .nein 100 = .nichtNachAbs3 ∧ uferHaelfte true .ja 100 = .nichtNachAbs3 ∧
    uferHaelfte true .offen 100 = .offen := by
  decide

/-- Die Regelung nach Billigkeit braucht alle Merkmale; mit anderer Einigung bindet der Bescheid nicht mehr. -/
theorem billigkeit_beispiele :
    regelungNachBilligkeit true true .ja = .ja ∧ regelungNachBilligkeit true false .ja = .nein ∧ regelungNachBilligkeit false true .ja = .nein ∧
    regelungNachBilligkeit true true .offen = .offen ∧ bescheidBindet true .nein = .nein ∧ bescheidBindet false .nein = .ja ∧
    bescheidBindet false .ja = .nein ∧ bescheidBindet false .offen = .offen := by
  decide

/-- Alle drei Angaben sind nötig. -/
theorem ort_mass_art :
    bestimmtOrtMassArt true true true = true ∧ bestimmtOrtMassArt false true true = false ∧ bestimmtOrtMassArt true false true = false ∧
    bestimmtOrtMassArt true true false = false := by
  decide

/-- Sicherstellung: fünf Ausgänge. -/
theorem sicherstellung_beispiele :
    sicherstellung false .ja = .kannAuferlegen ∧ sicherstellung false .nein = .nichtAuferlegen ∧ sicherstellung true .ja = .bleibt ∧
    sicherstellung true .nein = .aufzuheben ∧ sicherstellung true .offen = .offen := by
  decide

/-- § 8 Abs 2: Am privaten Fluss, Bach oder See braucht es beides; eines allein ist kein gestatteter Gebrauch, auch wenn alle Merkmale des Abs 1 zutreffen. Eine neue Anlage nimmt die Freistellung,
    ohne Einwirkung bleibt es aber bei keiner Bewilligung nach § 9. Ein Teich hat die Freistellung des § 8 Abs 2 nicht. -/
theorem privat_braucht_beides :
    beurteile .privatFlussBachSee ⟨true, true, true, true, true, true, true, true, false⟩ true false = .bewilligungspflichtig ∧
    beurteile .privatFlussBachSee ⟨true, true, true, true, true, true, true, false, true⟩ true false = .bewilligungspflichtig ∧
    beurteile .privatFlussBachSee ⟨false, false, false, false, false, false, false, true, true⟩ true false = .gemeingebrauch ∧
    beurteile .privatFlussBachSee ⟨false, false, false, false, false, false, false, true, true⟩ true true = .bewilligungspflichtig ∧
    beurteile .privatSonstiges ⟨true, true, true, true, true, true, true, true, true⟩ true false = .bewilligungspflichtig := by
  decide

end AustrianLawLean.WRG.Benutzung
