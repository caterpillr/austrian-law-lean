import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lesarten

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

Abgefragt im RIS: Judikatur ‚Grundverkehr‘ bei Vwgh (0 Treffer, Stand 20. 12. 2026); Lvwg und Vfgh nicht abgefragt.
Keine Entscheidung zu §§ 4 bis 8 VGVG gefunden.

## Befunde

* `ausschluss_gdw` und `ausschluss_macht_nein`: Jeder festgestellte Fall des § 6 Abs 2 lit a bis g macht die
  Voraussetzungen des § 6 `nein`, was immer zu Abs 1 festgestellt ist.
* `litA_ohne_ausnahme_einig`: Steht fest, dass ein Betrieb mit Wohnsitz in Frage kommt, führen beide Lesarten der lit a zum
  selben Ergebnis; sie gehen nur beim Ausnahmeteil auseinander (`beispiel_litA_abhaengig`).
* `pfand_offen_gdw`: Beim Pfandrecht hängt die Genehmigungspflicht genau dann an der Lesart, wenn von den beiden Merkmalen
  (Kreditinstitut oder Versicherung; nur Vormerkung) genau eines zutrifft. Das betrifft vor allem das Kreditinstitut, das
  sein Pfandrecht einverleiben lässt.
* `auslaender8_ja_gdw`: Ohne Staatsvertrag sind die Voraussetzungen des § 8 Abs 1 genau dann erfüllt, wenn alle vier
  literae erfüllt sind, soweit sie den Fall betreffen.
* `fuenf_jahre_grenze`: § 7 Abs 1 lit e erfasst einen Erwerb vor weniger als fünf Jahren: vier vollendete Jahre ja, fünf
  nein.

## Lesarten

* **Offen gelassen (§ 7 Abs 1 lit f):** „sofern Gläubiger nicht ein Kreditinstitut … ist oder nicht nur die Vormerkung …
  stattfindet“. Nach dem Satzbau besteht die Pflicht, wenn eine der beiden Verneinungen zutrifft; nach der anderen Lesart
  ist schon ausgenommen, wer eines der beiden Merkmale erfüllt. Weichen sie ab, ist das Ergebnis `offen`.
* **Offen gelassen (§ 6 Abs 1 lit a):** Ob „oder, soweit ein solches nicht in Frage kommt“ nur die Bewirtschaftung und den
  Wohnsitz ersetzt (das Interesse am Bauernstand bleibt nötig) oder den ganzen ersten Teil. Weichen beide ab: `offen`.
* **Annahme (§ 6 Abs 1 lit a bis c als Alternativen):** Für landwirtschaftliche Grundstücke gelten lit a oder lit c, für
  forstwirtschaftliche lit b oder lit c.
* **Annahme (§ 6 Abs 2 „insbesondere“):** Die Aufzählung nennt Beispiele dafür, dass Abs 1 nicht erfüllt ist; weitere
  Fälle sind in der Beurteilung zu Abs 1 selbst erfasst.

## Nicht modelliert

* § 1 (Ziel, Anwendungsbereich) und § 2 (Begriffe: Landwirt, Ausländer, Baugrundstück): Eingaben oder vorausgesetzt. §§ 7
  und 8 gelten nur für Ausländer im Sinne des § 2; das Modell setzt das voraus.
* § 4 Abs 1 lit f (Rechte an juristischen Personen) und die Verordnung nach Abs 2 selbst (nur als Tatsache
  `verordnungPacht`).
* § 5 (Bekanntmachung, Mitteilung des Landwirts, Fristen): nicht modelliert.
* § 6 Abs 1 lit c zweiter Teil (Land, Gemeinde, Bodenpolitik ohne Interessenabwägung): nicht modelliert. Ein Grundstück,
  das zugleich land- und forstwirtschaftlich ist, ist nicht modelliert.
* § 7 Abs 2 (Notare, Firmenbuch): nicht modelliert.
* § 8 Abs 1 lit b mit § 15a: nur als Tatsache „Erklärung beigelegt“. § 8 Abs 2 „soweit“: ein teilweises Entgegenstehen
  eines Staatsvertrags ist nicht modelliert.
* §§ 15a und 32 sowie Übergangs- und Inkrafttretensbestimmungen: nicht gelesen; das Modell gilt für die genannte Fassung
  und sagt nichts über ältere Rechtsgeschäfte.
-/
-- Modultabelle: §§ 4, 6, 7, 8 VGVG (Genehmigungspflicht, Voraussetzungen, Ausländer) | `ausschluss_macht_nein`, `pfand_offen_gdw`, `auslaender8_ja_gdw`

