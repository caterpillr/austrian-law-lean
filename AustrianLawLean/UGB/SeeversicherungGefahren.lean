import AustrianLawLean.Grundlagen.Wertung

/-!
# Seeversicherung: Welche Gefahren der Versicherer trägt und welche Schäden ausgenommen sind (§§ 820, 821 UGB)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 820 (`NOR12022357`), § 821 (`NOR12022358`).

Weiter zitiert (nicht Gegenstand dieses Moduls), in den geltenden Fassungen: § 485 (`NOR12022016`), § 486 (`NOR12022017`), § 513 (`NOR12022044`), § 538 (`NOR12022069`), § 732 (`NOR12022269`), § 819 (`NOR12022356`).

Fünftes Buch ‚Seehandel‘, Zehnter Abschnitt, Vierter Titel ‚Umfang der Gefahr‘. Laut RIS in Kraft seit 1. März 1939 (je eine Fassung). **Geltung:** formell geltendes Recht, selten angewendet, so in OGH 7Ob116/17k, 7Ob212/10t und 6Ob295/98w (§§ 474 bis 480; nach der RIS-Anmerkung zu § 662 gibt es keine österreichischen Häfen).

**Verweise.** § 485 (Haftung des Reeders für die Besatzung) und § 486 (beschränkte Haftung) sind in ReederReederei gerechnet, § 513 (Zustand des Schiffes vor der Reise) in Schiffer, §§ 538 bis 541 in SchifferLadungVerbodmung, § 732 in HavereiSicherheitDispache. § 820 Abs 2 Z 5 nennt die Verbodmung; das Bodmereirecht der §§ 679 bis 699 ist außer Kraft (Ablauf des 31. Dezember 2006) und wird hier nicht nachgebaut.

**Lesarten.**
* § 821: Die Ziffern gelten nur für die genannten Versicherungsarten; für andere (etwa eine Forderungsversicherung) nimmt § 821 die Schäden der Z 1, 2, 3 und 5 nicht aus, § 820 Abs 1 bleibt.
* Ob der Vertrag einen nach § 821 ausgenommenen Schaden einschließen kann, sagt § 821 nicht; § 820 Abs 1 nennt ‚Vorschriften oder durch Vertrag‘. Dann ist das Ergebnis offen.
* § 821 Z 3 ‚in dem Maße‘: Nur der auf die Verzögerung entfallende Teilbetrag wird ersetzt.
* § 821 Z 3 nennt jede ‚auf Güter oder Fracht sich beziehende Versicherung‘, weiter als Z 5 (‚Versicherung von Gütern oder imaginärem Gewinn‘). Die Versicherung des imaginären Gewinns und der Provision (beides an verschifften Gütern, § 824 Abs 1) bezieht sich auf Güter; Z 3 gilt für sie. Gegenlesart: Die Ziffer meine nur die Versicherung der Güter und der Fracht selbst.

Zitate:
* **§ 820 UGB:**
  * § 820 Abs 1: „Der Versicherer trägt alle Gefahren, denen Schiff oder Ladung während der Dauer der Versicherung ausgesetzt sind, soweit nicht durch die nachfolgenden Vorschriften oder durch Vertrag ein anderes bestimmt ist.“
  * § 820 Abs 2 Satz 1: „Er trägt insbesondere:“
  * § 820 Abs 2 Z 1: „die Gefahr der Naturereignisse und der sonstigen Seeunfälle, auch wenn diese durch das Verschulden eines Dritten veranlaßt sind, wie Eindringen des Seewassers, Strandung, Schiffbruch, Sinken, Feuer, Explosion, Blitz, Erdbeben, Beschädigung durch Eis usw.;“
  * § 820 Abs 2 Z 2: „die Gefahr des Krieges und der Verfügungen von hoher Hand;“
  * § 820 Abs 2 Z 3: „die Gefahr des auf Antrag eines Dritten angeordneten, von dem Versicherten nicht verschuldeten Arrestes;“
  * § 820 Abs 2 Z 4: „die Gefahr des Diebstahls sowie die Gefahr des Seeraubs, der Plünderung und sonstiger Gewalttätigkeiten;“
  * § 820 Abs 2 Z 5: „die Gefahr der Verbodmung der versicherten Güter zur Fortsetzung der Reise oder der Verfügung über die Güter durch Verkauf oder durch Verwendung zu gleichem Zwecke (§§ 538 bis 541, 732);“
  * § 820 Abs 2 Z 6: „die Gefahr der Unredlichkeit oder des Verschuldens einer Person der Schiffsbesatzung, sofern daraus für den versicherten Gegenstand ein Schaden entsteht;“
  * § 820 Abs 2 Z 7: „die Gefahr des Zusammenstoßes von Schiffen, und zwar ohne Unterschied, ob der Versicherte infolge des Zusammenstoßes unmittelbar oder ob er mittelbar dadurch einen Schaden erleidet, daß er den einem Dritten zugefügten Schaden zu ersetzen hat.“
