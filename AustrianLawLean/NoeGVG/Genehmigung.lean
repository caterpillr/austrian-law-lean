import AustrianLawLean.Grundlagen.Wertung

/-!
# NÖ Grundverkehrsgesetz 2007: Genehmigung von Rechtsgeschäften (§§ 4, 5, 6)

Fassung: RIS, NÖ Grundverkehrsgesetz 2007, Gesetzesnummer 20001061 (Landesrecht Niederösterreich), Fassung vom
14. Dezember 2026. Dokumentnummern: § 1 (`LNO40012331`), § 2 (`LNO40012332`), § 3 (`LNO40041027`),
§ 4 (`LNO40041028`), § 5 (`LNO40041029`), § 6 (`LNO40041030`).

Zitate (wörtlich, RIS):
* **§ 4 Abs 1:** „Unter Lebenden abgeschlossene Rechtsgeschäfte, die zumindest ein land- und forstwirtschaftliches
  Grundstück betreffen, bedürfen der grundverkehrsbehördlichen Genehmigung , wenn sie die Übertragung des
  Eigentumsrechtes oder die Überlassung zur Nutzung zum Gegenstand haben.“
* **§ 5 Abs 1 Einleitung:** „Genehmigungsfrei ist ein Rechtsgeschäft nach § 4, wenn“, mit den Z 1 bis 9 (Auszug):
  Z 3 „durch das Rechtsgeschäft Miteigentum aufgehoben oder die Miteigentumsquote ohne Aufnahme weiterer
  Miteigentümer abgeändert wird“; Z 4 das Grundstück wird „für Zwecke der Hoheitsverwaltung“ oder „für öffentliche Verkehrsanlagen“ oder „für die Errichtung von Kraftwerksbauten, elektrischer Anlagen oder Leitungen“ benötigt, „und dies von einer nach den Verwaltungsvorschriften zuständigen Behörde bestätigt wird“; Z 5 das
  Rechtsgeschäft „zwischen Ehegatten oder eingetragenen Partnern oder Verwandten oder Verschwägerten in gerader Linie,
  zwischen Geschwistern […] weiters zwischen Onkeln und Tanten einerseits sowie Neffen und Nichten […] abgeschlossen
  wird“; Z 6 „innerhalb von zwei Jahren nach rechtskräftiger Scheidung“ […] „zur Aufteilung des ehelichen Gebrauchsvermögens oder der ehelichen Ersparnisse“.
* **§ 5 Abs 1 Z 7 (Auszug):** „in Fällen der Übertragung des Eigentumsrechts das katastrale Flächenausmaß des
  Grundstückes, bei mehreren Grundstücken die katastrale Gesamtfläche aller aneinander angrenzenden land- und
  forstwirtschaftlichen Grundstücke, – 3.000 m² oder – 1.000 m² bei Grundstücken, die zur Gänze oder teilweise
  innerhalb von verordneten Weinbaufluren liegen, nicht übersteigt.“
* **§ 5 Abs 1 Z 8:** „in Fällen der Überlassung zur Nutzung die vertragsgegenständliche land- und forstwirtschaftliche
  Fläche 2 ha nicht übersteigt.“
* **§ 5 Abs 1 Z 9 (Auszug):** „die Agrarbehörde a) Rechte gemäß § 4 Abs. 1 des NÖ landwirtschaftlichen Förderungsfonds- und Siedlungsgesetzes […] zugeteilt hat; b) gemäß § 42 des Flurverfassungs-Landesgesetzes 1975 […] festgestellt hat,
  dass ein Flurbereinigungsübereinkommen zur Durchführung der Flurbereinigung erforderlich ist.“
