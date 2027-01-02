import AustrianLawLean.Grundlagen.Bundesland
import AustrianLawLean.EisbG.Genehmigung

/-!
# Welche Behörde ist zuständig? (§§ 12 und 13 EisbG)

Fassung: RIS, Eisenbahngesetz 1957 (Gesetzesnummer `10011302`), geltende Fassung am 2. Jänner 2027. § 12 (`NOR40263658`), § 13 (`NOR40176406`), § 13a (`NOR40228433`), § 13b (`NOR40151269`).

* **Grundregel:** Soweit nichts anderes gilt, ist der Landeshauptmann für Nebenbahnen, Straßenbahnen und nicht-öffentliche Bahnen zuständig, auch für den Verkehr darauf (§ 12 Abs 1).
* **Ministerium:** alle Angelegenheiten der Hauptbahnen und der Verkehrsunternehmen sowie eine Liste einzelner Angelegenheiten (§ 12 Abs 2).
* **Örtlich:** bei bestimmten Angelegenheiten der Landeshauptmann des Bundeslandes des Hauptwohnsitzes (Sitzes) des Antragstellers (Abs 1a).
* **Ermächtigung:** Das Ministerium kann den örtlich zuständigen Landeshauptmann im Einzelfall ermächtigen (Abs 3).

## Rechtsprechung

Abgefragt am 2. Jänner 2027 mit `ris.py judikatur "EisenbahnG 1957 §…" --gericht Vwgh` und `--gericht Vfgh` sowie `ris.py judikatur "EisbG §…" --gericht Justiz` (der OGH führt das Gesetz als „EisbG“; unter „EisenbahnG 1957“ gibt es dort keine Treffer). Gelesen sind die Rechtssätze, nicht die Entscheidungstexte.
Treffer VwGH/VfGH/OGH: § 12 37/2/0, § 13 1/0/0, § 13b 0/0/0.

* **VfGH B 532/84** (VfSlg 10912/1986) und **VwGH Ko 2018/03/0001** (ECLI:AT:VWGH:2018:KO2018030001.K20.1): Die Übertragung an den Landeshauptmann ist eine Verfahrensanordnung für den Einzelfall. Im Modell ist das die Eingabe `ermaechtigt`.
* **VwGH Ko 2018/03/0001** (ECLI:AT:VWGH:2018:KO2018030001.K21): Die Zuständigkeit für alle Angelegenheiten der Hauptbahnen liegt beim Bundesminister.
* **VwGH 2010/03/0097** (ECLI:AT:VWGH:2010:2010030097.X02) legt § 12 Abs 3 Z 4 lit a zu Anträgen nach § 21a Abs 3 weit aus; diese Angelegenheit ist im Modell nicht eigens geführt.
* **VwGH 2008/03/0046** (ECLI:AT:VWGH:2011:2008030046.X03) betrifft die Rechtslage vor BGBl I 125/2006 (Bezirksverwaltungsbehörde für Anschlussbahnen).
* Die übrigen Rechtssätze betreffen den Rechtszug (BVwG) und ältere Fassungen.

## Annahmen

* Zeitlich: Gerechnet wird die geltende Fassung. § 9b, § 12 Abs 1a, § 14c, § 15c, § 15j Abs 2, § 17 und § 17c gelten in der Fassung BGBl I 115/2024 erst ab dem Tag nach dessen Kundmachung (§ 245 Abs 14); für Sachverhalte davor ist das Modell nicht anwendbar.
* Eine Zuständigkeit der Schienen-Control Kommission, der Schieneninfrastruktur-Dienstleistungsgesellschaft oder einer Bezirksverwaltungsbehörde aus anderen Bestimmungen gibt der Aufrufer als Sonderzuständigkeit ein; sie geht vor.
* § 12 Abs 2 Z 6 bis 10 sind als ein Merkmal zusammengefasst (`merkmalZ6bis10`): Die Anlage, das Fahrzeug oder die Einrichtung dient auch einer Hauptbahn, oder das Unternehmen betreibt auch eine Hauptbahn. Bei der In-Eid-Nahme (Z 10) muss das Unternehmen neben der Hauptbahn eine Neben- oder Straßenbahn betreiben; nicht-öffentliche Bahnen nennt Z 10 im Unterschied zu Z 9 nicht.
* Die Ermächtigung nach Abs 3 ist als getroffene Entscheidung eingegeben; ob die Zweckmäßigkeit vorlag, wird nicht geprüft.