* **§ 821 UGB:**
  * § 821 Satz 1: „Dem Versicherer fallen die nachstehend bezeichneten Schäden nicht zur Last:“
  * § 821 Z 1: „bei der Versicherung von Schiff oder Fracht: der Schaden, welcher daraus entsteht, daß das Schiff in einem nicht seetüchtigen Zustand oder nicht gehörig ausgerüstet oder bemannt oder ohne die erforderlichen Papiere (§ 513) in See gesandt ist; der Schaden, welcher außer dem Falle des Zusammenstoßes von Schiffen daraus entsteht, daß der Reeder für den durch eine Person der Schiffsbesatzung einem Dritten zugefügten Schaden haften muß (§§ 485, 486);“
  * § 821 Z 2: „bei einer auf das Schiff sich beziehenden Versicherung: der Schaden an Schiff und Zubehör, welcher nur eine Folge der Abnutzung des Schiffes im gewöhnlichen Gebrauch ist; der Schaden an Schiff und Zubehör, welcher nur durch Alter, Fäulnis oder Wurmfraß verursacht wird;“
  * § 821 Z 3: „bei einer auf Güter oder Fracht sich beziehenden Versicherung der Schaden, welcher durch die natürliche Beschaffenheit der Güter, namentlich durch inneren Verderb, Schwinden, gewöhnliche Leckage und dergleichen, oder durch mangelhafte Verpackung der Güter entsteht oder an diesen durch Ratten oder Mäuse verursacht wird; wenn jedoch die Reise durch einen Unfall, für den der Versicherer haftet, ungewöhnlich verzögert wird, so hat der Versicherer den unter dieser Nummer bezeichneten Schaden in dem Maße zu ersetzen, in welchem die Verzögerung dessen Ursache ist;“
  * § 821 Z 4: „der Schaden, welcher von dem Versicherten vorsätzlich oder fahrlässig verursacht wird; der Versicherer hat jedoch den von dem Versicherten durch die fehlerhafte Führung des Schiffes verursachten Schaden zu ersetzen, es sei denn, daß dem Versicherten eine bösliche Handlungsweise zur Last fällt;“
  * § 821 Z 5: „bei der Versicherung von Gütern oder imaginärem Gewinn der Schaden, welcher von dem Ablader, Empfänger oder Kargadeur in dieser Eigenschaft vorsätzlich oder fahrlässig verursacht wird.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (RIS-Judikatur): Justiz-Rechtssätze je ‚UGB §N‘ und ‚HGB §N‘ für die Paragraphen 815 bis 849; Treffer nur zu ‚HGB §821‘ (zwei Rechtssätze aus 7Ob16/91). Wortsuchen in Rechtssätzen und Entscheidungstexten von Justiz, VwGH und VfGH: ‚Seeversicherung‘ (Justiz 0 Rechtssätze, 2 Entscheidungstexte: 6Ob590/88 und 1Ob517/52), ‚Transportversicherung Seegefahr‘ (1 Entscheidungstext, 7Ob116/17k), ‚Dispache‘ (1 Entscheidungstext, 7Ob42/88), ‚Kriegsklausel‘ (3 Justiz-Rechtssätze, 2 Entscheidungstexte); ‚große Haverei‘, ‚besondere Haverei‘, ‚Haverei UND Versicherer‘, ‚Franchise UND Seeversicherung‘, ‚Abandon UND Versicherung‘, ‚Kriegsmolest‘, ‚frei von Kriegsmolest‘ und ‚nur für Seegefahr‘: keine Treffer. VwGH und VfGH zu keinem dieser Suchworte.

