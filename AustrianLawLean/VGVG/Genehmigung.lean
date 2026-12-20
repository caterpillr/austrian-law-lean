import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Grundverkehrsgesetz (VGVG): Genehmigungspflicht und Voraussetzungen (§§ 4, 6, 7, 8)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Grundverkehrsgesetz (Vorarlberg), Gesetzesnummer 20000597, Fassung vom 20. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 1 (`LVB40037545`), § 2 (`LVB40037546`), § 4 (`LVB40037547`), § 5 (`LVB40042427`), § 6 (`LVB40037549`),
§ 7 (`LVB40037550`), § 8 (`LVB40037551`). Fassungsanmerkungen: LGBl. Nr. 39/2011, 5/2019, 4/2022.

Zitate (wörtlich, RIS):
* **§ 4 Abs 1 (Einleitung):** „Der Verkehr mit land- oder forstwirtschaftlichen Grundstücken bedarf der grundverkehrsbehördlichen
  Genehmigung, wenn er eines der nachstehenden Rechte zum Gegenstand hat:“
* **§ 4 Abs 1 lit d:** „das Pachtrecht an landwirtschaftlichen Betrieben“
* **§ 6 Abs 1 (Einleitung):** „Der Rechtserwerb darf nur genehmigt werden,“
* **§ 6 Abs 1 lit a (Auszug):** „wenn er dem allgemeinen Interesse an der Erhaltung eines leistungsfähigen Bauernstandes entspricht
  und der Erwerber das Grundstück im Rahmen eines landwirtschaftlichen Betriebes selbst bewirtschaftet und im Betrieb auch seinen
  ständigen Wohnsitz hat oder, soweit ein solches nicht in Frage kommt, er der Erhaltung und Schaffung eines wirtschaftlich gesunden,
  mittleren und kleinen landwirtschaftlichen Grundbesitzes nicht widerspricht“
* **§ 6 Abs 1 lit b (Auszug):** „wenn er dem Interesse der Forstwirtschaft im Besonderen und dem allgemeinen volkswirtschaftlichen
  Interesse nicht widerspricht“
* **§ 6 Abs 1 lit c (Auszug):** „wenn er zur Erfüllung öffentlicher, gemeinnütziger oder kultureller Aufgaben, zum Zwecke des Wohnbaus
  sowie für industrielle oder gewerbliche Anlagen erfolgt und nicht das Interesse an der Erhaltung der bisherigen Nutzung des
  Grundstücks das Interesse an der neuen Verwendung überwiegt“
* **§ 6 Abs 2 (Einleitung und Auszug):** „Die Voraussetzungen des Abs. 1 sind insbesondere dann nicht erfüllt, wenn“; lit b: „die
  Gegenleistung den ortsüblichen Preis des Grundstücks erheblich übersteigt“; lit c: „anzunehmen ist, dass das Grundstück nur zur
  Bildung oder Vergrößerung von Großgrundbesitz oder von Jagdgebieten erworben wird“
* **§ 6 Abs 3 (Auszug):** „darf er überdies nur genehmigt werden, wenn die Errichtung von Ferienwohnungen oder die Nutzung als
  Ferienwohnung durch den Erwerber nach den raumplanungsrechtlichen Vorschriften zulässig ist“
* **§ 7 Abs 1 lit e (Auszug):** „dies gilt nur für Gesellschaften mit Grundvermögen in Vorarlberg, dessen überwiegender Teil, gemessen
  am Einheitswert, vor weniger als fünf Jahren erworben wurde“
* **§ 7 Abs 1 lit f (Auszug):** „sofern Gläubiger nicht ein Kreditinstitut oder ein Versicherungsunternehmen ist oder nicht nur die
  Vormerkung der Erwirkung des Pfandrechtes stattfindet“
* **§ 8 Abs 1 (Einleitung):** „Der Rechtserwerb darf nur genehmigt werden, wenn“; lit c: „staatspolitische Interessen nicht
  beeinträchtigt werden“; lit d: „ein kulturelles, volkswirtschaftliches oder soziales Interesse am Rechtserwerb durch den
  Ausländer besteht“
