import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.DatumOrdnung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Burgenland: Photovoltaik- und Solaranlagen auf Freiflächen (§ 22d Bgld. RPG 2019)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht in der am 31. Dezember 2026 geltenden Fassung, CC BY 4.0. Burgenländisches Raumplanungsgesetz 2019,
Gesetzesnummer `20001224`, § 22d (`LBG40027528`, in Kraft seit 20. Dezember 2024, LGBl. Nr. 107/2024). § 33 Abs 3 nennt die
Widmungskategorien des Baulands.

Zitate (wörtlich):
* **§ 22d Abs 2 Satz 1 und 2:** „Photovoltaik- und Solaranlagen sind vorrangig auf Dächern oder gebäudeintegriert zu errichten. Wenn dies nicht möglich ist, ist bei Erfüllung aller sonstigen gesetzlichen Vorgaben die Errichtung einer Photovoltaik- oder Solaranlage auf einer geeigneten Freifläche zulässig, wenn folgende Voraussetzungen erfüllt sind:“
* **§ 22d Abs 2 Z 1:** „Die Anlage dient vorrangig der Deckung des Eigenbedarfs des zugehörigen Gebäudes.“
* **§ 22d Abs 2 Z 3:** „Die Modulfläche der Anlage beträgt höchstens 35 m². Auf Betriebs- und Industriegebietsflächen ist die Modulfläche auf 200 m² beschränkt.“
* **§ 22d Abs 2 Z 2:** „Die Anlage wird auf der Widmungsfläche des zugehörigen Gebäudes oder auf der dem Gebäude zuordenbaren Widmungsfläche „Grünfläche-Hausgärten“ errichtet, wobei die zulässigen Widmungsflächen für die zugehörigen Gebäude auf die Widmungskategorien gemäß § 33 Abs. 3 Z 1 bis 6 und 9 eingeschränkt sind.“
* **§ 56 Abs 12** (`LBG40027590`): „Auf zum Zeitpunkt des Inkrafttretens von überörtlichen Entwicklungsprogrammen oder Eignungszonen bereits gewidmeten Flächen dürfen der Widmung entsprechende Anlagen auch dann errichtet, betrieben und abgeändert werden, wenn sie nicht vom räumlichen Geltungsbereich des überörtlichen Entwicklungsprogrammes oder der Eignungszone umfasst sind.“
* **§ 22d Abs 3 Satz 1:** „Die Errichtung von Photovoltaik- und Solaranlagen, welche die Flächenbegrenzungen des Abs. 2 Z 3 übersteigen, ist nur in Eignungszonen zulässig, die von der Landesregierung durch Verordnung festzulegen sind.“

Verhältnis zum Erneuerbaren-Ausbau-Beschleunigungsgesetz (EABG, ab 1. 1. 2027): Das EABG ordnet für Energieanlagen das
Genehmigungs- und Anzeigeverfahren neu; es ist nicht anzuwenden, wenn ein erforderliches Genehmigungsverfahren vor dem
1. Jänner 2027 eingeleitet wurde (§ 63 Abs 1 Satz 1, § 62 Abs 2 Satz 2). Ob es die Flächen- und Zonenregeln der §§ 22d,
22e verdrängt, ist hier nicht geprüft. 
Die Burgenländische Eignungszonenverordnung für Photovoltaik- und Solar-Freiflächenanlagen (LGBl. Nr. 60/2021, zuletzt
geändert durch LGBl. Nr. 94/2026) legt die Zonen fest; ihr § 3a erklärt 19 Zonen zu Beschleunigungsgebieten nach § 22g.
Die §§ 1 bis 4 sind gelesen, die Pläne (Anlage 1) nicht: Ob eine Fläche in einer Zone liegt, ist eine Eingabe.

## Geltungsbeginn

§ 59 Abs 13: §§ 22b bis 22f in der Fassung LGBl. Nr. 107/2024 gelten ab dem der Kundmachung folgenden Tag (laut RIS 20. Dezember
2024). Jede Prüfung nimmt einen `stichtag` und antwortet davor `nichtGeregelt`; die Vorgängerbestimmungen sind nicht modelliert.

## Rechtsprechung