Zu § 821 Z 3 liegt die Entscheidung 7Ob16/91 vom 11. Juli 1991 vor (Seetransport von Chemikalien; maßgeblich waren die Allgemeinen Österreichischen Seetransport-Versicherungsbedingungen, AÖS 1975, nicht das Gesetz; die Sache ging zurück). Volltext gelesen:
* OGH 7Ob16/91, ECLI:AT:OGH0002:1991:0070OB00016.91.0711.000: »Diese Rechtsansicht ergibt sich auch, wie das Berufungsgericht zutreffend erkannt hat, aus der Auslegung des § 821 Z 3 HGB, dem Prototyp der Seetransportversicherungen, wonach mit derartigen Klauseln nur Schäden ausgeschlossen werden sollen, für die andere Umstände, als die versicherte Gefahr ursächlich sind«
* OGH RS0043524 (7Ob16/91) betrifft den Gegenbeweis des Versicherers bei unversehrt abgeladenen Gütern (Beweisfrage nach den Versicherungsbedingungen), OGH RS0049405 (7Ob16/91) die Klausel über Temperatureinflüsse der AÖS; beide sind unter ‚HGB §821 Abs6‘ verschlagwortet, § 821 hat keine Absätze. Der Wortlaut des Gesetzes ist davon nicht betroffen.

Zu § 820 Abs 1: OGH 1Ob517/52 vom 2. Juli 1952 (Haftung eines Spediteurs, der bei der Versicherung eines Überseetransports unklar beraten hatte; für die Seestrecke galten §§ 778 ff HGB und die ADS). Der Satz steht in der Begründung, mit der der OGH ein Argument der Revision gegen die Versicherung aller Gefahren zurückwies; er stützt das Modell (`alle_gefahren_820`). ‚Ausdrücklich‘ sagt § 820 Abs 1 selbst nicht. Volltext gelesen:
* OGH 1Ob517/52, ECLI:AT:OGH0002:1952:0010OB00517.52.0702.000: »Die anwaltlich vertretene Revisionswerberin übersieht, daß in der Seeversicherung alle Risken eingeschlossen sind, soweit sie nicht ausdrücklich abbedeutung sind (§ 820 Abs. 1 HGB.).«

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt.

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 821 Z 4 spricht vom Verschulden des Versicherten; ob Verschulden seiner Leute (außer den in Z 5 genannten) zählt, sagt die Ziffer nicht.
* § 821 Z 1 sagt nicht, wen die Beweislast trifft, dass der Schaden aus dem Mangel entsteht.

## Befunde

* **Befund:** Der Versicherer trägt jede Gefahr der See, auch Krieg, Arrest ohne eigene Schuld, Diebstahl, Seeraub und Zusammenstoß; Ausnahmen stehen in § 821 oder im Vertrag (`alle_gefahren_820`, `vertrag_820`).
* **Befund:** Kein Ersatz etwa für ein seeuntüchtiges Schiff, gewöhnliche Abnutzung, natürlichen Verderb (auch bei der Versicherung des erhofften Gewinns an Gütern) oder eigenes Verschulden; Führungsfehler am Ruder ersetzt der Versicherer doch, außer es war böswillig (‚böslich‘) (`schiff_821`, `gueter_821`, `verschulden_821`).
* **Befund:** Bei ungewöhnlicher Verzögerung durch einen versicherten Unfall wird der auf sie entfallende Verderb ersetzt (`verzoegerung_821`).

## Nicht modelliert

* Ob ein Schiff seetüchtig ist, ob eine Verzögerung ungewöhnlich ist und wie viel Schaden auf sie entfällt (Eingaben).
* Die Dauer der Gefahr (§§ 823 bis 829) und die Grenzen der Zahlung (§§ 840 bis 847).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 820, 821 UGB (Seeversicherung: getragene Gefahren und ausgenommene Schäden) | `alle_gefahren_820`, `schiff_821`, `gueter_821`, `verschulden_821`, `verzoegerung_821`

namespace AustrianLawLean.UGB.SeeversicherungGefahren

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Worauf sich die Versicherung bezieht. -/
inductive Versicherungsart where
  | schiff
  | gueter
  | fracht
  | imaginaererGewinn
  /-- Provision, die von verschifften Gütern zu verdienen ist (§ 824 Abs 1). -/
  | provision
  | sonstige
  deriving DecidableEq, Repr

