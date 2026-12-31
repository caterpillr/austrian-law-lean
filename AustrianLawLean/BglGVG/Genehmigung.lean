import AustrianLawLean.Grundlagen.Wertung

/-!
# Bgld. Grundverkehrsgesetz 2007: Genehmigung von Rechtserwerben (§§ 4, 5)

Fassung: RIS, Burgenländisches Grundverkehrsgesetz 2007 (Bgld. GVG 2007), Gesetzesnummer 20000615, Fassung
vom 14. Dezember 2026. Dokumentnummern: § 1 (`LBG40008787`), § 3 (`LBG40007696`), § 4 (`LBG40007697`),
§ 5 (`LBG40016162`).

Zitate (wörtlich, RIS):
* **§ 4 Abs 1 (Einleitung und Z 1, 4):** „Folgende Rechtserwerbe unter Lebenden an land- und forstwirtschaftlichen
  Grundstücken oder Teilen davon bedürfen, soweit nicht die Voraussetzungen des § 5 vorliegen, der grundverkehrsbehördlichen Genehmigung: 1. der Erwerb des Eigentums; […] 4. die Bestandnahme oder sonstige Überlassung zur
  Nutzung, wenn das Ausmaß der überlassenen Grundstücke allein oder in Verbindung mit bereits überlassenen
  Grundstücken fünf ha überschreitet; […]“ (Z 2 und 3 sind als Art modelliert, Z 5 bis 7 nicht.)
* **§ 4 Abs 2 (Einleitung und Z 1, 2, 3):** „Eine Genehmigung für den Rechtserwerb nach Abs. 1 darf nur erteilt werden,
  wenn 1. der Erwerb dem Ziel dieses Gesetzes gemäß § 1 Abs. 1 Z 1 nicht widerspricht und von der Rechtserwerberin
  oder dem Rechtserwerber glaubhaft gemacht wird, dass dadurch das zu erwerbende Grundstück der weiteren land- und
  forstwirtschaftlichen Nutzung nicht entzogen wird oder 2. der Erwerb für gewerbliche oder industrielle Zwecke, für
  Zwecke der Baulandbeschaffung oder zur Erfüllung gemeinnütziger oder kultureller Aufgaben bestimmt ist, das
  öffentliche Interesse an der neuen Verwendung raumordnungsrechtlichen Zielen entspricht und jenes an der bisherigen
  Verwendung überwiegt und die land- und forstwirtschaftliche Nutzung allfällig verbleibender Grundstücke nicht
  erheblich erschwert oder unmöglich gemacht wird oder 3. land- oder forstwirtschaftliche Grundstücke von einem
  Geldinstitut im Zuge einer Zwangsversteigerung erworben wurden und das Geldinstitut glaubhaft macht, dass der
  Erwerb zur Rettung seiner Geldforderung erforderlich ist […]“
* **§ 4 Abs 3 (Einleitung und Z 1, 2, 4, 5):** „Ein Rechtserwerb nach Abs. 1 ist jedenfalls zu untersagen, wenn 1. eine
  vorwiegend spekulative Kapitalsanlage beabsichtigt ist oder 2. die Gegenleistung den Verkehrswert erheblich
  übersteigt oder […] 4. die im Zuge eines Agrarverfahrens erzielte günstige Bodenbesitzgestaltung ohne zwingenden
  Grund gestört würde oder 5. anzunehmen ist, dass zur Umgehung dieses Gesetzes Rechtsgeschäfte nur abgeschlossen
  wurden, um eine Genehmigung zu erwirken.“ (Z 3, Großbetrieb und Eigenjagd, nicht modelliert.)