Abgefragt im RIS (nächtliche Sammlung zum Gesetz, 31. Dezember 2026): Die gespeicherten Rechtssätze betreffen das Gesetz von 1969 und
keine der §§ 22d und 22e. Die Modelle sind der Gesetzeswortlaut.

## Befunde

* **Genau 10 ha (`zehnHektar_ohne_regel`):** Abs 4 regelt Bewilligungen für Anlagen „von über 10 ha“ und verlangt für Anlagen mit
  „weniger als 10 ha“ eine besondere Widmung. Für genau 10 ha sagt der Text nichts; das Modell antwortet `offen`.
* **Zentrumsgebiete fehlen (`zentrumsgebiet_nicht_ohne_zone`):** Abs 2 Z 2 beschränkt die Widmung der zugehörigen Gebäude auf die
  Kategorien „gemäß § 33 Abs. 3 Z 1 bis 6 und 9“; Zentrumsgebiete (Z 10) sind nicht genannt, auch nicht für den Hausgarten eines
  Gebäudes im Zentrumsgebiet.
* **Alte Widmungen gelten weiter (`altwidmung_ohne_zone`):** War die Fläche schon gewidmet, als die Eignungszonen in Kraft traten,
  darf eine der Widmung entsprechende Anlage auch außerhalb der Zone errichtet werden (§ 56 Abs 12).

## Annahmen (Lesarten)

(1) Die 200 m² auf Betriebs- und Industriegebietsflächen treten an die Stelle der 35 m². (2) Die Ausnahme nach Abs 2 gilt für
Photovoltaik und Solarthermie, die Widmungsbedingungen nach Abs 4 werden je Anlagenart getrennt gelesen. (3) Flächen in dm², die
Gesamtfläche einer großen Anlage in m². (4) Abs 5 ist mit „können“ ein zusätzlicher Weg: Ist er nicht erfüllt, heißt das nicht, dass die
Anlage unzulässig ist. (5) § 56 Abs 12 gilt außerhalb der Eignungszone; ob eine Anlage ‚der Widmung entspricht‘, ist Eingabe.
(6) Der Weg nach Abs 5 (nur Photovoltaik) ist die Eingabe `eigenversorgungsweg`, deren Voraussetzungen `eigenversorgung` prüft.

## Nicht modelliert

Die Verordnungen über Eignungszonen (Inhalt, Ausschluss- und Konfliktkriterien, Auflage von vier Wochen); die qualifizierte Nutzung
(Abs 3 Z 1 bis 6, Bedacht); Abs 6 (überwiegendes öffentliches Interesse); die Ersichtlichmachung im Flächenwidmungsplan (Abs 4 Satz 1);
das Erlöschen der Genehmigungen nach dem Bgld. ElWG und Baugesetz bei Einstellung des Betriebs (Abs 5 letzter Satz) außer als Funktion
`genehmigungErlischt`; flächenidente Änderungen bestehender Anlagen (§ 56 Abs 11).
-/

-- Modultabelle: Solar auf Freiflächen (§ 22d Bgld. RPG 2019): Eigenbedarf bis 35 m² bzw. 200 m², Eignungszone, 10 ha, Eigenversorgung ab 70 %, alte Widmungen | `zehnHektar_ohne_regel`, `zentrumsgebiet_nicht_ohne_zone`

namespace AustrianLawLean.BgldRPG.Solaranlagen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Widmung der Fläche (§ 33 Abs 3 Z 1 bis 10 und die Grünflächenwidmungen, die § 22d nennt). -/
inductive Widmung where
  | wohngebiet | dorfgebiet | geschaeftsgebiet | industriegebiet | betriebsgebiet | gemischtesBaugebiet
  | erholungsgebiet | sondergebiet | foerderbarerWohnbau | zentrumsgebiet
  | gruenHausgaerten | gruenPhotovoltaik | gruenErneuerbar | sonstigesGruenland
  deriving DecidableEq, Repr

/-- Art der Anlage (§ 22d Abs 1). -/
inductive Anlage where
  | photovoltaik | solarthermie
  deriving DecidableEq, Repr