* **§ 8 Abs 2:** „Der Abs. 1 ist nicht anzuwenden, soweit staatsvertragliche Verpflichtungen entgegenstehen.“

## Rechtsprechung

Abgefragt im RIS: Judikatur `Grundverkehr` bei Vwgh (0 Treffer, Stand 20. 12. 2026); Lvwg und Vfgh nicht abgefragt.
Keine Entscheidung zu §§ 4 bis 8 VGVG gefunden.

## Befunde

* `pfand_lesarten_verschieden`: Der Satz in § 7 Abs 1 lit f („… oder nicht nur …“) lässt zwei Lesarten zu. Sie geben bei einem
  Kreditinstitut, bei dem nicht nur die Vormerkung stattfindet, verschiedene Ergebnisse. Das Modell führt
  Lesart A; Lesart B ist daneben als eigene Funktion geführt.
* `ausschluss_macht_nein`: Ein Ausschlussgrund nach § 6 Abs 2 (etwa Großgrundbesitz, Umgehung) macht die Voraussetzung `nein`.
* `ohne_ausschluss_nicht_ja`: Ohne Ausschlussgrund ist die Voraussetzung nicht `ja`, weil die Aufzählung „insbesondere“ nicht
  abschließt; ein Ergebnis `ja` setzt voraus, dass auch die weiteren Gründe ausgeschlossen sind (`weitereGruende`).
* `ausl8_staatsvertrag_none`: Bei Staatsvertrag ist § 8 Abs 1 nicht anzuwenden; das Modell gibt dann kein Ergebnis
  der Wertung aus, sondern `none`.
* `fuenf_jahre_grenze`: Die Beteiligung nach § 7 Abs 1 lit e setzt Erwerb vor weniger als fünf Jahren voraus; 59 Monate
  genügen, 60 nicht.

## Lesarten

* **Lesart A (§ 7 Abs 1 lit f, Pfandrecht):** Ausgenommen ist ein Pfandrecht nur, wenn der Gläubiger ein Kreditinstitut oder
  Versicherungsunternehmen ist und zugleich nur die Vormerkung stattfindet. Lesart B: ausgenommen ist, wenn eines von beiden
  zutrifft. Der Wortlaut lässt beides zu; die Rechtsprechung ist nicht gefunden.
* **Lesart (§ 6 Abs 1 lit a bis c als Alternativen):** Für landwirtschaftliche Grundstücke gelten lit a oder lit c, für
  forstwirtschaftliche lit b oder lit c. Die Gliederung „im Falle …“ trägt das.
* **Lesart (§ 6 Abs 2 als nicht abschließend):** „insbesondere“ wird als Beispielsliste gelesen (Grundregel plus
  Beispiele); kein Ausschlussgrund heißt deshalb nicht „erfüllt“.

## Nicht modelliert

* § 1 (Ziel, Anwendungsbereich) und § 2 (Begriffe: Landwirt, Baugrundstück, Bebauung): Eingaben (`landwirtschaftlich`,
  `forstwirtschaftlich`, `baugrundUnbebaut`).
* § 4 Abs 1 lit e (Ferienwohnungen) als Tatbestand: nur das Recht als Art; lit f (Rechte an juristischen Personen) nicht
  modelliert. § 4 Abs 2 (Pachtverordnung der Landesregierung) nicht modelliert.
* § 5 (Bekanntmachung, Mitteilung des Landwirts, Veröffentlichungsfrist von einem Monat, acht Wochen Bindung): nicht modelliert.
  Der Landwirt, der nach § 6 Abs 2 lit g Vorrang hat, ist eine Eingabe.
* § 6 Abs 1 lit c, zweiter Satz (Land, Gemeinde, Bodenpolitik ohne Interessenabwägung innerhalb von sieben Jahren): nicht
  modelliert.