* **§ 5 Abs 1 Einleitung:** „Eine Genehmigung nach § 4 ist in folgenden Fällen nicht erforderlich:“, mit den Z 1 bis 3
  und 5 bis 10 (Auszug): Z 1 Rechtserwerb zwischen nahen Angehörigen, wenn „eine Rechtserwerberin oder ein
  Rechtserwerber unmittelbar gesetzliche Erbin oder unmittelbar gesetzlicher Erbe ist“; Z 2 Aufteilung nach
  rechtskräftiger Scheidung oder Trennung; Z 3 „wenn die zuständige Behörde bestätigt, dass das Grundstück für Zwecke
  des öffentlichen Verkehrs, öffentlicher Ver- oder Entsorgungseinrichtungen, öffentlicher Wasserbauten, der
  Landesverteidigung oder für Bauten […] erworben wird“; Z 8 „beim Rechtserwerb durch eine Miteigentümerin oder einen
  Miteigentümer“; Z 9 „das land- und forstwirtschaftliche Grundstück im Ausmaß von nicht mehr als 0,2 ha lediglich
  zur gartenmäßigen Bewirtschaftung geeignet ist“; Z 10 „eine land- oder forstwirtschaftliche Grundfläche im
  Ausmaß von nicht mehr als 0,2 ha mit einer Baufläche eine räumliche und wirtschaftliche Einheit bildet, mit dieser
  zusammen erworben wird und ihr Wert gegenüber dem Wert der Baufläche wesentlich geringer ist.“ (Z 4 entfallen;
  Z 5 Agrarverfahren, Z 6 Liegenschaftsteilungsgesetz, Z 7 Bergbau nicht im Einzelnen modelliert.)
* **§ 5 Abs 2:** „Die oder der Vorsitzende der Grundverkehrsbehörde hat auf Antrag einer Vertragspartei mit Bescheid
  festzustellen, ob ein Rechtserwerb der Genehmigungspflicht unterliegt oder nicht.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 14. 12. 2026 (`ris.py judikatur`, VwGH mit Suchworten Grundverkehrsgesetz, Genehmigung, Rechtserwerb, LVwG mit Suchworten Grundverkehr, Freizeitwohnsitz): kein Treffer, der eines dieser vier Gesetze betrifft (VwGH: ein Treffer zu Tirol; LVwG: Treffer zu Vorarlberg und Tirol). Die Judikatur zu den Wertungen ist damit nicht eingearbeitet.

## Befunde

* **Keine Genehmigung, wenn keine Voraussetzung gilt (`versagen_wenn_keine_voraussetzung`):** § 4 Abs 2 sagt „darf nur
  erteilt werden, wenn […]“ und verbindet Z 1, 2 und 3 mit „oder“. Gilt keine der drei Voraussetzungen, ist das Ergebnis
  `versagen`, auch wenn ein Untersagungsgrund nach Abs 3 offen ist (für genehmigungspflichtige Erwerbe ohne feststehende
  Ausnahme und ohne feststehenden Untersagungsgrund nach Abs 3).
* **Untersagung vor Genehmigung (`untersagen_geht_vor`, `untersagen_geht_vor_verkehrswert`):** Liegt ein Untersagungsgrund nach
  Abs 3 fest vor (Spekulation, Z 1; erheblich überhöhter Preis, Z 2), ist das Ergebnis `untersagen`, auch wenn Abs 2 erfüllt ist.
  Die Gründe Z 4 und Z 5 sind im Modell gleich behandelt, ohne eigenen Satz; Z 3 (Großbetrieb) ist nicht modelliert.
* **Offen bleibt offen (`ergebnis`):** Ist ein Untersagungsgrund offen und Abs 2 erfüllt, bleibt das Ergebnis `offen`;
  weder Genehmigung noch Untersagung wird ohne Entscheidung der Wertung ausgesprochen.
* **Die Grenze von fünf ha ist beidseitig gesichert (`genehmigungspflichtFestgestellt`-Beispiele):** Die Bestandnahme wird erst über 50.000 m² (fünf
  ha) genehmigungspflichtig; 50.000 m² sind noch frei, 50.001 m² nicht mehr.
* **Die 0,2-ha-Grenze der Z 9 und Z 10 ist Tatsache:** Das Modell rechnet die Fläche nicht nach; die Eingabe muss die
  Schwelle schon beachten (`gartenflaeche`, `anhaengendeFlaeche`). Beide Felder fassen auch wertende Begriffe der Z 9 und 10
  („lediglich zur gartenmäßigen Bewirtschaftung geeignet“, „räumliche und wirtschaftliche Einheit“, „wesentlich geringer“)
  als Tatsache `Bool` zusammen: Das ist eine Annahme, die der Aufrufer trifft; das Modell prüft sie nicht.