namespace AustrianLawLean.VGVG.Genehmigung

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Lesarten (zusammen sichtBool)

/-- Art des Rechts an einem Grundstück (§ 4 Abs 1 lit a bis e, Abs 2; lit f ist nicht modelliert). -/
inductive Recht4 where
  /-- lit a: das Eigentum. -/
  | eigentum
  /-- lit b: Baurecht oder anderes Recht, bauliche Anlagen auf fremdem Grund zu errichten. -/
  | baurecht
  /-- lit c: Gebrauchsrecht oder Fruchtnießungsrecht. -/
  | gebrauchFrucht
  /-- lit d: Pachtrecht an landwirtschaftlichen Betrieben. -/
  | pachtBetrieb
  /-- Abs 2: Pachtung einzelner Grundstücke, kein Betrieb. -/
  | pachtGrundstueck
  /-- lit e: sonstige Rechte zur Nutzung von Wohnungen und Wohnräumen zu Ferienzwecken. -/
  | ferien
  deriving DecidableEq, Repr

/-- Genehmigungspflicht nach § 4: die Rechte des Abs 1 an land- oder forstwirtschaftlichen Grundstücken; die Pacht
    einzelner Grundstücke nur bei landwirtschaftlichen und nur, wenn eine Verordnung nach Abs 2 sie erfasst. -/
def genehmigungspflicht4 (landForstlich landwirtschaftlich verordnungPacht : Bool) : Recht4 → Bool
  | .pachtGrundstueck => landForstlich && landwirtschaftlich && verordnungPacht
  | _ => landForstlich

/-- Art des Erwerbs durch einen Ausländer nach § 7 Abs 1. -/
inductive Recht7 where
  /-- lit a: Eigentum an Grundstücken oder Bauwerken. -/
  | eigentum
  /-- lit b: Baurecht oder anderes Recht, bauliche Anlagen auf fremdem Grund zu errichten. -/
  | baurecht
  /-- lit c: Gebrauchs-, Fruchtnießungs- oder Wohnungsrecht an Grundstücken. -/
  | gebrauchFruchtWohnung
  /-- lit c: Bestandrecht an Grundstücken. -/
  | bestand
  /-- lit d: sonstige Rechte zur Nutzung von Wohn- und Geschäftsräumen. -/
  | nutzungRaeume
  /-- lit e: Beteiligung an einer GmbH oder eingetragenen Personengesellschaft. -/
  | beteiligung
  /-- lit f: Pfandrecht an Grundstücken oder Bauwerken. -/
  | pfandrecht
  deriving DecidableEq, Repr

/-- Die Tatsachen zu § 7 Abs 1. -/
structure Auslaender where
  /-- Art des Rechts. -/
  recht : Recht7
  /-- Räumlichkeiten, die ständig zur Deckung eines ganzjährig gegebenen Wohnungsbedarfs des Erwerbers und seiner
      Familienangehörigen dienen (Ausnahme beim Bestandrecht der lit c und bei lit d). -/
  wohnbedarf : Bool
  /-- lit e: der Erwerb führt dazu, dass an der Gesellschaft überwiegend Ausländer beteiligt sind. -/
  fuehrtZuUeberwiegend : Bool
  /-- lit e: die Gesellschaft hat Grundvermögen in Vorarlberg. -/
  grundvermoegenVorarlberg : Bool
  /-- lit e: vollendete Jahre seit dem Erwerb des überwiegenden Teils des Grundvermögens (gemessen am Einheitswert). -/
  jahreSeitErwerb : Nat
  /-- lit f: der Gläubiger ist ein Kreditinstitut oder Versicherungsunternehmen. -/
  glaeubigerKiOderVersicherung : Bool
  /-- lit f: es findet nur die Vormerkung der Erwirkung des Pfandrechts statt. -/
  nurVormerkung : Bool

/-- Genehmigungspflicht nach § 7 Abs 1. Beim Pfandrecht `offen`, wo die beiden Lesarten der lit f abweichen. -/
def auslaenderPflicht (a : Auslaender) : Wertung :=
  match a.recht with
  | .eigentum | .baurecht | .gebrauchFruchtWohnung => ja
  | .bestand | .nutzungRaeume => ofBool (!a.wohnbedarf)
  | .beteiligung => ofBool (a.fuehrtZuUeberwiegend && a.grundvermoegenVorarlberg && decide (a.jahreSeitErwerb < 5))
  | .pfandrecht =>
      sichtBool (!a.glaeubigerKiOderVersicherung || !a.nurVormerkung)
        (!a.glaeubigerKiOderVersicherung && !a.nurVormerkung)