* § 6 Abs 2 lit a, d bis g: als Wertungen geführt, ihr Inhalt ist nicht weiter zerlegt.
* § 7 Abs 1 lit a bis d: Tatbestand als Bool (Wohnbedarf als Eingabe); § 7 Abs 2 (Notare, Geschäftsanteile): nicht modelliert.
* § 8 Abs 1 lit b mit § 15a (Bebauungserklärung): nur als Tatsache „Erklärung beigelegt“.
* § 32 (Eintrittsrecht) und § 15a: nicht gelesen.
-/
-- Modultabelle: §§ 4, 6, 7, 8 VGVG (Genehmigung, Voraussetzungen, Ausländer) | `ausschluss_macht_nein`, `pfand_lesarten_verschieden`, `fuenf_jahre_grenze`

namespace AustrianLawLean.VGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Art des Rechtserwerbs an einem land- oder forstwirtschaftlichen Grundstück nach § 4 Abs 1 (lit f ist nicht modelliert). -/
inductive Recht4 where
  /-- § 4 Abs 1 lit a: das Eigentum. -/
  | eigentum
  /-- § 4 Abs 1 lit b: das Baurecht oder ein anderes Recht, bauliche Anlagen auf fremdem Grund zu errichten. -/
  | baurecht
  /-- § 4 Abs 1 lit c: das Gebrauchsrecht oder das Fruchtnießungsrecht. -/
  | gebrauchFrucht
  /-- § 4 Abs 1 lit d: das Pachtrecht an landwirtschaftlichen Betrieben. -/
  | pachtBetrieb
  /-- § 4 Abs 1 lit e: sonstige Rechte zur Nutzung von Wohnungen zu Ferienzwecken. -/
  | ferien
  deriving DecidableEq, Repr

/-- Ausgewiesen (keine eigene Rechenregel): nach § 4 Abs 1 braucht jeder der Erwerbe lit a bis e die Genehmigung, wenn das
    Grundstück land- oder forstwirtschaftlich ist (§ 2 Abs 1, Eingabe). Die Liste der Rechte ist im Typ `Recht4` abgebildet. -/
def genehmigungspflichtLandwirt (landForstlich : Bool) : Bool :=
  landForstlich

/-- Art des Erwerbs durch einen Ausländer nach § 7 Abs 1 (lit d und lit e sowie f mit ihren Bedingungen). -/
inductive Recht7 where
  /-- § 7 Abs 1 lit a: das Eigentum an Grundstücken oder an Bauwerken. -/
  | eigentum
  /-- § 7 Abs 1 lit b: das Baurecht oder ein anderes Recht, bauliche Anlagen auf fremdem Grund zu errichten. -/
  | baurecht
  /-- § 7 Abs 1 lit c: Gebrauchs-, Fruchtnieß- oder Wohnungsrecht an Grundstücken. -/
  | gebrauchWohnungBestand
  /-- § 7 Abs 1 lit c: das Bestandrecht an Grundstücken; ausgenommen an Räumlichkeiten für den eigenen Wohnbedarf. -/
  | bestand
  /-- § 7 Abs 1 lit d: sonstige Rechte an Wohn- und Geschäftsräumen. -/
  | nutzungRaeume
  /-- § 7 Abs 1 lit e: Beteiligung an einer GmbH oder eingetragenen Personengesellschaft mit Grundvermögen in Vorarlberg. -/
  | beteiligung
  /-- § 7 Abs 1 lit f: ein Pfandrecht an Grundstücken oder Bauwerken. -/
  | pfandrecht
  deriving DecidableEq, Repr