/-- § 22d Abs 2 Z 2: Widmungskategorien des zugehörigen Gebäudes (§ 33 Abs 3 Z 1 bis 6 und 9). -/
def Widmung.ohneZoneZulaessig : Widmung → Bool
  | .wohngebiet | .dorfgebiet | .geschaeftsgebiet | .industriegebiet | .betriebsgebiet | .gemischtesBaugebiet
  | .foerderbarerWohnbau => true
  | _ => false

/-- § 22d Abs 2 Z 3: höchste Modulfläche in dm² (35 m², auf Betriebs- und Industriegebiet 200 m²).
    @key 20001224/p22d/abs2/z3 -/
def modulflaecheMaxDm2 : Widmung → Nat
  | .industriegebiet | .betriebsgebiet => 20000
  | _ => 3500

/-- Die Angaben zu einem Vorhaben auf einer Freifläche (nicht Dach, nicht gebäudeintegriert). -/
structure Vorhaben where
  stichtag : Datum
  anlage : Anlage
  modulflaecheDm2 : Nat
  /-- Widmung der Fläche, auf der die Anlage stehen soll. -/
  widmung : Widmung
  /-- Widmung des zugehörigen Gebäudes. -/
  gebaeudeWidmung : Widmung
  /-- § 56 Abs 12: War die Fläche beim Inkrafttreten der Eignungszonen bereits gewidmet, und entspricht die Anlage der Widmung? -/
  altwidmung : Wertung
  /-- Liegt die Fläche in einer von der Landesregierung verordneten Eignungszone (Abs 3)? -/
  inEignungszone : Bool
  /-- „Wenn dies nicht möglich ist“: Ist die Errichtung auf dem Dach oder gebäudeintegriert nicht möglich? (Wertung.) -/
  dachNichtMoeglich : Wertung
  /-- Dient die Anlage vorrangig der Deckung des Eigenbedarfs des zugehörigen Gebäudes? (Wertung.) -/
  vorrangigEigenbedarf : Wertung
  /-- Liegt die Fläche auf der Widmungsfläche des zugehörigen Gebäudes oder auf der ihm zuordenbaren Grünfläche-Hausgärten? -/
  zurGebaeudewidmung : Bool
  /-- Inanspruchnahme der Fläche durch die ganze Anlage in m² (für die Grenze von 10 ha, Abs 4). -/
  anlagenflaecheM2 : Nat
  /-- Abs 4 Satz 2: Widerspricht die Bewilligung der Verordnung über die Eignungszone nicht? (nur ab 10 ha) -/
  vereinbarMitVerordnung : Wertung
  /-- Abs 5: Steht der Weg für Eigenversorgungsanlagen offen (siehe `eigenversorgung`)? -/
  eigenversorgungsweg : Wertung

/-- Das Ergebnis nach § 22d allein; die sonstigen gesetzlichen Vorgaben (Satz 2) bleiben zu prüfen. -/
inductive Ergebnis where
  /-- § 22d steht nicht entgegen. -/
  | keinHindernis
  /-- Diese Fläche ist nach § 22d nicht zulässig. -/
  | unzulaessig
  | offen
  /-- Stichtag vor dem 20. Dezember 2024. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Der erste Tag der Fassung LGBl. Nr. 107/2024. -/
def geltungsbeginn : Datum := ⟨2024, 12, 20⟩

/-- Der Weg ohne Eignungszone (§ 22d Abs 2): Dach nicht möglich, Eigenbedarf, Gebäudewidmung, Fläche des Gebäudes oder Hausgarten,
    Modulfläche. -/
def ohneZone (v : Vorhaben) : Wertung :=
  Wertung.und v.dachNichtMoeglich (Wertung.und v.vorrangigEigenbedarf
    (if v.gebaeudeWidmung.ohneZoneZulaessig && (v.widmung == v.gebaeudeWidmung || v.widmung == .gruenHausgaerten)
        && v.zurGebaeudewidmung && decide (v.modulflaecheDm2 ≤ modulflaecheMaxDm2 v.widmung)
     then .ja else .nein))