**Annahmen:** (1) Die Tatsachen (Ausnahmen nach § 5, Flächen, Lage) sind Eingaben und werden nicht geprüft; jede
Ausnahme ist ein Pflichtfeld ohne Voreinstellung. (2) Alle Wertungen des § 4 Abs 2 und 3 sind Parameter vom Typ
`Wertung` mit der Voreinstellung `offen`. (3) „Ausländer“ und der Anwendungsbereich nach § 3 (Gleichstellung von
EU-Staatsangehörigen) sind nicht modelliert; das Modell erfasst alle Erwerbe, wie das Gesetz sie in § 4 nennt. Den Verkehr
mit Baugrundstücken und den Erwerb durch ausländische Staatsangehörige regelt das Gesetz gesondert (§ 1 Abs 2 Z 2 und 3);
`frei` heißt deshalb nur: nach §§ 4 und 5 keine Genehmigung nötig.
(4) Die Auslegung, dass die Genehmigung nur bei Erfüllung von Abs 2 Z 1 oder 2 oder 3 erteilt wird, als Alternativen folgt dem Wortlaut
(„oder“ zwischen den Ziffern); sie ist Lesart des Modells, nicht Rechtsprechung.

## Nicht modelliert

Inzwischen abgebildet, auch wenn unten noch genannt: `BglGVG.Erwerber` (Anteile, Pfandrechte, Großbetrieb).

* § 4 Abs 1 Z 5 und 6 (Gesellschaftsanteile und Stiftungen mit Grundbesitz), Z 7 (Pfandrechte). Das Modell kennt
  Eigentum, Fruchtnießung, Baurecht und Bestandnahme (Z 1 bis 4 als Art).
* § 4 Abs 3 Z 3 (Großbetrieb und Eigenjagd mit Verkehrswertprüfung), § 5 Abs 1 Z 5 bis 7 im Einzelnen (Agrarverfahren,
  Liegenschaftsteilungsgesetz, Bergbau), § 5 Abs 2 (Feststellungsbescheid als Verfahren).