/-- Die Tatsachen zu § 7 Abs 1: Wohnbedarf (lit c beim Bestandrecht, lit d), Beteiligung (lit e) und Pfandgläubiger (lit f). -/
structure Auslaender where
  /-- Art des Rechts nach § 7 Abs 1. -/
  recht : Recht7
  /-- Der Erwerber und seine Familienangehörigen brauchen die Räumlichkeiten ständig für einen ganzjährigen Wohnungsbedarf
      (Ausnahme nur für das Bestandrecht in lit c und für lit d). -/
  wohnbedarf : Bool
  /-- An der Gesellschaft sind überwiegend Ausländer beteiligt (lit e). -/
  ueberwiegendAuslaender : Bool
  /-- Monate seit dem Erwerb des überwiegenden Teils des Grundvermögens in Vorarlberg, gemessen am Einheitswert (lit e); in
      Monaten, damit die Grenze von fünf Jahren genau liegt. -/
  monateSeitErwerb : Nat
  /-- Der Gläubiger ist ein Kreditinstitut oder ein Versicherungsunternehmen (lit f). -/
  glaeubigerKiOderVersicherung : Bool
  /-- Es findet nur die Vormerkung der Erwirkung des Pfandrechts statt (lit f). -/
  nurVormerkung : Bool

/-- Genehmigungspflicht des Ausländerrechtserwerbs nach § 7 Abs 1 (Tatbestand). Lit c und d entfallen beim Wohnbedarf,
    lit e nur bei überwiegend ausländischer Beteiligung und einem Grundvermögen, das vor weniger als fünf Jahren (60 Monate)
    überwiegend erworben wurde. Lit f: Lesart A (siehe Dateikopf). -/
def auslaenderPflicht (a : Auslaender) : Bool :=
  match a.recht with
  | .eigentum => true
  | .baurecht => true
  | .gebrauchWohnungBestand => true
  | .bestand => !a.wohnbedarf
  | .nutzungRaeume => !a.wohnbedarf
  | .beteiligung => a.ueberwiegendAuslaender && decide (a.monateSeitErwerb < 60)
  | .pfandrecht => !(a.glaeubigerKiOderVersicherung && a.nurVormerkung)

/-- Lesart B zu § 7 Abs 1 lit f: ausgenommen ist, wenn eines der beiden Merkmale zutrifft. -/
def pfandrechtPflichtLesartB (kiOderVersicherung nurVormerkung : Bool) : Bool :=
  !(kiOderVersicherung || nurVormerkung)

/-- Die Wertungen zu § 6 Abs 1 und Abs 2. Jedes Merkmal eine Wertung, Voreinstellung nur `offen`. -/
structure Pruefung where
  /-- § 6 Abs 1 lit a: das allgemeine Interesse an einem leistungsfähigen Bauernstand wird berührt und entspricht ihm. -/
  bauernstandInteresse : Wertung := offen
  /-- § 6 Abs 1 lit a: der Erwerber bewirtschaftet das Grundstück im Rahmen eines landwirtschaftlichen Betriebes selbst. -/
  selbstBewirtschaftet : Wertung := offen
  /-- § 6 Abs 1 lit a: der Erwerber hat im Betrieb seinen ständigen Wohnsitz. -/
  wohnsitzImBetrieb : Wertung := offen
  /-- § 6 Abs 1 lit a (zweiter Teil): der Erhaltung und Schaffung eines wirtschaftlich gesunden Grundbesitzes wird nicht widersprochen. -/
  nichtWiderspruchGesund : Wertung := offen
  /-- § 6 Abs 1 lit b: dem Interesse der Forstwirtschaft und dem volkswirtschaftlichen Interesse wird nicht widersprochen. -/
  forstInteresse : Wertung := offen
  /-- § 6 Abs 1 lit c: der Erwerb dient öffentlichen, gemeinnützigen oder kulturellen Aufgaben, dem Wohnbau oder gewerblichen Anlagen. -/
  zweckOeffentlich : Wertung := offen
  /-- § 6 Abs 1 lit c: das Interesse an der bisherigen Nutzung überwiegt das an der neuen Verwendung. -/
  bisherigeNutzungUeberwiegt : Wertung := offen
  /-- § 6 Abs 2 lit a: das Grundstück würde ohne wichtigen Grund der land- oder forstwirtschaftlichen Nutzung entzogen. -/
  entzug : Wertung := offen
  /-- § 6 Abs 2 lit b: die Gegenleistung übersteigt den ortsüblichen Preis erheblich. -/
  ueberhoehterPreis : Wertung := offen
  /-- § 6 Abs 2 lit c: nur zur Bildung oder Vergrößerung von Großgrundbesitz oder Jagdgebieten. -/
  grossgrundOderJagd : Wertung := offen
  /-- § 6 Abs 2 lit d: die Bewirtschaftung durch einen Landwirt ist nicht gesichert. -/
  bewirtschaftungNichtGesichert : Wertung := offen
  /-- § 6 Abs 2 lit e: eine im Agrarverfahren erzielte Bodenbesitzgestaltung würde ohne zwingenden Grund gestört. -/
  agrarverfahren : Wertung := offen
  /-- § 6 Abs 2 lit f: der Rechtserwerb dient der Umgehung des Gesetzes. -/
  umgehung : Wertung := offen
  /-- § 6 Abs 2 lit g: ein Landwirt hat nach § 5 Abs 4 mitgeteilt und nachgewiesen, dass er zum Erwerb in der Lage ist und der
      Betrieb der Aufstockung bedarf, und der Erwerb ist zur Aufstockung geeignet (Eingabe). -/
  landwirtVorrang : Wertung := offen
  /-- Weitere Ausschlussgründe, die die nicht abschließende Aufzählung „insbesondere“ zulässt (Eingabe). -/
  weitereGruende : Wertung := offen