/-- § 22d Abs 4: in einer Eignungszone braucht eine übergroße Anlage unter 10 ha zusätzlich die Sonderwidmung
    (Photovoltaik: Grünfläche für Photovoltaik; Solarthermie: Grünfläche für Erneuerbare Energie). Über 10 ha verlangt Abs 4,
    dass die Bewilligung der Verordnung nicht widerspricht. Genau 10 ha ist nicht geregelt: `ja` nur, wenn beide Bedingungen erfüllt sind.
    @key 20001224/p22d/abs4 -/
def inZone (v : Vorhaben) : Wertung :=
  let widmungPasst : Bool := match v.anlage with
    | .photovoltaik => v.widmung == .gruenPhotovoltaik
    | .solarthermie => v.widmung == .gruenErneuerbar
  if v.anlagenflaecheM2 < 100000 then (if widmungPasst then .ja else .nein)
  else if 100000 < v.anlagenflaecheM2 then v.vereinbarMitVerordnung
  else if widmungPasst && v.vereinbarMitVerordnung == .ja then .ja else .offen

/-- § 22d Abs 2 bis 5: Ergebnis für eine Freiflächenanlage.
    @key 20001224/p22d/abs2
    @key 20001224/p22d/abs3/satz1
    @key 20001224/p22d/abs3a
    @nicht-modelliert 20001224/p22d/abs1: Begriffsbestimmungen; Eingabe `Anlage`.
    @nicht-modelliert 20001224/p22d/abs6: Überwiegendes öffentliches Interesse, ohne eigene Entscheidung. -/
def pruefe (v : Vorhaben) : Ergebnis :=
  if Datum.lt v.stichtag geltungsbeginn then .nichtGeregelt
  else
    let klein := ohneZone v
    let zone : Wertung :=
      if v.inEignungszone && decide (modulflaecheMaxDm2 v.widmung < v.modulflaecheDm2) then inZone v
      else if v.inEignungszone then .offen else .nein
    let alt : Wertung := if v.inEignungszone then .nein else v.altwidmung
    let eigen : Wertung := if v.inEignungszone && v.anlage == .photovoltaik then v.eigenversorgungsweg else .nein
    match Wertung.oder (Wertung.oder (Wertung.oder klein zone) alt) eigen with
    | .ja => .keinHindernis
    | .nein => .unzulaessig
    | .offen => .offen

/-- § 22d Abs 5: Eigenversorgungsanlagen: Anschluss per Direktleitung an Betriebsstätte (Z 1) oder kommunale Einrichtung (Z 2). -/
inductive Abnehmer where
  | betriebsstaette | kommunaleEinrichtung
  deriving DecidableEq, Repr

/-- § 22d Abs 5: Steht der Weg für Eigenversorgungsanlagen offen? Errichtung in der Eignungszone auf Betriebs- oder Industriegebiet
    (Z 1) bzw. auf Grünfläche mit gesonderter Ausweisung nach § 40 Abs 2 (Z 2), Direktleitung, Eigenversorgung zu mindestens 70 %,
    räumlicher und funktioneller Zusammenhang. `nein` heißt nur: dieser Weg steht nicht offen. `none` vor dem 20. Dezember 2024.
    @key 20001224/p22d/abs5/satz1
    @key 20001224/p22d/abs5/z1-2
    @key 20001224/p22d/abs5/s1/satz1 -/