## Nicht modelliert

* @nicht-modelliert 10011302/p13/abs1: allgemeine Aufgabe der Behörde, die Genehmigungen zum Bau und Betrieb zu erteilen; die Voraussetzungen stehen bei den einzelnen Genehmigungen.
* @nicht-modelliert 10011302/p13/abs2: Ermessen der Behörde, aus Sicherheitsgründen technische Organe zu entsenden.
* @nicht-modelliert 10011302/p13/abs4: Zusammenarbeit von Ministerium und Schienen-Control Kommission, reine Behördenorganisation.
* @nicht-modelliert 10011302/p13/abs5: Anhörung des Ministeriums vor Entscheidungen der Schienen-Control Kommission, Verfahren zwischen Behörden.
* @nicht-modelliert 10011302/p13/abs6: Anhörung der Schienen-Control Kommission vor Entscheidungen des Ministeriums, Verfahren zwischen Behörden.
* @nicht-modelliert 10011302/p13/abs7: Verordnungsermächtigung für Kostenbeiträge.
* @nicht-modelliert 10011302/p13a: Jahresbericht des Ministeriums und Datenübermittlung, Behördenorganisation ohne Rechtsfolge für Bürger oder Unternehmen.
* @nicht-modelliert 10011302/p13b: Darstellung und Berücksichtigung von Sicherheitsempfehlungen, reine Wertung der Behörde.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 12, 13 Abs 3 EisbG: sachliche und örtliche Zuständigkeit, Staatskommissär | `eisbg_strassenbahn_landeshauptmann`, `eisbg_hauptbahn_ministerium`, `eisbg_oertlich_wohnsitz`

namespace AustrianLawLean.EisbG.Zustaendigkeit

open AustrianLawLean.EisbG.Genehmigung (Bahnart)
open AustrianLawLean.Grundlagen

/-- Die zuständige Behörde. -/
inductive Behoerde where
  /-- Die Bundesministerin oder der Bundesminister für Verkehr (Bezeichnung je nach Fassung). -/
  | ministerium
  | landeshauptmann
  /-- Schienen-Control Kommission. -/
  | schienenControlKommission
  /-- Schieneninfrastruktur-Dienstleistungsgesellschaft mbH. -/
  | schieneninfrastrukturGesellschaft
  | bezirksverwaltungsbehoerde
  /-- § 8 Abs 2: Das Gesetz gilt für diese Bahn nicht. -/
  | gesetzNichtAnwendbar
  deriving DecidableEq, Repr

/-- Die Art der Angelegenheit, soweit § 12 sie unterscheidet. -/
inductive Angelegenheit where
  /-- Konzessionsantrag (§ 14a). -/
  | konzession
  /-- § 14c: Konzession für den Erwerber. -/
  | erwerb
  /-- § 14d: Verlängerung. -/
  | verlaengerung
  /-- § 14e: Entziehung der Konzession. -/
  | entziehung
  /-- § 21a Abs 3. -/
  | paragraph21aAbs3
  /-- § 25. -/
  | paragraph25
  /-- § 28 Abs 1: Bewilligung der Einstellung des Betriebes. -/
  | einstellung
  /-- § 28 Abs 6: Erklärung der dauernden Einstellung. -/
  | erklaerungEinstellung
  /-- Baugenehmigung, Antrag nach § 31g, Betriebsbewilligung für Eisenbahnanlagen oder nicht ortsfeste Sicherungseinrichtungen. -/
  | anlagenGenehmigung
  /-- Bauartgenehmigung, § 32d und Betriebsbewilligung für Schienenfahrzeuge. -/
  | fahrzeugGenehmigung
  /-- Bauartgenehmigung und § 33c für sicherungstechnische Einrichtungen. -/
  | sicherungstechnikGenehmigung
  /-- § 21 Abs 6 und 8. -/
  | paragraph21Abs6und8
  /-- In-Eid-Nahme von Eisenbahnaufsichtsorganen (Z 10: Unternehmen mit Hauptbahnen und dazu Neben- oder Straßenbahnen). -/
  | inEidNahme
  /-- Angelegenheiten der Eisenbahnverkehrsunternehmen im Sinn des § 1b (Dienste auf Hauptbahnen oder vernetzten Nebenbahnen; wer nur eine Straßenbahn betreibt, ist keines). -/
  | verkehrsunternehmen
  /-- Schulungseinrichtungen und sachverständige Prüfer. -/
  | schulungOderPruefer
  /-- 8. bis 11. Teil einschließlich Aufsicht. -/
  | teil8bis11
  /-- Aufgaben der nationalen Sicherheitsbehörde aus unmittelbar anwendbarem EU-Recht zu Interoperabilität oder Sicherheit. -/
  | unionsrechtlicheSicherheitsaufgabe
  /-- Eine andere Angelegenheit. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 12 Abs 2 Z 2 und 3: Angelegenheiten nicht-Hauptbahnen, die beim Ministerium liegen (bei vernetzten Nebenbahnen zusätzlich § 21a Abs 3 und § 25). -/