* § 6 (Unabwendbarkeit der Übertragung, Interessenten), die Fristen und die Versteigerung: siehe `BglGVG.Verfahren`.
* § 3 (Gleichstellung mit inländischen Staatsangehörigen nach dem Unionsrecht) und § 2 (Begriffe im Einzelnen; Abs 2, 5 und 6
  sowie § 1 Abs 2 und 3 in `BglGVG.Ausnahmen`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4, 5 Bgld. GVG 2007 | `ergebnis`, `versagen_wenn_keine_voraussetzung`, `untersagen_geht_vor`

namespace AustrianLawLean.BglGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung

/-- Art des Rechtserwerbs nach § 4 Abs 1 (Z 1 bis 4; Z 5 bis 7 nicht modelliert). -/
inductive Art where
  /-- § 4 Abs 1 Z 1: Erwerb des Eigentums. -/
  | eigentum
  /-- § 4 Abs 1 Z 2: Fruchtnießungsrecht, Gebrauchsrecht, Wohnungsdienstbarkeit. -/
  | fruchtgenuss
  /-- § 4 Abs 1 Z 3: Baurecht oder anderes Recht zur Errichtung eines Bauwerks auf fremdem Grund. -/
  | baurecht
  /-- § 4 Abs 1 Z 4: bloße Bestandnahme oder Überlassung zur Nutzung (nur über fünf ha). -/
  | bestand
  deriving DecidableEq, Repr

/-- Ein Rechtserwerb mit den Tatsachen. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Erwerb where
  /-- § 4 Abs 1: Art des Rechtserwerbs. -/
  art : Art
  /-- § 4 Abs 1: land- und forstwirtschaftliches Grundstück (Eingabe; den Begriff des § 2 Abs 2 führt `BglGVG.Ausnahmen.landForst`). -/
  landwirtschaftlich : Bool
  /-- § 4 Abs 1 Z 4: überlassene Fläche in m² (allein oder zusammen mit früheren Überlassungen). -/
  ueberlassungM2 : Nat
  /-- § 5 Abs 1 Z 1: nahe Angehörige, wobei eine Rechtserwerberin oder ein Rechtserwerber unmittelbar gesetzlicher Erbe ist. -/
  gesetzlicheErbin : Bool
  /-- § 5 Abs 1 Z 2: Aufteilung nach rechtskräftiger Scheidung, Aufhebung oder Trennung. -/
  aufteilung : Bool
  /-- § 5 Abs 1 Z 3: die Behörde bestätigt Zwecke des öffentlichen Verkehrs, der Ver- oder Entsorgung u. a. -/
  oeffentlicherZweck : Bool
  /-- § 5 Abs 1 Z 5: Agrarverfahren oder Flurbereinigung (Tatsache). -/
  agrarverfahren : Bool
  /-- § 5 Abs 1 Z 6: Voraussetzungen der §§ 13 bis 22 des Liegenschaftsteilungsgesetzes. -/
  liegenschaftsteilung : Bool
  /-- § 5 Abs 1 Z 7: bergbaulicher Zweck. -/
  bergbau : Bool
  /-- § 5 Abs 1 Z 8: Erwerb durch eine Miteigentümerin oder einen Miteigentümer. -/
  miteigentuemer : Bool
  /-- § 5 Abs 1 Z 9: Grundstück von nicht mehr als 0,2 ha, nur zur gartenmäßigen Bewirtschaftung geeignet. -/
  gartenflaeche : Bool
  /-- § 5 Abs 1 Z 10: Grundfläche von nicht mehr als 0,2 ha, mit einer Baufläche eine Einheit, wesentlich geringerer Wert. -/
  anhaengendeFlaeche : Bool
  deriving Repr

/-- Die Wertungen des § 4 Abs 2 und 3. Voreinstellung `offen`: sichtbar, entscheidet nichts. -/
structure Wertungen where
  /-- § 4 Abs 2 Z 1: Ziel nicht widersprochen und glaubhaft, dass die Fläche der Nutzung nicht entzogen wird. -/
  zielGewahrt : Wertung := .offen
  /-- § 4 Abs 2 Z 2: gewerblicher, Bauland- oder gemeinnütziger Zweck, mit überwiegendem öffentlichem Interesse. -/
  neueVerwendung : Wertung := .offen
  /-- § 4 Abs 2 Z 3: Geldinstitut im Zuge einer Zwangsversteigerung zur Rettung seiner Forderung, mit Weiterveräußerung
      ohne grundlose Verzögerung an eine Erwerberin oder einen Erwerber nach Z 1. -/
  geldinstitut : Wertung := .offen
  /-- § 4 Abs 3 Z 1: vorwiegend spekulative Kapitalsanlage. -/
  spekulation : Wertung := .offen
  /-- § 4 Abs 3 Z 2: Gegenleistung übersteigt den Verkehrswert erheblich. -/
  verkehrswertUeberschritten : Wertung := .offen
  /-- § 4 Abs 3 Z 4: Agrarverfahren, günstige Bodenbesitzgestaltung würde ohne zwingenden Grund gestört. -/
  agrarStoerung : Wertung := .offen
  /-- § 4 Abs 3 Z 5: Umgehung des Gesetzes. -/
  umgehung : Wertung := .offen

/-- Feststehende Ausnahme nach § 5 Abs 1 (Tatsachen, daher Bool). -/
def ausnahmeFestgestellt (e : Erwerb) : Bool :=
  (e.gesetzlicheErbin || e.aufteilung || e.oeffentlicherZweck || e.agrarverfahren || e.liegenschaftsteilung
    || e.bergbau || e.miteigentuemer || e.gartenflaeche || e.anhaengendeFlaeche)

/-- § 4 Abs 1: Genehmigungspflicht. Eigentum, Fruchtnießung und Baurecht an land- oder forstwirtschaftlichen
    Grundstücken; Bestandnahme nur über fünf ha; jeweils ohne Ausnahme nach § 5 Abs 1. -/
def genehmigungspflichtFestgestellt (e : Erwerb) : Bool :=
  e.landwirtschaftlich && !ausnahmeFestgestellt e
    && (match e.art with
        | .eigentum => true
        | .fruchtgenuss => true
        | .baurecht => true
        | .bestand => decide (e.ueberlassungM2 > 50000))

/-- Ergebnis nach § 4 Abs 1 bis 3. `versagen` heißt: die Genehmigung darf nach Abs 2 nicht erteilt werden. -/
inductive Ergebnis where
  /-- Nach §§ 4 und 5 keine Genehmigung nötig (§ 5 Abs 1 oder keine Genehmigungspflicht nach § 4 Abs 1). Die gesonderten
      Regeln für Baugrundstücke und ausländische Staatsangehörige (§ 1 Abs 2 Z 2 und 3) prüft das Modell nicht. -/
  | frei
  /-- § 4 Abs 3: jedenfalls zu untersagen. -/
  | untersagen
  /-- § 4 Abs 2 Einleitung: keine der drei Voraussetzungen ist erfüllt, Genehmigung nicht erteilbar. -/
  | versagen
  /-- § 4 Abs 2: zu erteilen (Voraussetzung erfüllt, kein Untersagungsgrund). -/
  | genehmigen
  /-- Die Wertungen sind nicht entschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Ergebnis: Vorrang feststehender Ausnahme, dann Untersagung (Abs 3), dann Versagung, wenn keine Voraussetzung
    des Abs 2 gilt, dann Genehmigung; sonst offen. Die Voraussetzungen sind alternativ („oder“). -/
def ergebnis (e : Erwerb) (w : Wertungen) : Ergebnis :=
  if !genehmigungspflichtFestgestellt e then .frei
  else
    let abs2 := Wertung.oder w.zielGewahrt (Wertung.oder w.neueVerwendung w.geldinstitut)
    let abs3 := Wertung.oder w.spekulation
      (Wertung.oder w.verkehrswertUeberschritten (Wertung.oder w.agrarStoerung w.umgehung))
    match abs3, abs2 with
    | .ja, _ => .untersagen
    | _, .nein => .versagen
    | .nein, .ja => .genehmigen
    | _, _ => .offen

/-- Ein `ja` links macht eine Oder-Verknüpfung `ja`. -/
theorem ja_oder (x : Wertung) : Wertung.oder .ja x = .ja := by
  cases x <;> rfl

/-- Ein `ja` rechts macht eine Oder-Verknüpfung `ja`. -/
theorem oder_ja_rechts (x : Wertung) : Wertung.oder x .ja = .ja := by
  cases x <;> rfl

/-! ## Satz 1: Versagung, wenn keine Voraussetzung gilt, auch bei offener Untersagung -/

/-- Keine der drei Voraussetzungen gilt, dann ist die Genehmigung nicht erteilbar: `versagen`, auch wenn die
    Untersagungsgründe offen sind. -/
theorem versagen_wenn_keine_voraussetzung (e : Erwerb) (w : Wertungen)
    (hp : genehmigungspflichtFestgestellt e = true)
    (h1 : w.zielGewahrt = .nein) (h2 : w.neueVerwendung = .nein) (h3 : w.geldinstitut = .nein)
    (h4 : w.spekulation ≠ .ja) (h5 : w.verkehrswertUeberschritten ≠ .ja)
    (h6 : w.agrarStoerung ≠ .ja) (h7 : w.umgehung ≠ .ja) :
    ergebnis e w = .versagen := by
  unfold ergebnis
  simp only [hp, h1, h2, h3, Wertung.oder]
  cases hs : w.spekulation <;> cases hv : w.verkehrswertUeberschritten <;>
    cases ha : w.agrarStoerung <;> cases hu : w.umgehung <;> simp_all

/-! ## Satz 2: Untersagung geht vor -/

/-- Ein feststehender Untersagungsgrund nach Abs 3 Z 1 (Spekulation) schlägt jede Genehmigungsvoraussetzung. -/
theorem untersagen_geht_vor (e : Erwerb) (w : Wertungen)
    (hp : genehmigungspflichtFestgestellt e = true) (hs : w.spekulation = .ja) :
    ergebnis e w = .untersagen := by
  unfold ergebnis
  simp [hp, hs, Wertung.oder]

/-- Abs 3 Z 2: ein erheblich überhöhter Preis schlägt jede Genehmigungsvoraussetzung. -/
theorem untersagen_geht_vor_verkehrswert (e : Erwerb) (w : Wertungen)
    (hp : genehmigungspflichtFestgestellt e = true) (hv : w.verkehrswertUeberschritten = .ja) :
    ergebnis e w = .untersagen := by
  unfold ergebnis
  simp [hp, hv, ja_oder, oder_ja_rechts]

/-! ## Satz 3: Grenzen -/

/-- Bestandnahme: genau fünf ha (50.000 m²) überschreiten die Grenze nicht (kein Erwerb nach Z 4), 50.001 m² schon. -/
example : genehmigungspflichtFestgestellt
    { art := .bestand, landwirtschaftlich := true, ueberlassungM2 := 50000, gesetzlicheErbin := false,
      aufteilung := false, oeffentlicherZweck := false, agrarverfahren := false, liegenschaftsteilung := false,
      bergbau := false, miteigentuemer := false, gartenflaeche := false, anhaengendeFlaeche := false } = false := by
  decide

example : genehmigungspflichtFestgestellt
    { art := .bestand, landwirtschaftlich := true, ueberlassungM2 := 50001, gesetzlicheErbin := false,
      aufteilung := false, oeffentlicherZweck := false, agrarverfahren := false, liegenschaftsteilung := false,
      bergbau := false, miteigentuemer := false, gartenflaeche := false, anhaengendeFlaeche := false } = true := by
  decide

/-! ## Beispiele: jeder Ausgang erreicht -/

/-- Eigentumserwerb eines Ackers, keine Ausnahme, alle Wertungen offen: `offen`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, ueberlassungM2 := 0, gesetzlicheErbin := false,
      aufteilung := false, oeffentlicherZweck := false, agrarverfahren := false, liegenschaftsteilung := false,
      bergbau := false, miteigentuemer := false, gartenflaeche := false, anhaengendeFlaeche := false } {} = .offen := by
  decide