* **§ 5 Abs 2:** „Verboten sind Umgehungshandlungen zur Erschleichung von den in Abs. 1 angeführten Ausnahmetatbeständen.“
* **§ 6 Abs 1 (Einleitung, Z 1 und 2):** „Die Grundverkehrsbehörde hat einem Rechtsgeschäft die Genehmigung zu erteilen,
  wenn das land- und forstwirtschaftliche Grundstück 1. zum Zweck des Wohnbaues oder zur Erfüllung öffentlicher,
  gemeinnütziger oder kultureller Aufgaben bestimmt ist, es sei denn, dass das Interesse an der Erhaltung der bisherigen
  Nutzung des Grundstückes das Interesse an der neuen Verwendung offenbar überwiegt, mehr Grundflächen als notwendig
  in Anspruch genommen werden oder die land- und forstwirtschaftliche Nutzung der verbleibenden Grundfläche erheblich
  erschwert oder unmöglich gemacht wird oder 2. zum Zweck der Errichtung oder Vergrößerung einer gewerblichen,
  industriellen oder bergbaulichen Anlage bestimmt ist, es sei denn, dass mehr Grundflächen als notwendig in Anspruch
  genommen werden. Die Zweckbestimmung ist durch eine Bescheinigung der Wirtschaftskammer für Niederösterreich glaubhaft zu
  machen.“
* **§ 6 Abs 2 (Satz 1 bis 2, Einleitung und Z 1 bis 4):** „Die Grundverkehrsbehörde hat einem Rechtsgeschäft die Genehmigung
  zu erteilen, wenn es dem allgemeinen Interesse an der Erhaltung, Stärkung oder Schaffung eines leistungsfähigen
  Bauernstandes nicht widerspricht. Soweit ein solches Interesse im Einzelfall nicht besteht, ist die Genehmigung auch
  dann zu erteilen, wenn das Rechtsgeschäft dem Interesse an der Erhaltung, Stärkung oder Schaffung eines wirtschaftlich
  gesunden land- und forstwirtschaftlichen Grundbesitzes nicht widerspricht. Die Genehmigung ist insbesondere nicht zu
  erteilen, wenn 1. der
  Rechtserwerber oder die Rechtserwerberin kein Landwirt oder keine Landwirtin ist und zumindest ein Interessent oder
  eine Interessentin vorhanden ist; 2. das Interesse an der Stärkung oder Schaffung eines oder mehrerer bäuerlicher
  Betriebe das Interesse an der Verwendung aufgrund des vorliegenden Vertrages überwiegt; 3. Gründe zur Annahme
  vorliegen, dass eine ordnungsgemäße Bewirtschaftung des land- und forstwirtschaftlichen Grundstücks nicht zu erwarten
  ist oder dass dieses ohne wichtigen Grund der land- und forstwirtschaftlichen Nutzung entzogen wird oder 4. die
  Gegenleistung den ortsüblichen Verkehrswert ohne ausreichende Begründung erheblich übersteigt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 14. 12. 2026 (`ris.py judikatur`, VwGH mit Suchworten Grundverkehrsgesetz, Genehmigung, Rechtserwerb, LVwG mit Suchworten Grundverkehr, Freizeitwohnsitz): kein Treffer, der eines dieser vier Gesetze betrifft (VwGH: ein Treffer zu Tirol; LVwG: Treffer zu Vorarlberg und Tirol). Die Judikatur zu den Wertungen ist damit nicht eingearbeitet.

## Befunde

* **Eigentum und Nutzungsüberlassung haben verschiedene Flächengrenzen:** Für die Eigentumsübertragung gilt die Grenze von
  3.000 m² (bei Weinbaufluren 1.000 m²), für die Überlassung zur Nutzung die Grenze von 2 ha (§ 5 Abs 1 Z 8). Dieselbe Fläche
  von über 3.000 m² bis 2 ha ist also als Überlassung zur Nutzung genehmigungsfrei, als Eigentumsübertragung dagegen nicht (Z 7
  gilt nur bei Eigentum).
* **Grenzen beidseitig (`eigentum_grenze_3000`, Beispiele):** Genau 3.000 m² beim Eigentum sind noch genehmigungsfrei, 3.001 m²
  nicht mehr; genau 1.000 m² bei Weinbaufluren ebenso; genau 20.000 m² bei Überlassung ebenso (Z 7 und Z 8, „nicht übersteigt“).
* **Abs 1 trägt die Genehmigung allein (`abs1_traegt`):** Ist der Zweck nach § 6 Abs 1 Z 1 oder 2 bejaht (Wohnbau,
  öffentliche Aufgaben, gewerbliche Anlage, jeweils ohne die „es sei denn“-Fälle), ist zu genehmigen, auch wenn ein Grund
  nach § 6 Abs 2 Z 1 bis 4 vorliegt (Lesart, siehe unten; `abs1_traegt` für Z 1, `abs1_traegt_gewerblich` für Z 2).