def ministeriumBeiNebenbahn : Bahnart → Angelegenheit → Bool
  | .vernetzteNebenbahn, a => a == .konzession || a == .erwerb || a == .verlaengerung || a == .entziehung || a == .paragraph21aAbs3 || a == .paragraph25 || a == .einstellung || a == .erklaerungEinstellung
  | .nichtVernetzteNebenbahn, a => a == .konzession || a == .erwerb || a == .verlaengerung || a == .entziehung || a == .einstellung || a == .erklaerungEinstellung
  | _, _ => false

/-- § 12 Abs 2 Z 4, 5, 11 und 12: Angelegenheiten, die für jede Bahn beim Ministerium liegen. -/
def ministeriumImmer (a : Angelegenheit) : Bool :=
  a == .verkehrsunternehmen || a == .schulungOderPruefer || a == .teil8bis11 || a == .unionsrechtlicheSicherheitsaufgabe

/-- § 12 Abs 2 Z 6 bis 10: Angelegenheiten, die beim Ministerium liegen, wenn die Anlage, das Fahrzeug oder das Unternehmen auch eine Hauptbahn betrifft. -/
def ministeriumWennAuchHauptbahn (a : Angelegenheit) : Bool :=
  a == .anlagenGenehmigung || a == .fahrzeugGenehmigung || a == .sicherungstechnikGenehmigung || a == .paragraph21Abs6und8 || a == .inEidNahme

/-- § 12 Abs 1 und 2: Sachlich zuständige Behörde. `ausgenommenNach8Abs2`: Das Gesetz gilt für die Bahn nicht (`EisbG/Bahnarten.lean`). `sonder` ist eine aus anderen Bestimmungen folgende Zuständigkeit, `merkmalZ6bis10` das Merkmal der Z 6 bis 10, `ermaechtigt` die Ermächtigung nach Abs 3.
    * @key 10011302/p12/abs1
    * @key 10011302/p12/abs2/satz1
    * @key 10011302/p12/abs2/z1
    * @key 10011302/p12/abs2/z2/satz1
    * @key 10011302/p12/abs2/z2/lita
    * @key 10011302/p12/abs2/z2/litb
    * @key 10011302/p12/abs2/z2/litc
    * @key 10011302/p12/abs2/z3/satz1
    * @key 10011302/p12/abs2/z3/lita
    * @key 10011302/p12/abs2/z3/litb
    * @key 10011302/p12/abs2/z3/litc
    * @key 10011302/p12/abs2/z4
    * @key 10011302/p12/abs2/z5
    * @key 10011302/p12/abs2/z6
    * @key 10011302/p12/abs2/z7
    * @key 10011302/p12/abs2/z8
    * @key 10011302/p12/abs2/z9
    * @key 10011302/p12/abs2/z10
    * @key 10011302/p12/abs2/z11
    * @key 10011302/p12/abs2/z12
    * @key 10011302/p12/abs3/satz1
    * @key 10011302/p12/abs3/z1
    * @key 10011302/p12/abs3/z2
    * @key 10011302/p12/abs3/z3 -/
def sachlich (ausgenommenNach8Abs2 : Bool) (sonder : Option Behoerde) (bahn : Bahnart) (a : Angelegenheit) (merkmalZ6bis10 ermaechtigt : Bool) : Behoerde :=
  if ausgenommenNach8Abs2 then .gesetzNichtAnwendbar else
  match sonder with
  | some b => b
  | none =>
    if bahn == .hauptbahn || ministeriumImmer a || ministeriumBeiNebenbahn bahn a || (merkmalZ6bis10 && ministeriumWennAuchHauptbahn a) then
      (if ermaechtigt then .landeshauptmann else .ministerium)
    else .landeshauptmann