/-- Kaufpreis überhöht (Abs 3 Z 2 ja): `untersagen`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, ueberlassungM2 := 0, gesetzlicheErbin := false,
      aufteilung := false, oeffentlicherZweck := false, agrarverfahren := false, liegenschaftsteilung := false,
      bergbau := false, miteigentuemer := false, gartenflaeche := false, anhaengendeFlaeche := false }
    { verkehrswertUeberschritten := .ja } = .untersagen := by
  decide

/-- Keine Voraussetzung nach Abs 2 (alle drei nein), Untersagungsgründe offen (Voreinstellung), keiner feststehend: `versagen`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, ueberlassungM2 := 0, gesetzlicheErbin := false,
      aufteilung := false, oeffentlicherZweck := false, agrarverfahren := false, liegenschaftsteilung := false,
      bergbau := false, miteigentuemer := false, gartenflaeche := false, anhaengendeFlaeche := false }
    { zielGewahrt := .nein, neueVerwendung := .nein, geldinstitut := .nein } = .versagen := by
  decide

/-- Glaubhafte Sicherung der Nutzung (Abs 2 Z 1 ja), alle Untersagungsgründe verneint: `genehmigen`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, ueberlassungM2 := 0, gesetzlicheErbin := false,
      aufteilung := false, oeffentlicherZweck := false, agrarverfahren := false, liegenschaftsteilung := false,
      bergbau := false, miteigentuemer := false, gartenflaeche := false, anhaengendeFlaeche := false }
    { zielGewahrt := .ja, spekulation := .nein, verkehrswertUeberschritten := .nein, agrarStoerung := .nein,
      umgehung := .nein } = .genehmigen := by
  decide

/-- Ausnahme nach § 5 Abs 1 Z 8 (Miteigentümer): `frei`. -/
example : ergebnis
    { art := .eigentum, landwirtschaftlich := true, ueberlassungM2 := 0, gesetzlicheErbin := false,
      aufteilung := false, oeffentlicherZweck := false, agrarverfahren := false, liegenschaftsteilung := false,
      bergbau := false, miteigentuemer := true, gartenflaeche := false, anhaengendeFlaeche := false }
    { spekulation := .ja } = .frei := by
  decide

end AustrianLawLean.BglGVG.Genehmigung