/-- Die Gefahren, die § 820 Abs 2 als Beispiele nennt, und jede andere (Abs 1: alle). -/
inductive Gefahr where
  /-- Z 1: Naturereignisse und sonstige Seeunfälle, auch durch Verschulden eines Dritten. -/
  | naturSeeunfall (durchDrittverschulden : Bool)
  /-- Z 2: Krieg und Verfügungen von hoher Hand. -/
  | kriegHoheHand
  /-- Z 3: Arrest auf Antrag eines Dritten. `vomVersichertenVerschuldet`: Z 3 nennt nur den nicht verschuldeten. -/
  | arrestDritter (vomVersichertenVerschuldet : Wertung)
  /-- Z 4: Diebstahl, Seeraub, Plünderung, Gewalttätigkeiten. -/
  | diebstahlSeeraubGewalt
  /-- Z 5: Verbodmung, Verkauf oder Verwendung zur Fortsetzung der Reise (§§ 538 bis 541, 732). -/
  | verbodmungVerfuegung
  /-- Z 6: Unredlichkeit oder Verschulden einer Person der Besatzung. -/
  | besatzung
  /-- Z 7: Zusammenstoß, unmittelbar oder mittelbar durch Ersatz an einen Dritten. -/
  | zusammenstoss (mittelbar : Bool)
  | sonstige
  deriving DecidableEq, Repr

/-- Die Schiffsmängel des § 821 Z 1 (ohne Proviant: ihn nennt Z 1 nicht, anders als § 513). -/
structure Schiffsmaengel where
  nichtSeetuechtig : Wertung
  nichtGehoerigAusgeruestet : Wertung
  nichtGehoerigBemannt : Wertung
  ohnePapiere : Wertung
  deriving DecidableEq, Repr

/-- Liegt ein Mangel der Z 1 vor? -/
def maengel821 (m : Schiffsmaengel) : Wertung :=
  Wertung.oder (Wertung.oder m.nichtSeetuechtig m.nichtGehoerigAusgeruestet) (Wertung.oder m.nichtGehoerigBemannt m.ohnePapiere)

/-- Die Umstände des Schadens, soweit § 821 auf sie abstellt. -/
structure Umstaende where
  maengel : Schiffsmaengel
  /-- Z 1: Der Schaden entsteht daraus (‚welcher daraus entsteht‘), dass das Schiff so in See gesandt ist. -/
  schadenAusMangel : Wertung
  /-- Z 1: Der Schaden entsteht daraus, dass der Reeder für einen Schaden eines Dritten durch die Besatzung haften muss (§§ 485, 486). -/
  ausReederHaftungFuerBesatzung : Wertung
  /-- Z 2: nur Abnutzung im gewöhnlichen Gebrauch. -/
  nurAbnutzung : Wertung
  /-- Z 2: nur Alter, Fäulnis oder Wurmfraß. -/
  nurAlterFaeulnisWurm : Wertung
  /-- Z 3: natürliche Beschaffenheit der Güter (innerer Verderb, Schwinden, gewöhnliche Leckage). -/
  natuerlicheBeschaffenheit : Wertung
  mangelhafteVerpackung : Wertung
  rattenOderMaeuse : Wertung
  /-- Z 3: ungewöhnliche Verzögerung der Reise durch einen Unfall, für den der Versicherer haftet. -/
  ungewoehnlicheVerzoegerung : Wertung
  /-- Z 3: der Teil des Schadens, dessen Ursache die Verzögerung ist (‚none‘: nicht bekannt). -/
  verzoegerungsanteilCent : Option Nat
  /-- Z 4: vom Versicherten vorsätzlich oder fahrlässig verursacht. -/
  vomVersichertenVerschuldet : Wertung
  /-- Z 4: durch fehlerhafte Führung des Schiffes. -/
  fehlerhafteSchiffsfuehrung : Wertung
  boeslich : Wertung
  /-- Z 5: vorsätzlich oder fahrlässig von Ablader, Empfänger oder Kargadeur in dieser Eigenschaft verursacht. -/
  vonAbladerEmpfaengerKargadeur : Wertung
  deriving DecidableEq, Repr

/-- Was der Vertrag über den Schaden bestimmt. -/
inductive Abrede where
  | keine
  | ausgeschlossen
  | einbezogen
  deriving DecidableEq, Repr