/-- Ausschlussgründe nach § 6 Abs 2 (lit a bis g): ein `ja` macht die Voraussetzung `nein`. -/
def ausschluss (p : Pruefung) : Wertung :=
  oder (oder (oder (oder (oder (oder p.entzug p.ueberhoehterPreis) p.grossgrundOderJagd) p.bewirtschaftungNichtGesichert)
    p.agrarverfahren) p.umgehung) p.landwirtVorrang

/-- Die Grundstücksart für § 6 Abs 1: landwirtschaftlich (lit a oder lit c) oder forstwirtschaftlich (lit b oder lit c). -/
inductive GrundArt where
  /-- Landwirtschaftliches Grundstück. -/
  | landwirtschaftlich
  /-- Forstwirtschaftliches Grundstück. -/
  | forstwirtschaftlich
  deriving DecidableEq, Repr

/-- Die Grundvoraussetzungen des § 6 Abs 1 (ohne Ausschlussgründe). Für ein landwirtschaftliches Grundstück gilt lit a
    (mit der Wohnsitz-Alternative, soweit ein Wohnsitz nicht in Frage kommt) oder lit c; für ein forstwirtschaftliches lit b
    oder lit c (Lesart: Alternativen). -/
def grundVoraussetzung (art : GrundArt) (wohnsitzInFrage : Bool) (p : Pruefung) : Wertung :=
  let c := und p.zweckOeffentlich (nicht p.bisherigeNutzungUeberwiegt)
  match art with
  | .landwirtschaftlich =>
      let a := if wohnsitzInFrage then und (und p.bauernstandInteresse p.selbstBewirtschaftet) p.wohnsitzImBetrieb
               else und p.bauernstandInteresse p.nichtWiderspruchGesund
      oder a c
  | .forstwirtschaftlich => oder p.forstInteresse c

/-- Voraussetzungen des § 6 Abs 1 mit Ausschlussgründen (§ 6 Abs 2): ein Ausschlussgrund macht sie `nein`; ohne
    Ausschluss bleibt das Ergebnis `offen`, bis die weiteren Gründe geklärt sind. -/
def voraussetzung6 (art : GrundArt) (wohnsitzInFrage : Bool) (p : Pruefung) : Wertung :=
  und (grundVoraussetzung art wohnsitzInFrage p) (und (nicht (ausschluss p)) (nicht p.weitereGruende))

/-- § 6 Abs 3: erfolgt der Erwerb nach § 4 Abs 1 zu Ferienzwecken (Eingabe `zuFerienzwecken`), zusätzlich die
    raumplanungsrechtliche Zulässigkeit. Der Zweck ist maßgeblich, nicht die Art des Rechts. -/