* **Versagung im Weg des Abs 2 (`versagen_ohne_abs1`):** Trägt Abs 1 nicht (beide Zwecke verneint), schlägt ein
  Versagungsgrund des § 6 Abs 2 Z 1 bis 4 (bewiesen für Z 4, überhöhter Preis) die Erteilung nach Abs 2 Satz 1 und 2.

**Lesart (ausdrücklich):** Die Erteilungsgründe des § 6 Abs 1 Z 1, Z 2 und Abs 2 Satz 1 und 2 werden im Modell als
Alternativen behandelt („erteilen, wenn …“). Die Versagungsgründe des Abs 2 Z 1 bis 4 („insbesondere nicht zu erteilen“)
stehen im Abs 2 und werden als Konkretisierung des Interesses nach Abs 2 Satz 1 und 2 gelesen; sie gelten nach dem Modell
nicht für die Erteilung nach Abs 1. Der Wortlaut ordnet das Verhältnis nicht ausdrücklich. Für diese Lesart spricht, dass
Abs 1 Z 1 und 2 eigene Grenzen haben („es sei denn …“) und dass Abs 2 Z 1 (kein Landwirt, ein Interessent vorhanden) sonst
fast jeden Erwerb zum Wohnbau ausschlösse; eine Entscheidung dazu ist nicht gefunden. Ist keiner der Erteilungsgründe
gegeben (alle verneint), ist das Ergebnis `versagen`: Ohne Erteilungsgrund wird die Genehmigung nicht erteilt (auch das
ist Lesart, § 6 sagt „hat zu erteilen, wenn“, nicht „nur, wenn“). Die „es sei denn“-Klauseln des § 6 Abs 1 Z 1 und Z 2
stecken im Parameter: `wohnbauOderOeffentlich` darf nur `ja` sein, wenn keine dieser Ausnahmen vorliegt. Das ist eine
Eingabe des Aufrufers, keine berechnete Tatsache.

**Annahmen:** (1) Alle Tatsachen (Flächen, Weinbaufluren, Agrarbehördenbescheide, Verwandtschaft, Dauer nach der
Scheidung) sind Pflichtfelder ohne Voreinstellung. (2) Die Wertungen des § 6 sind Parameter vom Typ `Wertung`, Voreinstellung
`offen`. (3) Das Modell erfasst nur den Erwerb an land- und forstwirtschaftlichen Grundstücken nach §§ 4 bis 6. Erwerbe durch
ausländische Personen (§ 2 Z 2, § 3) können nach dem Gesetz zusätzlich genehmigungspflichtig sein, an allen Grundstücken;
das ist nicht modelliert. `frei` heißt deshalb nur: nach §§ 4 und 5 keine Genehmigung nötig.

## Nicht modelliert

* § 4 Abs 2 (Umgehungsgeschäfte mit demselben wirtschaftlichen Zweck) als eigener Tatbestand; § 5 Abs 2 nur als Verbot ohne
  Rechtsfolge im Modell.
* § 5 Abs 1 Z 1 (Liegenschaftsteilungsgesetz §§ 13, 15) und Z 2 (Geh-, Fahr- und Leitungsrechte) sind nicht modelliert. Z 9
  (Agrarbehörde) ist als Tatsache erfasst; ob die Zuteilung oder Flurbereinigung vorliegt, prüft das Modell nicht.
* § 6 Abs 1 Z 1 bis 2 „es sei denn“-Klauseln im Einzelnen (siehe Lesart) und die Bescheinigung der Wirtschaftskammer nach
  Z 2 Satz 2 (sie steckt im Parameter `gewerblich`), § 6 Abs 2 Satz 2 nur mit der Vorbedingung als Wertung `bauernstandInteresseBesteht`.
* § 2 (Geltungsbereich), § 3 (Begriffsbestimmungen, darunter ausländische Personen und der Begriff des land- und forstwirtschaftlichen Grundstücks), die Behörden
  und die Rechtsmittel. Fristen, ausländische Personen, Versteigerung und Strafen: siehe `NoeGVG.Verfahren`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5, 6 NÖ GVG 2007 | `ergebnis`, `eigentum_grenze_3000`, `abs1_traegt`, `abs1_traegt_gewerblich`, `versagen_ohne_abs1`