/-- Die Beurteilungen zu § 6 Abs 1 und Abs 2. Jedes Merkmal eine Wertung, Voreinstellung nur `offen`. -/
structure Pruefung where
  /-- lit a: entspricht dem allgemeinen Interesse an der Erhaltung eines leistungsfähigen Bauernstandes. -/
  bauernstandInteresse : Wertung := offen
  /-- lit a: Selbstbewirtschaftung im Rahmen eines landwirtschaftlichen Betriebs. -/
  selbstBewirtschaftet : Wertung := offen
  /-- lit a: ständiger Wohnsitz im Betrieb. -/
  wohnsitzImBetrieb : Wertung := offen
  /-- lit a: „ein solches“ kommt nicht in Frage. -/
  kommtNichtInFrage : Wertung := offen
  /-- lit a: widerspricht nicht einem wirtschaftlich gesunden, mittleren und kleinen landwirtschaftlichen Grundbesitz. -/
  nichtWiderspruchGesund : Wertung := offen
  /-- lit b: widerspricht nicht dem Interesse der Forstwirtschaft. -/
  forstInteresse : Wertung := offen
  /-- lit b: widerspricht nicht dem allgemeinen volkswirtschaftlichen Interesse. -/
  volkswirtschaftInteresse : Wertung := offen
  /-- lit c: öffentliche, gemeinnützige oder kulturelle Aufgaben, Wohnbau, industrielle oder gewerbliche Anlagen. -/
  zweckOeffentlich : Wertung := offen
  /-- lit c: das Interesse an der bisherigen Nutzung überwiegt das an der neuen Verwendung. -/
  bisherigeNutzungUeberwiegt : Wertung := offen
  /-- Abs 2 lit a: Entzug aus der Nutzung ohne wichtigen Grund. -/
  entzug : Wertung := offen
  /-- Abs 2 lit b: Gegenleistung erheblich über dem ortsüblichen Preis. -/
  ueberhoehterPreis : Wertung := offen
  /-- Abs 2 lit c: nur zur Bildung oder Vergrößerung von Großgrundbesitz oder Jagdgebieten. -/
  grossgrundOderJagd : Wertung := offen
  /-- Abs 2 lit d: Bewirtschaftung nicht gesichert. -/
  bewirtschaftungNichtGesichert : Wertung := offen
  /-- Abs 2 lit e: Störung einer im Agrarverfahren erzielten Bodenbesitzgestaltung. -/
  agrarverfahren : Wertung := offen
  /-- Abs 2 lit f: Umgehung des Gesetzes. -/
  umgehung : Wertung := offen
  /-- Abs 2 lit g: Vorrang eines Landwirts nach Mitteilung gemäß § 5 Abs 4. -/
  landwirtVorrang : Wertung := offen
  /-- Abs 3: Ferienwohnung nach den raumplanungsrechtlichen Vorschriften zulässig. -/
  ferienNutzungZulaessig : Wertung := offen

/-- § 6 Abs 2 lit a bis g. -/
def ausschluss (p : Pruefung) : Wertung :=
  oder p.entzug (oder p.ueberhoehterPreis (oder p.grossgrundOderJagd (oder p.bewirtschaftungNichtGesichert
    (oder p.agrarverfahren (oder p.umgehung p.landwirtVorrang)))))

/-- Die Grundstücksart für § 6 Abs 1. -/
inductive GrundArt where
  /-- Landwirtschaftlich. -/
  | landwirtschaftlich
  /-- Forstwirtschaftlich. -/
  | forstwirtschaftlich
  deriving DecidableEq, Repr

/-- § 6 Abs 1 lit a in beiden Lesarten (`offen`, wenn sie abweichen). -/
def litA (p : Pruefung) : Wertung :=
  zusammen
    (und p.bauernstandInteresse
      (oder (und p.selbstBewirtschaftet p.wohnsitzImBetrieb) (und p.kommtNichtInFrage p.nichtWiderspruchGesund)))
    (oder (und p.bauernstandInteresse (und p.selbstBewirtschaftet p.wohnsitzImBetrieb))
      (und p.kommtNichtInFrage p.nichtWiderspruchGesund))

/-- § 6 Abs 1: lit a oder lit c (landwirtschaftlich), lit b oder lit c (forstwirtschaftlich). -/
def grundVoraussetzung (art : GrundArt) (p : Pruefung) : Wertung :=
  let c := und p.zweckOeffentlich (nicht p.bisherigeNutzungUeberwiegt)
  match art with
  | .landwirtschaftlich => oder (litA p) c
  | .forstwirtschaftlich => oder (und p.forstInteresse p.volkswirtschaftInteresse) c