def ferienZulaessig (zuFerienzwecken : Bool) (zulaessig : Wertung) : Wertung :=
  if zuFerienzwecken then zulaessig else ja

/-- Voraussetzungen nach § 8 Abs 1 für den Erwerb durch einen Ausländer. Mit Staatsvertrag (§ 8 Abs 2) ist § 8 Abs 1 nicht
    anzuwenden: dann gibt es kein Ergebnis dieser Voraussetzung (`none`). Lit a: für land- oder forstwirtschaftliche Grundstücke
    § 6 erfüllt; lit b: für ein unbebautes Baugrundstück liegt die Erklärung bei; lit c und lit d sind Wertungen. -/
def auslaender8 (staatsvertrag landForstlich baugrundUnbebaut erklaerungBeigelegt : Bool) (vor6 staatspolitisch kulturell : Wertung) :
    Option Wertung :=
  if staatsvertrag then none else
    let a := if landForstlich then vor6 else ja
    let b := if baugrundUnbebaut then (if erklaerungBeigelegt then ja else nein) else ja
    some (und (und (und a b) staatspolitisch) kulturell)

/-! ## Sätze -/

/-- Hilfssatz: ein `ja` rechts macht die Kleene-Oder zu `ja`. -/
theorem oder_ja_r (x : Wertung) : oder x ja = ja := by cases x <;> rfl

theorem oder_ja_l (x : Wertung) : oder ja x = ja := rfl

/-- Ein Ausschlussgrund (hier Großgrundbesitz, lit c) macht die Voraussetzung nicht erfüllt: `nein`. -/
theorem ausschluss_macht_nein (art : GrundArt) (w : Bool) (p : Pruefung) (h : p.grossgrundOderJagd = ja) :
    voraussetzung6 art w p = nein := by
  have hA : ausschluss p = ja := by
    unfold ausschluss
    rw [h]
    simp only [oder_ja_r, oder_ja_l]
  unfold voraussetzung6
  rw [hA]
  generalize grundVoraussetzung art w p = g
  generalize p.weitereGruende = wg
  cases wg <;> cases g <;> rfl

/-- Ohne Ausschlussgrund ist die Voraussetzung nie `ja`, solange weitere Gründe offen sind. -/
theorem ohne_ausschluss_nicht_ja (art : GrundArt) (w : Bool) (p : Pruefung) (hn : ausschluss p = nein)
    (hw : p.weitereGruende = offen) : voraussetzung6 art w p ≠ ja := by
  unfold voraussetzung6
  rw [hn, hw]
  generalize grundVoraussetzung art w p = g
  cases g <;> decide

/-- Bei Staatsvertrag gibt es für § 8 Abs 1 kein Ergebnis. -/
theorem ausl8_staatsvertrag_none (landForstlich baugrund erk : Bool) (v s k : Wertung) :
    auslaender8 true landForstlich baugrund erk v s k = none := rfl

/-- Die Pfandrechts-Lesarten A und B unterscheiden sich bei einem Kreditinstitut, bei dem nicht nur die Vormerkung
    stattfindet: Lesart A verlangt die Genehmigung, Lesart B nimmt das Pfandrecht aus. -/
def pfandBeispiel : Auslaender :=
  { recht := .pfandrecht, wohnbedarf := false, ueberwiegendAuslaender := false, monateSeitErwerb := 0,
    glaeubigerKiOderVersicherung := true, nurVormerkung := false }

theorem pfand_lesarten_verschieden :
    pfandrechtPflichtLesartB true false = false ∧ auslaenderPflicht pfandBeispiel = true := by
  decide

/-- Beteiligung an einer Gesellschaft mit überwiegend ausländischen Gesellschaftern, Erwerb vor 59 Monaten. -/
def beteiligung59 : Auslaender :=
  { recht := .beteiligung, wohnbedarf := false, ueberwiegendAuslaender := true, monateSeitErwerb := 59,
    glaeubigerKiOderVersicherung := false, nurVormerkung := false }