namespace AustrianLawLean.NoeGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung

/-- Art des Rechtsgeschäfts nach § 4 Abs 1: Eigentumsübertragung oder Überlassung zur Nutzung. -/
inductive Art where
  /-- § 4 Abs 1: Übertragung des Eigentumsrechtes. -/
  | eigentum
  /-- § 4 Abs 1: Überlassung zur Nutzung. -/
  | nutzung
  deriving DecidableEq, Repr

/-- Ein Rechtsgeschäft mit den Tatsachen. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Rechtsgeschaeft where
  /-- § 4 Abs 1: Art. -/
  art : Art
  /-- § 4 Abs 1: betrifft zumindest ein land- und forstwirtschaftliches Grundstück (Eingabe). -/
  landwirtschaftlich : Bool
  /-- § 5 Abs 1 Z 3: Miteigentum wird aufgehoben oder ohne Aufnahme weiterer Miteigentümer geändert. -/
  miteigentumAufhebung : Bool
  /-- § 5 Abs 1 Z 4: Zwecke der Hoheitsverwaltung, öffentliche Verkehrsanlagen oder Versorgungsbauten, behördlich bestätigt. -/
  oeffentlicherZweck : Bool
  /-- § 5 Abs 1 Z 5: zwischen den in der Vorschrift genannten nahen Angehörigen. -/
  angehoerige : Bool
  /-- § 5 Abs 1 Z 6: innerhalb von zwei Jahren nach Scheidung, Nichtigerklärung oder Auflösung zur Aufteilung. -/
  scheidungsaufteilung : Bool
  /-- § 5 Abs 1 Z 7: katastrale Fläche (bzw. Gesamtfläche angrenzender Grundstücke) in m², nur bei Eigentum. -/
  flaecheM2 : Nat
  /-- § 5 Abs 1 Z 7: die Grundstücke liegen ganz oder teilweise in verordneten Weinbaufluren. -/
  weinbauflur : Bool
  /-- § 5 Abs 1 Z 8: vertragsgegenständliche Fläche bei Überlassung zur Nutzung in m². -/
  ueberlassungM2 : Nat
  /-- § 5 Abs 1 Z 9: Agrarbehörde hat Rechte zugeteilt oder die Flurbereinigung festgestellt. -/
  agrarbehoerde : Bool
  deriving Repr

/-- Die Wertungen des § 6 Abs 1 und 2 (Voreinstellung `offen`). -/
structure Wertungen where
  /-- § 6 Abs 1 Z 1: Zweck Wohnbau oder öffentliche, gemeinnützige oder kulturelle Aufgaben, ohne die „es sei denn“-Klauseln. -/
  wohnbauOderOeffentlich : Wertung := .offen
  /-- § 6 Abs 1 Z 2: Zweck gewerbliche, industrielle oder bergbauliche Anlage, ohne die Ausnahme (mehr Fläche als nötig).
      Die Zweckbestimmung ist nach Z 2 Satz 2 durch eine Bescheinigung der Wirtschaftskammer für Niederösterreich glaubhaft
      zu machen; `ja` setzt voraus, dass sie glaubhaft gemacht ist (das Modell prüft die Bescheinigung nicht). -/
  gewerblich : Wertung := .offen
  /-- § 6 Abs 2 Satz 1: dem Interesse am leistungsfähigen Bauernstand wird nicht widersprochen. Besteht dieses Interesse im
      Einzelfall nicht (`bauernstandInteresseBesteht := .nein`), regelt Satz 2 den Fall; dann ist dieses Feld nicht auf `ja`
      zu setzen (das Modell erzwingt das nicht). -/
  bauernstandNichtWidersprochen : Wertung := .offen
  /-- § 6 Abs 2 Satz 2 (Vorbedingung „Soweit ein solches Interesse im Einzelfall nicht besteht“): Im Einzelfall besteht
      ein allgemeines Interesse am leistungsfähigen Bauernstand (Satz 1). Nur wenn es `nein` ist, trägt Satz 2. -/
  bauernstandInteresseBesteht : Wertung := .offen
  /-- § 6 Abs 2 Satz 2: dem Interesse am wirtschaftlich gesunden Grundbesitz wird nicht widersprochen. -/
  grundbesitzNichtWidersprochen : Wertung := .offen
  /-- § 6 Abs 2 Z 1: Erwerberin oder Erwerber ist kein Landwirt, und ein Interessent ist vorhanden. -/
  keinLandwirtMitInteressent : Wertung := .offen
  /-- § 6 Abs 2 Z 2: die Stärkung bäuerlicher Betriebe überwiegt das Interesse am Vertrag. -/
  baeuerlicheBetriebeUeberwiegen : Wertung := .offen
  /-- § 6 Abs 2 Z 3: ordnungsgemäße Bewirtschaftung nicht zu erwarten, oder Entzug ohne wichtigen Grund. -/
  bewirtschaftungUnsicher : Wertung := .offen
  /-- § 6 Abs 2 Z 4: Gegenleistung übersteigt den ortsüblichen Verkehrswert ohne ausreichende Begründung erheblich. -/
  preisUeberhoeht : Wertung := .offen