/-- Die notwendigen Voraussetzungen des § 6 (Abs 1 bis 3). `ja` heißt nicht, dass genehmigt ist. -/
def voraussetzung6 (art : GrundArt) (zuFerienzwecken : Bool) (p : Pruefung) : Wertung :=
  und (und (grundVoraussetzung art p) (nicht (ausschluss p)))
    (if zuFerienzwecken then p.ferienNutzungZulaessig else ja)

/-- Voraussetzungen des § 8 Abs 1 für den Erwerb durch einen Ausländer. Soweit Staatsverträge entgegenstehen (Abs 2), ist
    Abs 1 nicht anzuwenden (`none`). -/
def auslaender8 (staatsvertrag : Wertung) (landForstlich unbebautesBauland erklaerungBeigelegt : Bool)
    (vor6 staatspolitischUnbeeintraechtigt interesseAmErwerb : Wertung) : Option Wertung :=
  let v := und (und (if landForstlich then vor6 else ja) (ofBool (!unbebautesBauland || erklaerungBeigelegt)))
    (und staatspolitischUnbeeintraechtigt interesseAmErwerb)
  match staatsvertrag with
  | .ja => none
  | .nein => some v
  | .offen => some offen

/-! ## Sätze -/

/-- Der Ausschluss steht genau dann fest, wenn einer der Fälle lit a bis g feststeht. -/
theorem ausschluss_gdw (p : Pruefung) :
    ausschluss p = ja ↔ p.entzug = ja ∨ p.ueberhoehterPreis = ja ∨ p.grossgrundOderJagd = ja ∨
      p.bewirtschaftungNichtGesichert = ja ∨ p.agrarverfahren = ja ∨ p.umgehung = ja ∨ p.landwirtVorrang = ja := by
  have h : ∀ a b : Wertung, oder a b = ja ↔ a = ja ∨ b = ja := by
    intro a b; cases a <;> cases b <;> simp [oder]
  simp only [ausschluss, h]

/-- Ein festgestellter Ausschlussgrund macht die Voraussetzungen `nein`. -/
theorem ausschluss_macht_nein (art : GrundArt) (ferien : Bool) (p : Pruefung) (h : ausschluss p = ja) :
    voraussetzung6 art ferien p = nein := by
  unfold voraussetzung6
  rw [h]
  cases grundVoraussetzung art p <;> cases (if ferien then p.ferienNutzungZulaessig else ja) <;> rfl

/-- Steht fest, dass „ein solches“ in Frage kommt, sind beide Lesarten der lit a gleich. -/
theorem litA_ohne_ausnahme_einig (p : Pruefung) (h : p.kommtNichtInFrage = nein) :
    litA p = zusammen (und p.bauernstandInteresse (und p.selbstBewirtschaftet p.wohnsitzImBetrieb))
      (und p.bauernstandInteresse (und p.selbstBewirtschaftet p.wohnsitzImBetrieb)) := by
  unfold litA
  rw [h]
  cases p.bauernstandInteresse <;> cases p.selbstBewirtschaftet <;> cases p.wohnsitzImBetrieb <;>
    cases p.nichtWiderspruchGesund <;> rfl

/-- **Pfandrecht:** `offen` genau dann, wenn genau eines der beiden Merkmale zutrifft. -/
theorem pfand_offen_gdw (a : Auslaender) (h : a.recht = .pfandrecht) :
    auslaenderPflicht a = offen ↔ a.glaeubigerKiOderVersicherung ≠ a.nurVormerkung := by
  unfold auslaenderPflicht
  rw [h]
  dsimp only
  cases a.glaeubigerKiOderVersicherung <;> cases a.nurVormerkung <;> decide

/-- Staatsvertrag: § 8 Abs 1 ist nicht anzuwenden. -/
theorem auslaender8_vertrag (l b e : Bool) (v s i : Wertung) : auslaender8 ja l b e v s i = none := rfl

/-- **Ohne Staatsvertrag** sind die Voraussetzungen genau dann erfüllt, wenn lit a bis d erfüllt sind. -/
theorem auslaender8_ja_gdw (l b e : Bool) (v s i : Wertung) :
    auslaender8 nein l b e v s i = some ja ↔
      (l = true → v = ja) ∧ (b = true → e = true) ∧ s = ja ∧ i = ja := by
  cases l <;> cases b <;> cases e <;> cases v <;> cases s <;> cases i <;> decide