/-- Dieselbe Beteiligung, Erwerb vor 60 Monaten. -/
def beteiligung60 : Auslaender := { beteiligung59 with monateSeitErwerb := 60 }

/-- Die Fünf-Jahres-Grenze: 59 Monate lösen die Pflicht bei überwiegender Beteiligung aus, 60 nicht. -/
theorem fuenf_jahre_grenze :
    auslaenderPflicht beteiligung59 = true ∧ auslaenderPflicht beteiligung60 = false := by
  decide

/-- Ein Wohnraum für den eigenen Wohnbedarf (lit d). -/
def wohnraumBedarf : Auslaender :=
  { recht := .nutzungRaeume, wohnbedarf := true, ueberwiegendAuslaender := false, monateSeitErwerb := 0,
    glaeubigerKiOderVersicherung := false, nurVormerkung := false }

/-- Ein Wohnbedarf nimmt die Wohnräume aus (lit d). -/
theorem wohnbedarf_frei : auslaenderPflicht wohnraumBedarf = false := by
  decide

/-- Die Miete einer Wohnung zum eigenen Wohnbedarf: Bestandrecht an Räumlichkeiten (lit c). -/
def wohnungMiete : Auslaender :=
  { recht := .bestand, wohnbedarf := true, ueberwiegendAuslaender := false, monateSeitErwerb := 0,
    glaeubigerKiOderVersicherung := false, nurVormerkung := false }

/-- Das Bestandrecht an einer Wohnung zum Wohnbedarf ist ausgenommen (§ 7 Abs 1 lit c); das Gebrauchsrecht nicht. -/
theorem bestand_wohnbedarf_frei : auslaenderPflicht wohnungMiete = false ∧
    auslaenderPflicht { wohnungMiete with recht := .gebrauchWohnungBestand } = true := by
  decide

/-! ## Nicht-Leerheit: Beispiele auf beiden Seiten -/

/-- Ein Landwirt, der selbst bewirtschaftet und im Betrieb wohnt, ohne Ausschlussgründe; weitere Gründe offen. -/
def beispielLandwirt : Pruefung :=
  { bauernstandInteresse := ja, selbstBewirtschaftet := ja, wohnsitzImBetrieb := ja, nichtWiderspruchGesund := ja,
    forstInteresse := nein, zweckOeffentlich := nein, bisherigeNutzungUeberwiegt := nein, entzug := nein,
    ueberhoehterPreis := nein, grossgrundOderJagd := nein, bewirtschaftungNichtGesichert := nein, agrarverfahren := nein,
    umgehung := nein, landwirtVorrang := nein }

/-- Derselbe Landwirt, weitere Gründe ausgeschlossen (Eingabe `nein`): die Voraussetzung ist erfüllt. -/
def beispielLandwirtGeprueft : Pruefung := { beispielLandwirt with weitereGruende := nein }

/-- Derselbe Landwirt mit einem Ausschlussgrund (Großgrundbesitz): nicht erfüllt. -/
def beispielGrossgrund : Pruefung := { beispielLandwirtGeprueft with grossgrundOderJagd := ja }

/-- Derselbe Landwirt, weitere Gründe nicht geklärt: offen. -/
def beispielWeitereOffen : Pruefung := { beispielLandwirt with weitereGruende := offen }

theorem beispiel_landwirt_erfuellt :
    voraussetzung6 .landwirtschaftlich true beispielLandwirtGeprueft = ja := by
  decide

theorem beispiel_grossgrund_ausschluss :
    voraussetzung6 .landwirtschaftlich true beispielGrossgrund = nein := by
  decide

theorem beispiel_weitere_offen :
    voraussetzung6 .landwirtschaftlich true beispielWeitereOffen = offen := by
  decide

/-- Die Ferienausnahme: ein Ferienrecht braucht die raumplanungsrechtliche Zulässigkeit, andere Rechte nicht. -/
theorem beispiel_ferien :
    ferienZulaessig true nein = nein ∧ ferienZulaessig false nein = ja := by
  decide

end AustrianLawLean.VGVG.Genehmigung