/-- Feststehende Ausnahme nach § 5 Abs 1 (Tatsachen, daher Bool). Z 7 gilt nur bei Eigentum, Z 8 nur bei Überlassung. -/
def ausnahmeFestgestellt (r : Rechtsgeschaeft) : Bool :=
  r.miteigentumAufhebung || r.oeffentlicherZweck || r.angehoerige || r.scheidungsaufteilung || r.agrarbehoerde
  || (r.art == .eigentum && decide (r.flaecheM2 ≤ (if r.weinbauflur then 1000 else 3000)))
  || (r.art == .nutzung && decide (r.ueberlassungM2 ≤ 20000))

/-- § 4 Abs 1: Genehmigungspflicht, wenn ein land- oder forstwirtschaftliches Grundstück betroffen ist und keine
    Ausnahme nach § 5 Abs 1 vorliegt. -/
def genehmigungspflichtFestgestellt (r : Rechtsgeschaeft) : Bool :=
  r.landwirtschaftlich && !ausnahmeFestgestellt r

/-- Ergebnis nach § 6. -/
inductive Ergebnis where
  /-- Nach §§ 4 und 5 keine Genehmigung nötig (Ausnahme nach § 5 Abs 1, oder kein land- oder forstwirtschaftliches
      Grundstück). Andere Genehmigungspflichten des Gesetzes (Erwerb durch ausländische Personen) prüft das Modell nicht. -/
  | frei
  /-- Kein Erteilungsgrund: Abs 1 trägt nicht, und Abs 2 scheitert an einem der vier Versagungsgründe oder am
      verneinten Interesse (Lesart, siehe Modulkopf). -/
  | versagen
  /-- § 6 Abs 1 Z 1 oder 2 erfüllt, oder Abs 2 Satz 1 oder 2 erfüllt ohne Versagungsgrund. -/
  | genehmigen
  /-- Die Wertungen sind nicht so weit entschieden, dass ein Ergebnis feststeht. -/
  | offen
  deriving DecidableEq, Repr

/-- Ein Grund nach § 6 Abs 2 Z 1 bis 4 (einer reicht). -/
def versagungsgrund (w : Wertungen) : Wertung :=
  Wertung.oder w.keinLandwirtMitInteressent
    (Wertung.oder w.baeuerlicheBetriebeUeberwiegen
      (Wertung.oder w.bewirtschaftungUnsicher w.preisUeberhoeht))

/-- § 6 Abs 1: Zweck nach Z 1 oder Z 2 (ohne die „es sei denn“-Fälle). -/
def abs1 (w : Wertungen) : Wertung :=
  Wertung.oder w.wohnbauOderOeffentlich w.gewerblich

/-- § 6 Abs 2: Satz 1 oder (wenn das Interesse nach Satz 1 im Einzelfall nicht besteht) Satz 2, und kein
    Versagungsgrund nach Z 1 bis 4 (Lesart: die Versagungsgründe konkretisieren Abs 2). -/
def abs2 (w : Wertungen) : Wertung :=
  Wertung.und (Wertung.nicht (versagungsgrund w))
    (Wertung.oder w.bauernstandNichtWidersprochen
      (Wertung.und (Wertung.nicht w.bauernstandInteresseBesteht) w.grundbesitzNichtWidersprochen))