/-- Die Entscheidung: haftet der Versicherer, und für welchen Teil in Cent (‚none‘: offen). -/
structure Deckung where
  haftet : Wertung
  gedecktCent : Option Nat
  deriving DecidableEq, Repr

/-- Trifft einer der Ausschlüsse außer Z 3 zu? Z 1 nur bei Schiff und Fracht (beim Reederhaftungsschaden nicht beim Zusammenstoß), Z 2 nur beim Schiff, Z 4 immer (außer fehlerhafter Führung ohne bösliches Handeln), Z 5 bei Gütern und imaginärem Gewinn. Beim verschuldeten Arrest ist der Schaden vom Versicherten verursacht (Z 3 des § 820 nennt nur den nicht verschuldeten).

@key 10001702/p821/t1/satz1
@key 10001702/p821/z1
@key 10001702/p821/z2
@key 10001702/p821/z4
@key 10001702/p821/z5 -/
def ausgeschlossen821 (art : Versicherungsart) (g : Gefahr) (u : Umstaende) : Wertung :=
  let zusammenstoss : Bool := match g with | .zusammenstoss _ => true | _ => false
  let arrest : Wertung := match g with | .arrestDritter v => v | _ => .nein
  let z1 := match art with
    | .schiff | .fracht =>
      Wertung.oder (Wertung.und (maengel821 u.maengel) u.schadenAusMangel)
        (Wertung.und u.ausReederHaftungFuerBesatzung (Wertung.ofBool (!zusammenstoss)))
    | _ => .nein
  let z2 := match art with
    | .schiff => Wertung.oder u.nurAbnutzung u.nurAlterFaeulnisWurm
    | _ => .nein
  let z4 := Wertung.und (Wertung.oder u.vomVersichertenVerschuldet arrest)
    (Wertung.und u.fehlerhafteSchiffsfuehrung u.boeslich.nicht).nicht
  let z5 := match art with
    | .gueter | .imaginaererGewinn => u.vonAbladerEmpfaengerKargadeur
    | _ => .nein
  Wertung.oder z1 (Wertung.oder z2 (Wertung.oder z4 z5))

/-- § 821 Z 3: Trifft der Ausschluss für natürliche Beschaffenheit, Verpackung, Ratten und Mäuse zu? Bei jeder auf Güter oder Fracht sich beziehenden Versicherung, also auch beim imaginären Gewinn und bei der Provision (Lesart im Kopf).

@key 10001702/p821/z3 -/
def beschaffenheit821 (art : Versicherungsart) (u : Umstaende) : Wertung :=
  match art with
  | .gueter | .fracht | .imaginaererGewinn | .provision => Wertung.oder u.natuerlicheBeschaffenheit (Wertung.oder u.mangelhafteVerpackung u.rattenOderMaeuse)
  | _ => .nein

/-- § 821 Z 3 Halbsatz 2: Der nach Z 3 verbleibende Teil des Schadens: ohne Beschaffenheitsursache alles, mit ihr nichts, außer bei ungewöhnlicher Verzögerung durch einen getragenen Unfall der auf sie entfallende Anteil. ‚none‘: offen. -/
def nachBeschaffenheit821 (besch : Wertung) (u : Umstaende) (schadenCent : Nat) : Option Nat :=
  match besch with
  | .nein => some schadenCent
  | .ja =>
    match u.ungewoehnlicheVerzoegerung, u.verzoegerungsanteilCent with
    | .nein, _ => some 0
    | .ja, some a => some (min a schadenCent)
    | _, some 0 => some 0
    | _, _ => none
  | .offen => none

/-- Haftet der Versicherer für diesen Schaden (in Cent)? Grundsatz: alle Gefahren (§ 820 Abs 1, mit den Beispielen des Abs 2), außer § 821 oder der Vertrag nimmt den Schaden aus. Ohne Dauer (§§ 823 ff) und ohne Grenzen (§§ 840 ff).

