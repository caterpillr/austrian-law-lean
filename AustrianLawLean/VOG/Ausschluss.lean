import AustrianLawLean.VOG.Leistungen

/-!
# Ausschlussgründe (§ 8 VOG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. Verbrechensopfergesetz § 8
(`NOR40218027`).

Zitate:
* **§ 8 Abs 1 VOG:** „Von den Hilfeleistungen sind Opfer ausgeschlossen, wenn sie 1. an der Tat beteiligt
  gewesen sind, 2. ohne einen von der Rechtsordnung anerkannten Grund den Täter zu dem verbrecherischen
  Angriff vorsätzlich veranlaßt oder sich ohne anerkennenswerten Grund grob fahrlässig der Gefahr
  ausgesetzt haben, Opfer eines Verbrechens zu werden, 3. an einem Raufhandel teilgenommen und dabei die
  Körperverletzung oder die Gesundheitsschädigung (§ 1 Abs. 1) erlitten haben oder 4. es schuldhaft
  unterlassen haben, zur Aufklärung der Tat, zur Ausforschung des Täters oder zur Feststellung des
  Schadens beizutragen.“
* **§ 8 Abs 2 VOG:** „Von den Hilfeleistungen sind Hinterbliebene (§ 1 Abs. 4) ausgeschlossen, wenn 1.
  sie oder das Opfer an der Tat beteiligt gewesen sind, 2. sie oder das Opfer ohne einen von der
  Rechtsordnung anerkannten Grund den Täter zu dem verbrecherischen Angriff vorsätzlich veranlaßt haben
  oder 3. sie es schuldhaft unterlassen haben, zur Aufklärung der Tat, zur Ausforschung des Täters oder
  zur Feststellung des Schadens beizutragen.“
* **§ 8 Abs 3 VOG:** „Von Hilfeleistungen sind Personen ausgeschlossen, die auf ihre Schadenersatzansprüche
  aus dem Verbrechen verzichtet haben. Weiters sind Personen ausgeschlossen soweit sie auf Grund
  ausländischer gesetzlicher Vorschriften gleichartige staatliche Leistungen erhalten können, sofern es
  sich nicht um Unionsbürger handelt, die die Handlung nach § 1 Abs. 1 in Österreich (§ 1 Abs. 6 Z 1)
  erlitten haben.“
* **§ 8 Abs 4 VOG:** „Von Hilfeleistungen nach § 2 Z 1, Z 5 lit. c, Z 6 und Z 7 sind Personen
  ausgeschlossen, die ein ihnen zumutbares Heil- oder Rehabilitationsverfahren ablehnen oder durch ihr
  Verhalten den Erfolg eines solchen Verfahrens gefährden oder vereiteln.“
* **§ 8 Abs 5 VOG:** „Der Ersatz des Verdienst- oder Unterhaltsentganges (§ 2 Z. 1) ist in dem Ausmaß zu
  mindern, als es das Opfer oder der Hinterbliebene vorsätzlich oder grob fahrlässig unterlassen hat, zur
  Minderung des Schadens beizutragen.“