/-- Ergebnis: Vorrang feststehender Ausnahme (`frei`); sonst genehmigen, wenn Abs 1 oder Abs 2 trägt, versagen, wenn
    beide feststehend nicht tragen, sonst offen. -/
def ergebnis (r : Rechtsgeschaeft) (w : Wertungen) : Ergebnis :=
  if !genehmigungspflichtFestgestellt r then .frei
  else
    match Wertung.oder (abs1 w) (abs2 w) with
    | .ja => .genehmigen
    | .nein => .versagen
    | .offen => .offen

/-- Ein `ja` rechts macht eine Oder-Verknüpfung `ja` (für die Versagung). -/
theorem oder_ja_rechts (x : Wertung) : Wertung.oder x .ja = .ja := by
  cases x <;> rfl

/-! ## Satz 1: Flächengrenzen beidseitig -/

/-- Eigentum: genau 3.000 m² ist noch genehmigungsfrei, 3.001 m² nicht mehr. -/
theorem eigentum_grenze_3000 (r : Rechtsgeschaeft) (hw : r.weinbauflur = false) (hart : r.art = .eigentum)
    (hk : r.miteigentumAufhebung = false) (hz : r.oeffentlicherZweck = false) (ha : r.angehoerige = false)
    (hs : r.scheidungsaufteilung = false) (hb : r.agrarbehoerde = false) :
    (ausnahmeFestgestellt { r with flaecheM2 := 3000 } = true) ∧
      (ausnahmeFestgestellt { r with flaecheM2 := 3001 } = false) := by
  unfold ausnahmeFestgestellt
  simp [hw, hart, hk, hz, ha, hs, hb]

/-- Beispiel für die Grenze: Ein 3.000 m² großes Ackergrundstück, Eigentumsübertragung, keine weitere Tatsache. -/
example : genehmigungspflichtFestgestellt
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 3000, weinbauflur := false,
      ueberlassungM2 := 0, agrarbehoerde := false } = false := by
  decide

example : genehmigungspflichtFestgestellt
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 3001, weinbauflur := false,
      ueberlassungM2 := 0, agrarbehoerde := false } = true := by
  decide

/-- Weinbauflur: genau 1.000 m² sind noch genehmigungsfrei. -/
example : genehmigungspflichtFestgestellt
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 1000, weinbauflur := true,
      ueberlassungM2 := 0, agrarbehoerde := false } = false := by
  decide

/-- Weinbauflur: die Grenze sinkt auf 1.000 m²; 1.001 m² ist schon genehmigungspflichtig. -/
example : genehmigungspflichtFestgestellt
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 1001, weinbauflur := true,
      ueberlassungM2 := 0, agrarbehoerde := false } = true := by
  decide

/-! ## Satz 2: Nutzungsüberlassung hat eine eigene Grenze (2 ha = 20.000 m²) -/

/-- Überlassung von 20.000 m² (2 ha) zur Nutzung bleibt wegen Z 8 genehmigungsfrei; 20.001 m² nicht mehr. -/
example : genehmigungspflichtFestgestellt
    { art := .nutzung, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 0, weinbauflur := false,
      ueberlassungM2 := 20000, agrarbehoerde := false } = false := by
  decide

example : genehmigungspflichtFestgestellt
    { art := .nutzung, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 0, weinbauflur := false,
      ueberlassungM2 := 20001, agrarbehoerde := false } = true := by
  decide

/-! ## Satz 3: Abs 1 trägt allein; Versagung nur im Weg des Abs 2 -/

/-- Ein `ja` links macht eine Oder-Verknüpfung `ja`. -/
theorem ja_oder (x : Wertung) : Wertung.oder .ja x = .ja := by
  cases x <;> rfl

/-- Lesart: Ist ein Zweck nach § 6 Abs 1 Z 1 bejaht, ist zu genehmigen, gleich wie die Versagungsgründe des Abs 2
    stehen. -/
theorem abs1_traegt (r : Rechtsgeschaeft) (w : Wertungen)
    (hp : genehmigungspflichtFestgestellt r = true) (h : w.wohnbauOderOeffentlich = .ja) :
    ergebnis r w = .genehmigen := by
  unfold ergebnis abs1
  simp [hp, h, ja_oder]