@key 10001702/p820/abs1
@key 10001702/p820/abs2/satz1
@key 10001702/p820/abs2/z1
@key 10001702/p820/abs2/z2
@key 10001702/p820/abs2/z3
@key 10001702/p820/abs2/z4
@key 10001702/p820/abs2/z5
@key 10001702/p820/abs2/z6
@key 10001702/p820/abs2/z7 -/
def deckung (art : Versicherungsart) (g : Gefahr) (u : Umstaende) (abrede : Abrede) (schadenCent : Nat) : Deckung :=
  if abrede = .ausgeschlossen then ⟨.nein, some 0⟩
  else
    let weg := ausgeschlossen821 art g u
    let besch := beschaffenheit821 art u
    let z3 := nachBeschaffenheit821 besch u schadenCent
    let nach821 : Deckung :=
      if weg = .ja ∨ (besch ≠ .nein ∧ z3 = some 0) then ⟨.nein, some 0⟩
      else if weg = .nein then
        match z3 with
        | some c => ⟨.ja, some c⟩
        | none => ⟨.offen, none⟩
      else ⟨.offen, none⟩
    if abrede = .einbezogen ∧ nach821 ≠ ⟨.ja, some schadenCent⟩ then ⟨.offen, none⟩ else nach821

/-! ## Sätze -/

/-- Muster: kein Ausschluss. -/
def keinAusschluss : Umstaende :=
  ⟨⟨.nein, .nein, .nein, .nein⟩, .nein, .nein, .nein, .nein, .nein, .nein, .nein, .nein, none, .nein, .nein, .nein, .nein⟩

/-- **Befund (§ 820 Abs 1, 2):** Ohne Ausschluss und Abrede wird jeder Schaden jeder Gefahr bei jeder Versicherungsart getragen, auch bei Drittverschulden und mittelbarem Zusammenstoßschaden. Nur der verschuldete Arrest fällt weg. -/
theorem alle_gefahren_820 (art : Versicherungsart) (g : Gefahr) (n : Nat)
    (h : ∀ v, g = .arrestDritter v → v = .nein) : deckung art g keinAusschluss .keine n = ⟨.ja, some n⟩ := by
  have hw : ausgeschlossen821 art g keinAusschluss = .nein := by
    cases g with
    | arrestDritter v =>
      have := h v rfl
      subst this
      cases art <;> rfl
    | _ => cases art <;> rfl
  have hb : beschaffenheit821 art keinAusschluss = .nein := by cases art <;> rfl
  simp [deckung, hw, hb, nachBeschaffenheit821]

/-- **Befund (§ 820 Abs 2 Z 3, § 821 Z 4):** Der vom Versicherten verschuldete Arrest ist nicht gedeckt, ein offenes Verschulden lässt offen. -/
theorem arrest_820 :
    deckung .schiff (.arrestDritter .ja) keinAusschluss .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .schiff (.arrestDritter .nein) keinAusschluss .keine 100 = ⟨.ja, some 100⟩ ∧
      deckung .schiff (.arrestDritter .offen) keinAusschluss .keine 100 = ⟨.offen, none⟩ := by decide