/-- **Straßenbahn:** Konzession, Verlängerung und Entziehung liegen beim Landeshauptmann. -/
theorem eisbg_strassenbahn_landeshauptmann (b : Bool) :
    sachlich false none .strassenbahn .konzession false b = .landeshauptmann ∧
    sachlich false none .strassenbahn .verlaengerung false b = .landeshauptmann ∧
    sachlich false none .strassenbahn .entziehung false b = .landeshauptmann := by
  cases b <;> decide

/-- **Hauptbahn:** Alles, was nicht besonders geregelt ist, liegt beim Ministerium, außer es ermächtigt den Landeshauptmann. -/
theorem eisbg_hauptbahn_ministerium (a : Angelegenheit) (h : Bool) :
    sachlich false none .hauptbahn a h false = .ministerium ∧ sachlich false none .hauptbahn a h true = .landeshauptmann := by
  simp [sachlich]

/-- Beispiele zur Liste: Konzessionen für Nebenbahnen liegen beim Ministerium, vernetzt oder nicht; § 25 nur bei der vernetzten; für Nebenbahnen sonst der Landeshauptmann; Anlagen, die auch der Hauptbahn dienen, das Ministerium. -/
example :
    sachlich false none .vernetzteNebenbahn .konzession false false = .ministerium ∧
    sachlich false none .nichtVernetzteNebenbahn .konzession false false = .ministerium ∧
    sachlich false none .vernetzteNebenbahn .paragraph25 false false = .ministerium ∧
    sachlich false none .nichtVernetzteNebenbahn .paragraph25 false false = .landeshauptmann ∧
    sachlich false none .vernetzteNebenbahn .paragraph21aAbs3 false false = .ministerium ∧
    sachlich false none .nichtVernetzteNebenbahn .paragraph21aAbs3 false false = .landeshauptmann ∧
    sachlich false none .nichtVernetzteNebenbahn .erwerb false false = .ministerium ∧
    sachlich false none .vernetzteNebenbahn .erklaerungEinstellung false false = .ministerium ∧
    sachlich false none .vernetzteNebenbahn .einstellung false false = .ministerium ∧
    sachlich false none .vernetzteNebenbahn .anlagenGenehmigung false false = .landeshauptmann ∧
    sachlich false none .vernetzteNebenbahn .anlagenGenehmigung true false = .ministerium ∧
    sachlich false none .anschlussbahn .fahrzeugGenehmigung true false = .ministerium ∧
    sachlich false none .materialbahn .sicherungstechnikGenehmigung false false = .landeshauptmann ∧
    sachlich false none .materialbahn .inEidNahme true false = .ministerium ∧
    sachlich false none .materialbahn .paragraph21Abs6und8 true false = .ministerium ∧
    sachlich false none .materialbahn .konzession true false = .landeshauptmann ∧
    sachlich false none .strassenbahn .verkehrsunternehmen false false = .ministerium ∧
    sachlich false none .strassenbahn .schulungOderPruefer false false = .ministerium ∧
    sachlich false none .strassenbahn .teil8bis11 false false = .ministerium ∧
    sachlich false none .strassenbahn .unionsrechtlicheSicherheitsaufgabe false false = .ministerium ∧
    sachlich false none .strassenbahn .sonstige true true = .landeshauptmann ∧
    sachlich false (some .schienenControlKommission) .hauptbahn .konzession false false = .schienenControlKommission ∧
    sachlich false (some .bezirksverwaltungsbehoerde) .strassenbahn .sonstige false false = .bezirksverwaltungsbehoerde ∧
    sachlich false (some .schieneninfrastrukturGesellschaft) .anschlussbahn .sonstige false false = .schieneninfrastrukturGesellschaft ∧
    sachlich true (some .schienenControlKommission) .materialbahn .konzession true true = .gesetzNichtAnwendbar ∧
    sachlich true none .materialbahn .sonstige false false = .gesetzNichtAnwendbar := by decide