/-! ## Nicht-Leerheit: Beispiele auf beiden Seiten -/

theorem beispiel_pflicht4 :
    genehmigungspflicht4 true true false .eigentum = true ∧ genehmigungspflicht4 false true false .eigentum = false ∧
    genehmigungspflicht4 true true false .pachtBetrieb = true ∧
    genehmigungspflicht4 true true false .pachtGrundstueck = false ∧
    genehmigungspflicht4 true true true .pachtGrundstueck = true ∧
    genehmigungspflicht4 true false true .pachtGrundstueck = false := by decide

/-- Ein Pfandrecht einer Bank, das einverleibt wird. -/
def pfandBank : Auslaender :=
  { recht := .pfandrecht, wohnbedarf := false, fuehrtZuUeberwiegend := false, grundvermoegenVorarlberg := false,
    jahreSeitErwerb := 0, glaeubigerKiOderVersicherung := true, nurVormerkung := false }

theorem beispiel_pfand :
    auslaenderPflicht pfandBank = offen ∧
    auslaenderPflicht { pfandBank with glaeubigerKiOderVersicherung := false } = ja ∧
    auslaenderPflicht { pfandBank with nurVormerkung := true } = nein := by decide

/-- Beteiligung mit Grundvermögen, Erwerb vor vier vollendeten Jahren. -/
def beteiligung4 : Auslaender :=
  { pfandBank with recht := .beteiligung, fuehrtZuUeberwiegend := true, grundvermoegenVorarlberg := true,
                   jahreSeitErwerb := 4 }

theorem fuenf_jahre_grenze :
    auslaenderPflicht beteiligung4 = ja ∧ auslaenderPflicht { beteiligung4 with jahreSeitErwerb := 5 } = nein ∧
    auslaenderPflicht { beteiligung4 with grundvermoegenVorarlberg := false } = nein := by decide

/-- Miete einer Wohnung zum eigenen Wohnbedarf. -/
def wohnungMiete : Auslaender := { pfandBank with recht := .bestand, wohnbedarf := true }

theorem beispiel_wohnbedarf :
    auslaenderPflicht wohnungMiete = nein ∧
    auslaenderPflicht { wohnungMiete with recht := .nutzungRaeume } = nein ∧
    auslaenderPflicht { wohnungMiete with recht := .gebrauchFruchtWohnung } = ja ∧
    auslaenderPflicht { wohnungMiete with wohnbedarf := false } = ja := by decide

/-- Ein Landwirt, der selbst bewirtschaftet und im Betrieb wohnt, ohne Ausschlussgründe. -/
def beispielLandwirt : Pruefung :=
  { bauernstandInteresse := ja, selbstBewirtschaftet := ja, wohnsitzImBetrieb := ja, kommtNichtInFrage := nein,
    nichtWiderspruchGesund := ja, forstInteresse := ja, volkswirtschaftInteresse := ja, zweckOeffentlich := nein,
    bisherigeNutzungUeberwiegt := nein, entzug := nein, ueberhoehterPreis := nein, grossgrundOderJagd := nein,
    bewirtschaftungNichtGesichert := nein, agrarverfahren := nein, umgehung := nein, landwirtVorrang := nein,
    ferienNutzungZulaessig := nein }

theorem beispiel_landwirt_erfuellt : voraussetzung6 .landwirtschaftlich false beispielLandwirt = ja := by decide

theorem beispiel_forst :
    voraussetzung6 .forstwirtschaftlich false beispielLandwirt = ja ∧
    voraussetzung6 .forstwirtschaftlich false { beispielLandwirt with volkswirtschaftInteresse := nein } = nein := by
  decide

theorem beispiel_grossgrund_ausschluss :
    voraussetzung6 .landwirtschaftlich false { beispielLandwirt with grossgrundOderJagd := ja } = nein :=
  ausschluss_macht_nein _ _ _ (by decide)

theorem beispiel_ferien : voraussetzung6 .landwirtschaftlich true beispielLandwirt = nein := by decide

/-- Ohne Interesse am Bauernstand, aber mit dem Ausnahmeteil: die Lesarten gehen auseinander. -/
theorem beispiel_litA_abhaengig :
    litA { beispielLandwirt with bauernstandInteresse := nein, kommtNichtInFrage := ja } = offen := by decide

theorem beispiel_ausl8 :
    auslaender8 nein true false false ja ja ja = some ja ∧
    auslaender8 nein false true false ja ja ja = some nein ∧
    auslaender8 offen true false false ja ja ja = some offen := by decide

end AustrianLawLean.VGVG.Genehmigung