/-- **Befund (§ 821 Z 1):** Mangel des Schiffes und Haftung des Reeders nur bei Schiff und Fracht; beim Zusammenstoß fällt der Reederhaftungsausschluss weg. -/
theorem schiff_821 :
    maengel821 keinAusschluss.maengel = .nein ∧ deckung .schiff .sonstige { keinAusschluss with maengel := ⟨.ja, .nein, .nein, .nein⟩, schadenAusMangel := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .fracht .sonstige { keinAusschluss with maengel := ⟨.nein, .nein, .nein, .ja⟩, schadenAusMangel := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .schiff .sonstige { keinAusschluss with maengel := ⟨.ja, .nein, .nein, .nein⟩ } .keine 100 = ⟨.ja, some 100⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with maengel := ⟨.ja, .nein, .nein, .nein⟩, schadenAusMangel := .ja } .keine 100 = ⟨.ja, some 100⟩ ∧
      deckung .schiff .sonstige { keinAusschluss with ausReederHaftungFuerBesatzung := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .schiff (.zusammenstoss true) { keinAusschluss with ausReederHaftungFuerBesatzung := .ja } .keine 100 = ⟨.ja, some 100⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with ausReederHaftungFuerBesatzung := .ja } .keine 100 = ⟨.ja, some 100⟩ := by decide

/-- **Befund (§ 821 Z 2, 3, 5):** Abnutzung nur beim Schiff, Verderb bei allem, was sich auf Güter oder Fracht bezieht, Ablader und andere nur bei Gütern und Gewinn. -/
theorem gueter_821 :
    deckung .schiff .sonstige { keinAusschluss with nurAbnutzung := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .schiff .sonstige { keinAusschluss with nurAlterFaeulnisWurm := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with nurAbnutzung := .ja } .keine 100 = ⟨.ja, some 100⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .fracht .sonstige { keinAusschluss with mangelhafteVerpackung := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with rattenOderMaeuse := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .schiff .sonstige { keinAusschluss with rattenOderMaeuse := .ja } .keine 100 = ⟨.ja, some 100⟩ ∧
      deckung .imaginaererGewinn .sonstige { keinAusschluss with vonAbladerEmpfaengerKargadeur := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with vonAbladerEmpfaengerKargadeur := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .fracht .sonstige { keinAusschluss with vonAbladerEmpfaengerKargadeur := .ja } .keine 100 = ⟨.ja, some 100⟩ ∧
      deckung .imaginaererGewinn .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .provision .sonstige { keinAusschluss with rattenOderMaeuse := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .provision .sonstige { keinAusschluss with vonAbladerEmpfaengerKargadeur := .ja } .keine 100 = ⟨.ja, some 100⟩ := by decide

/-- **Befund (§ 821 Z 3):** Bei ungewöhnlicher Verzögerung wird nur der auf sie entfallende Teil ersetzt, nie mehr als der Schaden. -/
theorem verzoegerung_821 :
    deckung .gueter .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja, ungewoehnlicheVerzoegerung := .ja, verzoegerungsanteilCent := some 40 } .keine 100 = ⟨.ja, some 40⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja, ungewoehnlicheVerzoegerung := .ja, verzoegerungsanteilCent := some 150 } .keine 100 = ⟨.ja, some 100⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja, ungewoehnlicheVerzoegerung := .ja, verzoegerungsanteilCent := some 0 } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja, ungewoehnlicheVerzoegerung := .nein, verzoegerungsanteilCent := some 40 } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja, ungewoehnlicheVerzoegerung := .offen, verzoegerungsanteilCent := some 40 } .keine 100 = ⟨.offen, none⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja, ungewoehnlicheVerzoegerung := .offen, verzoegerungsanteilCent := some 0 } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja, ungewoehnlicheVerzoegerung := .ja } .keine 100 = ⟨.offen, none⟩ := by decide

/-- **Befund (§ 821 Z 4):** Eigenes Verschulden schließt aus, außer bei fehlerhafter Führung ohne bösliches Handeln. -/
theorem verschulden_821 :
    deckung .schiff .sonstige { keinAusschluss with vomVersichertenVerschuldet := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with vomVersichertenVerschuldet := .ja, fehlerhafteSchiffsfuehrung := .ja } .keine 100 = ⟨.ja, some 100⟩ ∧
      deckung .schiff .sonstige { keinAusschluss with vomVersichertenVerschuldet := .ja, fehlerhafteSchiffsfuehrung := .ja, boeslich := .ja } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .schiff .sonstige { keinAusschluss with vomVersichertenVerschuldet := .ja, fehlerhafteSchiffsfuehrung := .ja, boeslich := .offen } .keine 100 = ⟨.offen, none⟩ := by decide

/-- **Befund (§ 820 Abs 1):** Der Vertrag kann ausschließen; ein Einschluss eines ausgenommenen Schadens ist offen. -/
theorem vertrag_820 :
    deckung .schiff .kriegHoheHand keinAusschluss .ausgeschlossen 100 = ⟨.nein, some 0⟩ ∧
      deckung .schiff .kriegHoheHand keinAusschluss .einbezogen 100 = ⟨.ja, some 100⟩ ∧
      deckung .schiff .sonstige { keinAusschluss with nurAbnutzung := .ja } .einbezogen 100 = ⟨.offen, none⟩ := by decide

/-- **Befund:** Feststehend schlägt offen: Ist der Verderb ohne Verzögerung ausgeschlossen, hilft ein offenes Verschulden nicht. -/
theorem feststehend_821 :
    deckung .gueter .sonstige { keinAusschluss with natuerlicheBeschaffenheit := .ja, vomVersichertenVerschuldet := .offen } .keine 100 = ⟨.nein, some 0⟩ ∧
      deckung .gueter .sonstige { keinAusschluss with vomVersichertenVerschuldet := .offen } .keine 100 = ⟨.offen, none⟩ := by decide

end AustrianLawLean.UGB.SeeversicherungGefahren