/-- Welche Angelegenheiten bei Nebenbahnen beim Ministerium liegen, Punkt für Punkt: vernetzt acht, nicht vernetzt sechs. -/
example :
    [Angelegenheit.konzession, .erwerb, .verlaengerung, .entziehung, .paragraph21aAbs3, .paragraph25, .einstellung, .erklaerungEinstellung].all (fun a => ministeriumBeiNebenbahn .vernetzteNebenbahn a) = true ∧
    [Angelegenheit.konzession, .erwerb, .verlaengerung, .entziehung, .einstellung, .erklaerungEinstellung].all (fun a => ministeriumBeiNebenbahn .nichtVernetzteNebenbahn a) = true ∧
    [Angelegenheit.paragraph21aAbs3, .paragraph25, .anlagenGenehmigung, .fahrzeugGenehmigung, .sonstige].all (fun a => !ministeriumBeiNebenbahn .nichtVernetzteNebenbahn a) = true ∧
    [Angelegenheit.anlagenGenehmigung, .fahrzeugGenehmigung, .sicherungstechnikGenehmigung, .paragraph21Abs6und8, .inEidNahme, .konzession, .sonstige].all (fun a => !ministeriumBeiNebenbahn .vernetzteNebenbahn a || a == .konzession) = true ∧
    [Angelegenheit.anlagenGenehmigung, .fahrzeugGenehmigung, .sicherungstechnikGenehmigung, .paragraph21Abs6und8, .inEidNahme].all (fun a => ministeriumWennAuchHauptbahn a) = true ∧
    ministeriumWennAuchHauptbahn .konzession = false := by decide

/-! ## Örtliche Zuständigkeit (§ 12 Abs 1a) -/

/-- Wofür § 12 Abs 1a den örtlich zuständigen Landeshauptmann nennt. -/
inductive OertlicherAnlass where
  /-- Z 1: bundesländerüberschreitende Straßenbahn (lit a Konzession, lit b §§ 14c, 14d, lit c § 28 Abs 1, lit d § 28 Abs 6). -/
  | strassenbahnBundeslandUeberschreitend (a : Angelegenheit)
  /-- Z 2: Bauartgenehmigung oder § 32d für Fahrzeuge für Neben- oder Straßenbahnen und nicht-öffentliche Bahnen, nicht für Hauptbahnen. -/
  | fahrzeugeNebenUndNichtOeffentlich
  /-- Z 3: Bauartgenehmigung oder § 33c für Sicherungseinrichtungen von Nebenbahn und nicht-öffentlicher Bahn, nicht Hauptbahn. -/
  | sicherungstechnikNebenUndNichtOeffentlich
  /-- Alles andere. -/
  | sonstiges
  deriving DecidableEq, Repr

/-- Ergebnis zur örtlichen Zuständigkeit. -/
inductive Oertlich where
  /-- Der Landeshauptmann dieses Bundeslandes. -/
  | landeshauptmannVon (land : Bundesland)
  /-- § 12 Abs 1a sagt dafür nichts (dann gelten andere Regeln, etwa § 3 AVG). -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- § 12 Abs 1a: Bei diesen Anlässen ist der Landeshauptmann jenes Bundeslandes örtlich zuständig, in dem der Antragsteller seinen Hauptwohnsitz (Sitz) hat. `wohnsitz` ist `none`, wenn er in Österreich keinen hat.
    * @key 10011302/p12/abs1a/satz1
    * @key 10011302/p12/abs1a/z1/satz1
    * @key 10011302/p12/abs1a/z1/lita
    * @key 10011302/p12/abs1a/z1/litb
    * @key 10011302/p12/abs1a/z1/litc
    * @key 10011302/p12/abs1a/z1/litd
    * @key 10011302/p12/abs1a/z2
    * @key 10011302/p12/abs1a/z3 -/
def oertlich (anlass : OertlicherAnlass) (wohnsitz : Option Bundesland) : Oertlich :=
  let genannt : Bool := match anlass with
    | .strassenbahnBundeslandUeberschreitend a => a == .konzession || a == .erwerb || a == .verlaengerung || a == .einstellung || a == .erklaerungEinstellung
    | .fahrzeugeNebenUndNichtOeffentlich => true
    | .sicherungstechnikNebenUndNichtOeffentlich => true
    | .sonstiges => false
  match genannt, wohnsitz with
  | true, some l => .landeshauptmannVon l
  | _, _ => .nichtGeregelt