/-- Lesart, ebenso für § 6 Abs 1 Z 2: Ist der gewerbliche Zweck bejaht, ist zu genehmigen, gleich wie die
    Versagungsgründe des Abs 2 stehen. -/
theorem abs1_traegt_gewerblich (r : Rechtsgeschaeft) (w : Wertungen)
    (hp : genehmigungspflichtFestgestellt r = true) (h : w.gewerblich = .ja) :
    ergebnis r w = .genehmigen := by
  unfold ergebnis abs1
  simp [hp, h, oder_ja_rechts, ja_oder]

/-- Ein Versagungsgrund (§ 6 Abs 2 Z 4, überhöhter Preis) schlägt die Erteilung nach Abs 2, wenn Abs 1 nicht trägt
    (beide Zwecke verneint). -/
theorem versagen_ohne_abs1 (r : Rechtsgeschaeft) (w : Wertungen)
    (hp : genehmigungspflichtFestgestellt r = true) (hv : w.preisUeberhoeht = .ja)
    (h1 : w.wohnbauOderOeffentlich = .nein) (h2 : w.gewerblich = .nein) :
    ergebnis r w = .versagen := by
  unfold ergebnis abs1 abs2 versagungsgrund
  simp [hp, hv, h1, h2, oder_ja_rechts]
  rfl

/-! ## Beispiele: jeder Ausgang erreicht -/

/-- Ackerfläche von 5.000 m², Eigentum, Wohnbauzweck bejaht, keine Versagung: `genehmigen`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 5000, weinbauflur := false,
      ueberlassungM2 := 0, agrarbehoerde := false }
    { wohnbauOderOeffentlich := .ja, keinLandwirtMitInteressent := .nein, baeuerlicheBetriebeUeberwiegen := .nein,
      bewirtschaftungUnsicher := .nein, preisUeberhoeht := .nein } = .genehmigen := by
  decide

/-- Gleiche Fläche, Wohnbauzweck bejaht, Gegenleistung überhöht: nach der Lesart `genehmigen` (Abs 1 trägt). -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 5000, weinbauflur := false,
      ueberlassungM2 := 0, agrarbehoerde := false }
    { wohnbauOderOeffentlich := .ja, preisUeberhoeht := .ja } = .genehmigen := by
  decide

/-- Gleiche Fläche, kein Zweck nach Abs 1, Bauernstand nicht widersprochen, aber Gegenleistung überhöht: `versagen`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 5000, weinbauflur := false,
      ueberlassungM2 := 0, agrarbehoerde := false }
    { wohnbauOderOeffentlich := .nein, gewerblich := .nein, bauernstandNichtWidersprochen := .ja,
      preisUeberhoeht := .ja } = .versagen := by
  decide

/-- Gleiche Fläche, Abs 2 Satz 1 bejaht, kein Versagungsgrund, Abs 1 offen: `genehmigen` (Abs 2 trägt). -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 5000, weinbauflur := false,
      ueberlassungM2 := 0, agrarbehoerde := false }
    { bauernstandNichtWidersprochen := .ja, keinLandwirtMitInteressent := .nein, baeuerlicheBetriebeUeberwiegen := .nein,
      bewirtschaftungUnsicher := .nein, preisUeberhoeht := .nein } = .genehmigen := by
  decide

/-- Gleiche Fläche, nichts entschieden: `offen`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := false, scheidungsaufteilung := false, flaecheM2 := 5000, weinbauflur := false,
      ueberlassungM2 := 0, agrarbehoerde := false } {} = .offen := by
  decide

/-- Ausnahme nach § 5 Abs 1 Z 5 (Angehörige): `frei`, auch bei überhöhtem Preis (nur dieses Beispiel, kein Satz für alle Wertungen). -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, miteigentumAufhebung := false, oeffentlicherZweck := false,
      angehoerige := true, scheidungsaufteilung := false, flaecheM2 := 90000, weinbauflur := false,
      ueberlassungM2 := 0, agrarbehoerde := false } { preisUeberhoeht := .ja } = .frei := by
  decide

end AustrianLawLean.NoeGVG.Genehmigung