* **§ 8 Abs 6 VOG:** „Von der orthopädischen Versorgung (§ 2 Z 3) sind Personen ausgeschlossen, die auf
  Grund gesetzlicher Vorschriften Anspruch auf gleichartige Leistungen haben. Schadenersatzansprüche auf
  Grund bürgerlichrechtlicher Vorschriften gelten nicht als gleichartige Leistungen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "VOG §8" --gericht Vwgh` (5. 12. 2026): 2 Treffer, beide gelesen.
* **VwGH 2011/11/0025 (ECLI:AT:VWGH:2014:2011110025.X02):** „Ein Ausschlussgrund nach § 8 Abs. 1 Z 2
  zweiter Fall VOG 1972 ist dann gegeben, wenn der Betroffene sich ohne anerkennenswerten Grund grob
  fahrlässig der Gefahr ausgesetzt hat, Opfer eines Verbrechens zu werden.“ und „Grobe Fahrlässigkeit liegt
  dann vor, wenn der Schaden als wahrscheinlich vorhersehbar war“, mit schwerer subjektiver
  Vorwerfbarkeit. Das Modell nimmt die grobe Fahrlässigkeit als Parameter (`grobAusgesetzt`).
* **VwGH 2012/11/0209 (ECLI:AT:VWGH:2015:2012110209.X04):** Der Unbeteiligte nach § 1 Abs 1 (damals Z 2)
  hängt davon ab, ob man an dem Raufhandel unbeteiligt war; bei tätlicher Teilnahme wäre zugleich
  „der Ausschlussgrund des § 8 Abs. 1 Z 3 VOG 1972 verwirklicht“. Das Modell trennt beides: `Anspruch`
  (Unbeteiligter) und hier (Raufhandel).

## Befunde

* **Raufhandel schließt alles aus (`raufhandel_schliesst_alles_aus`):** Wer an einem Raufhandel
  teilgenommen und dabei die Körperverletzung erlitten hat, bekommt keine einzige Hilfeleistung, auch keine
  Heilfürsorge oder Pauschale (§ 8 Abs 1 Z 3).
* **Hinterbliebene sind milder gestellt (`hinterbliebene_ohne_raufhandel_und_selbstgefaehrdung`):** Für
  Hinterbliebene fehlen die Gründe der Z 2 zweiter Fall (grob fahrlässige Selbstgefährdung) und der Z 3
  (Raufhandel); sie sind nur bei Beteiligung, vorsätzlicher Veranlassung und schuldhaftem Unterlassen
  ausgeschlossen (§ 8 Abs 2). Das gilt wörtlich: § 8 Abs 2 Z 2 spricht von „veranlaßt“, nicht von
  grober Fahrlässigkeit.
* **Weigerung trifft nur vier Leistungsgruppen (`weigerung_heilverfahren_nur_abs4`):** Wer ein zumutbares
  Heil- oder Rehabilitationsverfahren ablehnt, verliert nur Verdienstentgang, Zuschuss oder Darlehen,
  soziale Rehabilitation und Pflegezulage (§ 8 Abs 4), nicht die Heilfürsorge oder die Pauschale.
* **Mindern statt ausschließen:** Bei Schadensminderungspflicht (Abs 5) wird nur der Verdienstentgang
  gemindert, nicht ausgeschlossen (nicht modelliert, nur zitiert).

**Annahmen:** Alle Gründe sind Parameter (Feststellungen der Behörde); das Modell prüft nur die Folge.
Die Teilnahme am Raufhandel ist als Raufhandel mit Verletzung des Opfers ein Bool.

## Nicht modelliert

* Die Feststellung der Gründe: „Beteiligung“, grobe Fahrlässigkeit (siehe VwGH 2011/11/0025), Zumutbarkeit
  eines Heilverfahrens, Verschulden an der unterlassenen Mitwirkung, Anzeige bei einer Behörde (das Gesetz
  nennt Beitrag zur Aufklärung, nicht ausdrücklich die Anzeige).
* Das Ausmaß der Minderung nach Abs 5, „soweit“ in Abs 3 Satz 2 (nur teilweise Ausschluss), die
  Gleichartigkeit der Leistungen im Einzelnen, Ausschluss „nachträglich“ (Ende nach § 10 Abs 2).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VOG.Ausschluss

open Leistungen

/-- Die Ausschlussgründe, nach Absatz und Ziffer. -/
inductive Grund where
  /-- § 8 Abs 1 Z 1, Abs 2 Z 1: Beteiligung an der Tat. -/
  | beteiligung
  /-- § 8 Abs 1 Z 2 erster Fall, Abs 2 Z 2: vorsätzliche Veranlassung des Täters. -/
  | veranlassung
  /-- § 8 Abs 1 Z 2 zweiter Fall: grob fahrlässige Selbstgefährdung ohne anerkennenswerten Grund. -/
  | selbstgefaehrdung
  /-- § 8 Abs 1 Z 3: Teilnahme an einem Raufhandel mit Verletzung. -/
  | raufhandel
  /-- § 8 Abs 1 Z 4, Abs 2 Z 3: schuldhaft keinen Beitrag zur Aufklärung geleistet. -/
  | keineMitwirkung
  /-- § 8 Abs 3 Satz 1: Verzicht auf Schadenersatzansprüche. -/
  | verzicht
  /-- § 8 Abs 3 Satz 2: ausländische gleichartige staatliche Leistungen möglich. -/
  | auslandsleistung
  deriving DecidableEq, Repr

/-- Das Verhalten des Opfers oder Hinterbliebenen und seiner Lage. -/
structure Verhalten where
  /-- Opfer, oder bei Hinterbliebenen: sie oder das Opfer, haben sich an der Tat beteiligt. -/
  beteiligt : Bool := false
  /-- Den Täter vorsätzlich ohne anerkannten Grund veranlasst. -/
  veranlasst : Bool := false
  /-- Sich ohne anerkennenswerten Grund grob fahrlässig der Gefahr ausgesetzt (nur Opfer). -/
  grobAusgesetzt : Bool := false
  /-- Am Raufhandel teilgenommen und dabei verletzt worden (nur Opfer). -/
  raufhandel : Bool := false
  /-- Schuldhaft unterlassen, zur Aufklärung beizutragen. -/
  unterlassenMitzuwirken : Bool := false
  /-- Auf Schadenersatzansprüche verzichtet. -/
  verzichtet : Bool := false
  /-- Kann ausländische gleichartige staatliche Leistungen erhalten. -/
  auslandsleistungMoeglich : Bool := false
  /-- Unionsbürger mit Handlung in Österreich (§ 1 Abs 6 Z 1): Ausnahme in Abs 3 Satz 2. -/
  unionsbuergerInlandstat : Bool := false
  /-- Zumutbares Heil- oder Rehabilitationsverfahren abgelehnt oder vereitelt (Abs 4). -/
  heilverfahrenVereitelt : Bool := false
  /-- Anspruch auf gleichartige orthopädische Leistungen aus gesetzlichen Vorschriften (Abs 6). -/
  gleichartigerAnspruch : Bool := false
  deriving DecidableEq, Repr

/-- Gründe, die das Opfer selbst betreffen: § 8 Abs 1 und 3. -/
def gruendeOpfer (v : Verhalten) : List Grund :=
  (if v.beteiligt then [Grund.beteiligung] else []) ++
  (if v.veranlasst then [Grund.veranlassung] else []) ++
  (if v.grobAusgesetzt then [Grund.selbstgefaehrdung] else []) ++
  (if v.raufhandel then [Grund.raufhandel] else []) ++
  (if v.unterlassenMitzuwirken then [Grund.keineMitwirkung] else []) ++
  (if v.verzichtet then [Grund.verzicht] else []) ++
  (if v.auslandsleistungMoeglich && !v.unionsbuergerInlandstat then [Grund.auslandsleistung] else [])

/-- Gründe bei Hinterbliebenen: § 8 Abs 2 (nur Beteiligung, Veranlassung, Unterlassen) und Abs 3. -/
def gruendeHinterbliebene (v : Verhalten) : List Grund :=
  (if v.beteiligt then [Grund.beteiligung] else []) ++
  (if v.veranlasst then [Grund.veranlassung] else []) ++
  (if v.unterlassenMitzuwirken then [Grund.keineMitwirkung] else []) ++
  (if v.verzichtet then [Grund.verzicht] else []) ++
  (if v.auslandsleistungMoeglich && !v.unionsbuergerInlandstat then [Grund.auslandsleistung] else [])

/-- § 8 Abs 4: Die Gruppen, die ein abgelehntes oder vereiteltes Heil- oder Rehabilitationsverfahren
    ausschließt: § 2 Z 1, Z 5 lit c, Z 6 und Z 7. -/
def abs4Gruppe : Leistung → Bool
  | .verdienstentgang => true
  | .zuschussDarlehen => true
  | .sozialeRehabilitation => true
  | .pflegezulage => true
  | _ => false

/-- Ist die Leistung für diese Person ausgeschlossen (Opfer)? Allgemeine Gründe schließen alle
    Leistungen aus (Abs 1, 3); dazu Abs 4 für vier Gruppen und Abs 6 für die orthopädische
    Versorgung. -/
def opferAusgeschlossen (v : Verhalten) (l : Leistung) : Bool :=
  !(gruendeOpfer v).isEmpty || (v.heilverfahrenVereitelt && abs4Gruppe l) ||
    (v.gleichartigerAnspruch && decide (l = .orthopaedischeVersorgung))

/-- Ist die Leistung für Hinterbliebene ausgeschlossen? Abs 2 und 3, dazu Abs 4 und 6 wie beim
    Opfer. -/
def hinterbliebeneAusgeschlossen (v : Verhalten) (l : Leistung) : Bool :=
  !(gruendeHinterbliebene v).isEmpty || (v.heilverfahrenVereitelt && abs4Gruppe l) ||
    (v.gleichartigerAnspruch && decide (l = .orthopaedischeVersorgung))

/-- Befund (§ 8 Abs 1 Z 3): Raufhandel schließt jede Hilfeleistung aus. -/
theorem raufhandel_schliesst_alles_aus (v : Verhalten) (h : v.raufhandel = true) (l : Leistung) :
    opferAusgeschlossen v l = true := by
  simp [opferAusgeschlossen, gruendeOpfer, h]

/-- Befund (§ 8 Abs 2): Für Hinterbliebene sind Raufhandel und grob fahrlässige Selbstgefährdung des
    Opfers keine Ausschlussgründe. -/
theorem hinterbliebene_ohne_raufhandel_und_selbstgefaehrdung (v : Verhalten) :
    gruendeHinterbliebene { v with raufhandel := true, grobAusgesetzt := true } =
      gruendeHinterbliebene { v with raufhandel := false, grobAusgesetzt := false } := by
  simp [gruendeHinterbliebene]

/-- Befund (§ 8 Abs 4): Die Weigerung, an einem zumutbaren Heilverfahren teilzunehmen, schließt allein
    nur § 2 Z 1, Z 5 lit c, Z 6 und Z 7 aus: Heilfürsorge, Krisenintervention und Pauschale bleiben. -/
theorem weigerung_heilverfahren_nur_abs4 (v : Verhalten) (hg : gruendeOpfer v = [])
    (hg2 : v.gleichartigerAnspruch = false) (hw : v.heilverfahrenVereitelt = true) (l : Leistung) :
    opferAusgeschlossen v l = abs4Gruppe l := by
  simp [opferAusgeschlossen, hg, hg2, hw]

/-- Beispiele für alle Ausgänge: ohne Gründe nichts ausgeschlossen; Beteiligung, Raufhandel und
    Selbstgefährdung schließen aus; Verweigerung des Heilverfahrens trifft Verdienstentgang, nicht
    Heilfürsorge; der Unionsbürger mit Inlandstat wird trotz Auslandsleistung nicht ausgeschlossen;
    Hinterbliebene sind bei Raufhandel des Opfers nicht ausgeschlossen. -/
theorem beispiele_ausschluss :
    opferAusgeschlossen {} .heilfuersorge = false ∧
    opferAusgeschlossen { beteiligt := true } .heilfuersorge = true ∧
    opferAusgeschlossen { raufhandel := true } .pauschalentschaedigung = true ∧
    opferAusgeschlossen { grobAusgesetzt := true } .heilfuersorge = true ∧
    opferAusgeschlossen { heilverfahrenVereitelt := true } .verdienstentgang = true ∧
    opferAusgeschlossen { heilverfahrenVereitelt := true } .heilfuersorge = false ∧
    opferAusgeschlossen { gleichartigerAnspruch := true } .orthopaedischeVersorgung = true ∧
    opferAusgeschlossen { gleichartigerAnspruch := true } .heilfuersorge = false ∧
    opferAusgeschlossen { verzichtet := true } .bestattungskosten = true ∧
    opferAusgeschlossen { auslandsleistungMoeglich := true } .heilfuersorge = true ∧
    opferAusgeschlossen { auslandsleistungMoeglich := true, unionsbuergerInlandstat := true }
      .heilfuersorge = false ∧
    hinterbliebeneAusgeschlossen { raufhandel := true, grobAusgesetzt := true } .bestattungskosten
      = false ∧
    hinterbliebeneAusgeschlossen { veranlasst := true } .bestattungskosten = true ∧
    hinterbliebeneAusgeschlossen { unterlassenMitzuwirken := true } .zusatzleistung = true := by
  decide

end AustrianLawLean.VOG.Ausschluss