/-- **Örtlich:** Für eine Straßenbahn über die Landesgrenze entscheidet der Landeshauptmann am Sitz des Antragstellers. -/
theorem eisbg_oertlich_wohnsitz :
    oertlich (.strassenbahnBundeslandUeberschreitend .konzession) (some .wien) = .landeshauptmannVon .wien ∧
    oertlich (.strassenbahnBundeslandUeberschreitend .konzession) none = .nichtGeregelt ∧
    oertlich (.strassenbahnBundeslandUeberschreitend .entziehung) (some .wien) = .nichtGeregelt ∧
    oertlich (.strassenbahnBundeslandUeberschreitend .erwerb) (some .salzburg) = .landeshauptmannVon .salzburg ∧
    oertlich (.strassenbahnBundeslandUeberschreitend .verlaengerung) (some .salzburg) = .landeshauptmannVon .salzburg ∧
    oertlich (.strassenbahnBundeslandUeberschreitend .einstellung) (some .tirol) = .landeshauptmannVon .tirol ∧
    oertlich (.strassenbahnBundeslandUeberschreitend .erklaerungEinstellung) (some .tirol) = .landeshauptmannVon .tirol ∧
    oertlich .fahrzeugeNebenUndNichtOeffentlich (some .kaernten) = .landeshauptmannVon .kaernten ∧
    oertlich .sicherungstechnikNebenUndNichtOeffentlich (some .kaernten) = .landeshauptmannVon .kaernten ∧
    oertlich .sonstiges (some .kaernten) = .nichtGeregelt := by decide

/-! ## Staatskommissär (§ 13 Abs 3) -/

/-- Welche Sitzung ein Staatskommissär besuchen soll. -/
inductive Sitzung where
  /-- Z 1: Organe eines Eisenbahninfrastrukturunternehmens, in denen nicht nur laufende Geschäftsfälle behandelt werden. -/
  | unternehmen (nichtNurLaufendeGeschaefte : Bool)
  /-- Z 2: Organe einer Gesellschaft mit einer Beteiligung in Prozent am Stamm-, Grund- oder Eigenkapital, mit dem Unternehmen als Gegenstand oder nicht. -/
  | beteiligte (prozent : Nat) (unternehmenIstGegenstand : Bool)
  deriving DecidableEq, Repr

/-- § 13 Abs 3: Kann das Ministerium einen Staatskommissär entsenden? `kann` ist Ermessen.
    * @key 10011302/p13/abs3/satz1
    * @key 10011302/p13/abs3/z1
    * @key 10011302/p13/abs3/z2
    * @key 10011302/p13/abs3/s1/satz1 -/
def staatskommissaerEntsendbar : Sitzung → Bool
  | .unternehmen n => n
  | .beteiligte p g => 50 ≤ p && g

/-- Wer die Vergütung für den Staatskommissär zahlt. -/
inductive Zahler where
  | infrastrukturunternehmen
  | beteiligteGesellschaft
  deriving DecidableEq, Repr

/-- § 13 Abs 3 Schlussteil: Das Unternehmen oder die beteiligte Gesellschaft, zu deren Sitzungen der Staatskommissär entsandt wird, zahlt eine Vergütung, deren Höhe das Ministerium durch Bescheid festsetzt. Ohne zulässige Entsendung schuldet niemand.
    * @key 10011302/p13/abs3/s1/satz2 -/
def verguetungsschuldner (s : Sitzung) : Option Zahler :=
  if !staatskommissaerEntsendbar s then none
  else match s with
    | .unternehmen _ => some .infrastrukturunternehmen
    | .beteiligte _ _ => some .beteiligteGesellschaft

example :
    staatskommissaerEntsendbar (.unternehmen true) = true ∧ staatskommissaerEntsendbar (.unternehmen false) = false ∧
    staatskommissaerEntsendbar (.beteiligte 50 true) = true ∧ staatskommissaerEntsendbar (.beteiligte 49 true) = false ∧
    staatskommissaerEntsendbar (.beteiligte 60 false) = false ∧
    verguetungsschuldner (.unternehmen true) = some .infrastrukturunternehmen ∧ verguetungsschuldner (.unternehmen false) = none ∧
    verguetungsschuldner (.beteiligte 50 true) = some .beteiligteGesellschaft ∧ verguetungsschuldner (.beteiligte 49 true) = none := by decide

end AustrianLawLean.EisbG.Zustaendigkeit