def eigenversorgung (stichtag : Datum) (abnehmer : Abnehmer) (direktleitung : Bool) (widmung : Widmung)
    (inEignungszone : Bool) (eigenKWh gesamtKWh : Nat) (zusammenhang : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else
    let flaeche : Bool := match abnehmer with
      | .betriebsstaette => widmung == .betriebsgebiet || widmung == .industriegebiet
      | .kommunaleEinrichtung => widmung == .gruenPhotovoltaik || widmung == .gruenErneuerbar
    -- Z 2 nennt jede Grünfläche mit gesonderter Ausweisung; ob eine andere Ausweisung genügt, lässt Abs 4 offen.
    let andereGruenflaeche : Bool := abnehmer == .kommunaleEinrichtung && (widmung == .gruenHausgaerten || widmung == .sonstigesGruenland)
    let uebrige : Bool := direktleitung && inEignungszone && decide (70 * gesamtKWh ≤ 100 * eigenKWh) && decide (0 < gesamtKWh)
    some (Wertung.und (if !uebrige then .nein else if flaeche then .ja else if andereGruenflaeche then .offen else .nein) zusammenhang)

/-- § 22d Abs 5 letzter Satz: Genehmigungen nach Bgld. ElWG und Baugesetz für Eigenversorgungsanlagen auf Betriebs- oder
    Industriegebiet sowie Grünflächen mit Ausweisung nach § 40 Abs 2 erlöschen, wenn der zugehörige Betrieb dauernd eingestellt wird.
    `none` vor dem 20. Dezember 2024.
    @key 20001224/p22d/abs5/s1/satz2-4 -/
def genehmigungErlischt (stichtag : Datum) (eigenversorgungsanlage : Bool) (betriebDauerndEingestellt : Wertung) : Option Wertung :=
  if Datum.lt stichtag geltungsbeginn then none
  else some (Wertung.und (if eigenversorgungsanlage then .ja else .nein) betriebDauerndEingestellt)

/-- § 22d Abs 3 Satz 5 mit Z 1 bis 6: Eine qualifizierte Nutzung besteht, wenn eines der Merkmale vorliegt (die Verordnung hat
    vorliegende Konzepte dafür besonders zu berücksichtigen). Z 1 Energiegemeinschaft, Z 2 Bürgerbeteiligung, Z 3 weiterhin
    Landwirtschaft, Z 4 gemeinsame Netznutzung mit Wind, Z 5 Einspeisung mit Speicherung, Z 6 Eigenversorgung von Betrieben.
    @key 20001224/p22d/abs3/satz5, 20001224/p22d/abs3/z1, 20001224/p22d/abs3/z2, 20001224/p22d/abs3/z3, 20001224/p22d/abs3/z4, 20001224/p22d/abs3/z5, 20001224/p22d/abs3/z6 -/
def qualifizierteNutzung (energiegemeinschaft buergerbeteiligung landwirtschaft windNetz speicherKombination eigenversorgung : Bool) :
    Bool :=
  energiegemeinschaft || buergerbeteiligung || landwirtschaft || windNetz || speicherKombination || eigenversorgung

/-- § 22d Abs 3 Schlussteil Satz 2: Ist vor der Verordnung eine Strategische Umweltprüfung durchzuführen, muss der Entwurf vier Wochen
    zur Stellungnahme aufliegen. `none`: keine Prüfung, dieser Satz verlangt keine Auflage.
    @key 20001224/p22d/abs3/s1/satz2
    @nicht-modelliert 20001224/p22d/abs3/satz2, 20001224/p22d/abs3/satz3, 20001224/p22d/abs3/satz4: Abwägungsgebote für die Verordnung der Landesregierung; keine Entscheidung im Einzelfall.
    @nicht-modelliert 20001224/p22d/abs3/s1/satz1: Form der Verordnung (Wortlaut und Plan). -/
def auflageDauerGenuegt (supNoetig : Bool) (tage : Nat) : Option Bool :=
  if supNoetig then some (decide (28 ≤ tage)) else none

/-! ## Befunde und Beispiele -/

/-- Ein Muster: 30 m² Photovoltaik im Hausgarten eines Wohngebäudes, Dach nicht möglich, Eigenbedarf. -/
def musterHausgarten : Vorhaben :=
  { stichtag := ⟨2027, 3, 1⟩
    anlage := .photovoltaik
    modulflaecheDm2 := 3000
    widmung := .gruenHausgaerten
    gebaeudeWidmung := .wohngebiet
    altwidmung := .nein
    inEignungszone := false
    dachNichtMoeglich := .ja
    vorrangigEigenbedarf := .ja
    zurGebaeudewidmung := true
    anlagenflaecheM2 := 60
    vereinbarMitVerordnung := .offen
    eigenversorgungsweg := .nein }

/-- Ein Muster: große Anlage in der Eignungszone auf Grünfläche für Photovoltaik. -/
def musterPark : Vorhaben :=
  { musterHausgarten with
    modulflaecheDm2 := 5000000
    widmung := .gruenPhotovoltaik
    inEignungszone := true
    dachNichtMoeglich := .nein
    zurGebaeudewidmung := false
    anlagenflaecheM2 := 90000
    vereinbarMitVerordnung := .ja }

/-- 35 m² sind zulässig, 35,01 m² nicht; auf Betriebsgebiet 200 m². -/
theorem modulflaeche_grenze :
    pruefe { musterHausgarten with modulflaecheDm2 := 3500 } = .keinHindernis
      ∧ pruefe { musterHausgarten with modulflaecheDm2 := 3501 } = .unzulaessig
      ∧ pruefe { musterHausgarten with widmung := .betriebsgebiet, gebaeudeWidmung := .betriebsgebiet, modulflaecheDm2 := 20000 } = .keinHindernis
      ∧ pruefe { musterHausgarten with widmung := .betriebsgebiet, gebaeudeWidmung := .betriebsgebiet, modulflaecheDm2 := 20001 } = .unzulaessig := by
  decide +kernel

/-- Ohne Eignungszone ist eine Anlage über der Flächengrenze unzulässig, für jede Fläche über der Grenze (Allsatz), wenn § 56
    Abs 12 nicht greift (`altwidmung = .nein`). -/
theorem ueber_grenze_nur_in_zone (v : Vorhaben) (h : modulflaecheMaxDm2 v.widmung < v.modulflaecheDm2)
    (hz : v.inEignungszone = false) (ha : v.altwidmung = .nein) (hs : Datum.lt v.stichtag geltungsbeginn = false) : pruefe v = .unzulaessig := by
  have h1 : ohneZone v = .und v.dachNichtMoeglich (.und v.vorrangigEigenbedarf .nein) := by
    unfold ohneZone
    rw [ite_eq_right (by simp; omega)]
  have h2 : ohneZone v = .nein := by
    rw [h1]; cases v.dachNichtMoeglich <;> cases v.vorrangigEigenbedarf <;> rfl
  unfold pruefe
  simp [hs, hz, ha, h2, Wertung.oder]

example : pruefe { musterHausgarten with modulflaecheDm2 := 9000 } = .unzulaessig :=
  ueber_grenze_nur_in_zone _ (by decide) rfl rfl (by decide)

/-- Zentrumsgebiet: Weder die Fläche im Zentrumsgebiet noch der Hausgarten eines Gebäudes dort ist ohne Zone zulässig. -/
theorem zentrumsgebiet_nicht_ohne_zone :
    pruefe { musterHausgarten with widmung := .zentrumsgebiet, gebaeudeWidmung := .zentrumsgebiet } = .unzulaessig
      ∧ pruefe { musterHausgarten with gebaeudeWidmung := .zentrumsgebiet } = .unzulaessig
      ∧ pruefe { musterHausgarten with widmung := .wohngebiet } = .keinHindernis
      ∧ pruefe { musterHausgarten with widmung := .dorfgebiet } = .unzulaessig := by decide +kernel

/-- Eine große Anlage außerhalb der Zone ist mit alter Widmung zulässig, ohne sie nicht, und ungeklärt ist sie offen. -/
theorem altwidmung_ohne_zone :
    pruefe { musterPark with inEignungszone := false } = .unzulaessig
      ∧ pruefe { musterPark with inEignungszone := false, altwidmung := .ja } = .keinHindernis
      ∧ pruefe { musterPark with inEignungszone := false, altwidmung := .offen } = .offen := by decide +kernel

/-- Genau 10 ha ohne passende Widmung ist offen; knapp darunter braucht es die Widmung, knapp darüber nicht. -/
theorem zehnHektar_ohne_regel :
    pruefe { musterPark with widmung := .sonstigesGruenland, anlagenflaecheM2 := 100000 } = .offen
      ∧ pruefe { musterPark with widmung := .sonstigesGruenland, anlagenflaecheM2 := 99999 } = .unzulaessig
      ∧ pruefe { musterPark with widmung := .sonstigesGruenland, anlagenflaecheM2 := 100001 } = .keinHindernis
      ∧ pruefe { musterPark with anlagenflaecheM2 := 100001, vereinbarMitVerordnung := .nein } = .unzulaessig
      ∧ pruefe { musterPark with anlagenflaecheM2 := 100001, vereinbarMitVerordnung := .offen } = .offen
      ∧ pruefe { musterPark with anlagenflaecheM2 := 100000, vereinbarMitVerordnung := .offen } = .offen
      ∧ pruefe musterPark = .keinHindernis := by decide +kernel

/-- Der Weg für Eigenversorgungsanlagen hilft großer Photovoltaik in der Zone, nicht außerhalb und nicht der Solarthermie. -/
theorem eigenversorgungsweg_in_zone :
    pruefe { musterPark with widmung := .betriebsgebiet, eigenversorgungsweg := .ja } = .keinHindernis
      ∧ pruefe { musterPark with widmung := .betriebsgebiet } = .unzulaessig
      ∧ pruefe { musterPark with widmung := .betriebsgebiet, inEignungszone := false, eigenversorgungsweg := .ja } = .unzulaessig
      ∧ pruefe { musterPark with widmung := .betriebsgebiet, anlage := .solarthermie, eigenversorgungsweg := .ja } = .unzulaessig := by
  decide +kernel

/-- Stichtag: am 19. Dezember 2024 nicht geregelt, am 20. Dezember 2024 schon. -/
theorem bgldrpg_stichtag_grenze :
    pruefe { musterHausgarten with stichtag := ⟨2024, 12, 19⟩ } = .nichtGeregelt
      ∧ pruefe { musterHausgarten with stichtag := ⟨2024, 12, 20⟩ } = .keinHindernis := by decide +kernel

/-- Offen, wenn die Dachfrage nicht entschieden ist. -/
theorem dachfrage_offen : pruefe { musterHausgarten with dachNichtMoeglich := .offen } = .offen
    ∧ pruefe { musterHausgarten with dachNichtMoeglich := .nein } = .unzulaessig := by decide +kernel

/-- Jedes der sechs Merkmale genügt, ohne keines besteht keine qualifizierte Nutzung. -/
theorem qualifizierte_nutzung_beispiel :
    qualifizierteNutzung false false false false false false = false
      ∧ qualifizierteNutzung true false false false false false = true ∧ qualifizierteNutzung false true false false false false = true
      ∧ qualifizierteNutzung false false true false false false = true ∧ qualifizierteNutzung false false false true false false = true
      ∧ qualifizierteNutzung false false false false true false = true ∧ qualifizierteNutzung false false false false false true = true := by
  decide

/-- Vier Wochen Auflage, beidseitig. -/
theorem auflage_grenze :
    auflageDauerGenuegt true 28 = some true ∧ auflageDauerGenuegt true 27 = some false ∧ auflageDauerGenuegt false 0 = none := by decide

/-- Die 70 % der Eigenversorgung sind inklusiv: 70 von 100 MWh genügt, ein kWh weniger nicht. -/
theorem eigenversorgung_grenze :
    eigenversorgung ⟨2027, 1, 1⟩ .betriebsstaette true .betriebsgebiet true 70000 100000 .ja = some .ja
      ∧ eigenversorgung ⟨2027, 1, 1⟩ .betriebsstaette true .betriebsgebiet true 69999 100000 .ja = some .nein
      ∧ eigenversorgung ⟨2027, 1, 1⟩ .kommunaleEinrichtung true .gruenErneuerbar true 80 100 .offen = some .offen
      ∧ eigenversorgung ⟨2027, 1, 1⟩ .kommunaleEinrichtung true .gruenHausgaerten true 80 100 .ja = some .offen
      ∧ eigenversorgung ⟨2027, 1, 1⟩ .kommunaleEinrichtung true .wohngebiet true 80 100 .ja = some .nein
      ∧ eigenversorgung ⟨2024, 1, 1⟩ .betriebsstaette true .betriebsgebiet true 80 100 .ja = none := by decide +kernel

example : genehmigungErlischt ⟨2027, 1, 1⟩ true .ja = some .ja ∧ genehmigungErlischt ⟨2027, 1, 1⟩ false .ja = some .nein
    ∧ genehmigungErlischt ⟨2027, 1, 1⟩ true .offen = some .offen ∧ genehmigungErlischt ⟨2024, 12, 19⟩ true .ja = none := by
  decide +kernel

end AustrianLawLean.BgldRPG.Solaranlagen
