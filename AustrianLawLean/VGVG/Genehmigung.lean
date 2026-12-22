import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Lesarten

/-!
# Vorarlberger Grundverkehrsgesetz (VGVG): Genehmigungspflicht und Voraussetzungen (§§ 3, 4, 6 bis 9)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Grundverkehrsgesetz (Vorarlberg), Gesetzesnummer 20000597, Fassung vom 20. Dezember 2026 (CC BY 4.0).
Dokumentnummern: § 1 (`LVB40037545`), § 2 (`LVB40037546`), § 3 (`LVB40042426`), § 4 (`LVB40037547`), § 5 (`LVB40042427`), § 6 (`LVB40037549`),
§ 7 (`LVB40037550`), § 8 (`LVB40037551`), § 9 (`LVB40037552`). Fassungsanmerkungen: LGBl. Nr. 39/2011, 5/2019, 4/2022.

Zitate (wörtlich, RIS):
* **§ 3 Abs 1 (Einleitung):** „Soweit sich dies aus dem Recht der Europäischen Union ergibt, gelten die Regelungen über den
  Grunderwerb durch Ausländer nicht für“
* **§ 3 Abs 2:** „Soweit sich aus staatsvertraglichen Verpflichtungen ergibt, dass Personen gleich wie Inländer zu behandeln
  sind, gelten die Regelungen über den Grunderwerb durch Ausländer nicht.“
* **§ 9 Abs 1 (Einleitung):** „Der grundverkehrsbehördlichen Genehmigung oder einer Erklärung bedürfen nicht Rechtserwerbe“
* **§ 9 Abs 1 lit l:** „des Eigentums an unbebauten land- oder forstwirtschaftlichen Grundstücken bis zu einem Ausmaß von
  höchstens 300 m2, sofern die für die Teilung des Grundstückes nach dem Raumplanungsgesetz erforderliche Bewilligung
  erteilt worden ist.“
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

Abgefragt im RIS: Judikatur ‚Grundverkehr‘ bei Vwgh (0 Treffer, Stand 20. 12. 2026); Lvwg, Vfgh und OGH nicht abgefragt.
Keine Entscheidung zu §§ 3 bis 9 VGVG gefunden.

## Befunde

* `beispiel_ausnahme9` und `beispiel_gleichgestellt`: Die Fälle des § 9 Abs 1 (Familie; unbebaute Grundstücke bis 300 m² bei
  bewilligter Teilung) nehmen die Genehmigungspflicht weg; die Gleichstellung nach § 3 nimmt nur die Pflicht für Ausländer
  nach § 7 weg, die nach § 4 bleibt.
* `litA_ohne_ausnahme_einig`: Steht fest, dass ein Betrieb mit Wohnsitz in Frage kommt, führen beide Lesarten der lit a zum
  selben Ergebnis; sie gehen nur beim Ausnahmeteil auseinander (`beispiel_litA_abhaengig`).
* `pfand_offen_gdw`: Beim Pfandrecht hängt der Tatbestand des § 7 Abs 1 lit f genau dann an der Lesart, wenn von den beiden Merkmalen
  (Kreditinstitut oder Versicherung; nur Vormerkung) genau eines zutrifft. Das betrifft etwa das Kreditinstitut, das
  sein Pfandrecht einverleiben lässt.
* Die Voraussetzungen des § 6 (`voraussetzung6`) sind ohne den zweiten Teil der lit c gerechnet; für Land und Gemeinde ist
  ein `nein` daraus nicht verlässlich.
* `fuenf_jahre_grenze`: § 7 Abs 1 lit e erfasst einen Erwerb vor weniger als fünf Jahren: vier vollendete Jahre ja, fünf
  nein.

Kein Befund, nur Entfaltung der Definitionen: `ausschluss_gdw`, `ausschluss_macht_nein`, `gleichgestellt_frei`,
`auslaender8_vertrag`, `auslaender8_ja_gdw`.

## Lesarten

* **Offen gelassen (§ 7 Abs 1 lit f):** „sofern Gläubiger nicht ein Kreditinstitut … ist oder nicht nur die Vormerkung …
  stattfindet“. Nach dem Satzbau besteht die Pflicht, wenn eine der beiden Verneinungen zutrifft; nach der anderen Lesart
  ist schon ausgenommen, wer eines der beiden Merkmale erfüllt. Weichen sie ab, ist das Ergebnis `offen`.
* **Offen gelassen (§ 6 Abs 1 lit a):** Ob „oder, soweit ein solches nicht in Frage kommt“ nur die Bewirtschaftung und den
  Wohnsitz ersetzt (das Interesse am Bauernstand bleibt nötig) oder den ganzen ersten Teil. Weichen beide ab: `offen`.
* **Annahme (Rechtserwerb unter Lebenden):** Die Ergebnisse gelten nicht für Erwerbe von Todes wegen; nach § 9 Abs 2 sind
  solche durch andere als nächste Angehörige zu genehmigen, außer bei Umgehung.
* **Annahme (§ 6 Abs 1 lit a bis c als Alternativen):** Für landwirtschaftliche Grundstücke gelten lit a oder lit c, für
  forstwirtschaftliche lit b oder lit c.
* **Annahme (§ 6 Abs 2 „insbesondere“):** Die Aufzählung nennt Beispiele dafür, dass Abs 1 nicht erfüllt ist; weitere
  Fälle sind in der Beurteilung zu Abs 1 selbst erfasst.

## Nicht modelliert

* § 9 Abs 1 lit c bis k nur als Wertung `andere`; § 9 Abs 2 (Erwerb von Todes wegen durch andere Personen) nicht modelliert.
* § 1 (Ziel, Anwendungsbereich, Eisenbahnbuch) und § 2 (Begriffe: Landwirt, Ausländer, Baugrundstück): Eingaben oder
  vorausgesetzt. §§ 7 und 8 gelten nur für Ausländer im Sinne des § 2; das Modell setzt das voraus.
* § 4 Abs 1 lit f (Rechte an juristischen Personen) und die Verordnung nach Abs 2 selbst (nur als Tatsache
  `verordnungPacht`).
* § 5 (Bekanntmachung, Mitteilung des Landwirts, Fristen): nicht modelliert.
* § 6 Abs 1 lit c zweiter Teil (Land, Gemeinde, Bodenpolitik ohne Interessenabwägung): nicht modelliert. Ein Grundstück,
  das zugleich land- und forstwirtschaftlich ist, ist nicht modelliert.
* § 7 Abs 2 (Notare, Firmenbuch): nicht modelliert.
* § 8 Abs 1 lit b mit § 15a: nur als Tatsache „Erklärung beigelegt“. § 8 Abs 2 „soweit“: ein teilweises Entgegenstehen
  eines Staatsvertrags ist nicht modelliert.
* § 6a (Erklärungspflicht bei unbebauten Baugrundstücken) und §§ 10 bis 32 (Auflagen, Behörden, Verfahren, Versteigerung,
  Erbschaft, Grundbuch, Strafen): nicht modelliert, auch nicht § 27 (ohne Genehmigung darf das Rechtsgeschäft nicht
  durchgeführt werden; mit der Versagung wird es rückwirkend unwirksam).
* Übergangsrecht (§§ 33, 34 und 36, gelesen): Vor dem 1. Jänner 1994 abgeschlossene, damals genehmigungsfreie
  Rechtsgeschäfte unterliegen dem Gesetz nicht (§ 33 Abs 1); für die Erklärungspflicht bei Baugrundstücken gilt die Fassung
  LGBl.Nr. 5/2019 nur für spätere Erwerbe (§ 34 Abs 2). Das Modell rechnet die genannte Fassung und sagt nichts über ältere
  Rechtsgeschäfte.
-/
-- Modultabelle: §§ 3, 4, 6 bis 9 VGVG (Genehmigungspflicht, Voraussetzungen, Ausländer) | `pfand_offen_gdw`, `litA_ohne_ausnahme_einig`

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

/-- Die Tatsachen für die Ausnahmen des § 9 Abs 1. -/
structure Ausnahme where
  /-- lit a oder b: Verwandtschaft oder Schwägerschaft in gerader Linie, Geschwister (samt Ehegatten und eingetragenen
      Partnern), Onkel oder Tante und Neffe oder Nichte als gesetzliche Erben, Ehegatten und eingetragene Partner (auch nach
      Auflösung im Rahmen der Aufteilung). -/
  familie : Bool
  /-- lit l: land- oder forstwirtschaftliches Grundstück. -/
  landForstlich : Bool
  /-- lit l: unbebaut. -/
  unbebaut : Bool
  /-- lit l: Ausmaß in Quadratmetern (höchstens 300). -/
  flaecheM2 : Nat
  /-- lit l: die für die Teilung nach dem Raumplanungsgesetz erforderliche Bewilligung ist erteilt. -/
  teilungBewilligt : Bool
  /-- Liegt ein Fall der lit c bis k vor? -/
  andere : Wertung

/-- § 9 Abs 1: ob der Rechtserwerb keiner Genehmigung bedarf. lit l gilt nur beim Eigentum. -/
def ausnahme9 (eigentum : Bool) (a : Ausnahme) : Wertung :=
  oder (ofBool (a.familie || (eigentum && a.landForstlich && a.unbebaut && decide (a.flaecheM2 ≤ 300) && a.teilungBewilligt)))
    a.andere

/-- Genehmigungspflicht nach § 4 ohne die Ausnahmen des § 9 Abs 1: die Rechte des Abs 1 an land- oder forstwirtschaftlichen
    Grundstücken (lit d nur landwirtschaftliche Betriebe); die Pacht einzelner Grundstücke nur bei landwirtschaftlichen und
    nur, wenn eine Verordnung nach Abs 2 sie erfasst. -/
def genehmigungspflicht4 (recht : Recht4) (landwirtschaftlich verordnungPacht : Bool) (a : Ausnahme) : Wertung :=
  let tatbestand := a.landForstlich && match recht with
    | .pachtBetrieb => landwirtschaftlich
    | .pachtGrundstueck => landwirtschaftlich && verordnungPacht
    | _ => true
  und (ofBool tatbestand) (nicht (ausnahme9 (decide (recht = .eigentum)) a))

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
  /-- § 3: nach Unionsrecht oder Staatsvertrag wie ein Inländer zu behandeln. -/
  gleichgestellt : Wertung
  /-- § 9 Abs 1: die Tatsachen der Ausnahmen. -/
  ausnahme : Ausnahme

/-- Tatbestand des § 7 Abs 1. Beim Pfandrecht `offen`, wo die beiden Lesarten der lit f abweichen. -/
def auslaenderTatbestand (a : Auslaender) : Wertung :=
  match a.recht with
  | .eigentum | .baurecht | .gebrauchFruchtWohnung => ja
  | .bestand | .nutzungRaeume => ofBool (!a.wohnbedarf)
  | .beteiligung => ofBool (a.fuehrtZuUeberwiegend && a.grundvermoegenVorarlberg && decide (a.jahreSeitErwerb < 5))
  | .pfandrecht =>
      sichtBool (!a.glaeubigerKiOderVersicherung || !a.nurVormerkung)
        (!a.glaeubigerKiOderVersicherung && !a.nurVormerkung)

/-- Genehmigungspflicht nach § 7 Abs 1: Tatbestand, keine Gleichstellung (§ 3) und keine Ausnahme (§ 9 Abs 1). -/
def auslaenderPflicht (a : Auslaender) : Wertung :=
  und (auslaenderTatbestand a)
    (und (nicht a.gleichgestellt) (nicht (ausnahme9 (decide (a.recht = .eigentum)) a.ausnahme)))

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

/-- § 6 Abs 1: lit a oder lit c (landwirtschaftlich), lit b oder lit c (forstwirtschaftlich). Ohne den zweiten Teil der
    lit c (Land, Gemeinde: keine Interessenabwägung), für solche Erwerber ist ein `nein` nicht verlässlich. -/
def grundVoraussetzung (art : GrundArt) (p : Pruefung) : Wertung :=
  let c := und p.zweckOeffentlich (nicht p.bisherigeNutzungUeberwiegt)
  match art with
  | .landwirtschaftlich => oder (litA p) c
  | .forstwirtschaftlich => oder (und p.forstInteresse p.volkswirtschaftInteresse) c

/-- Die notwendigen Voraussetzungen des § 6 (Abs 1 bis 3) für einen Rechtserwerb unter Lebenden (für Erwerbe von Todes wegen
    siehe § 9 Abs 2, nicht modelliert). `ja` heißt nicht, dass genehmigt ist. -/
def voraussetzung6 (art : GrundArt) (zuFerienzwecken : Bool) (p : Pruefung) : Wertung :=
  und (und (grundVoraussetzung art p) (nicht (ausschluss p)))
    (if zuFerienzwecken then p.ferienNutzungZulaessig else ja)

/-- Voraussetzungen des § 8 Abs 1 für den Erwerb durch einen Ausländer. Bei Gleichstellung (§ 3) gelten die Regeln über den
    Ausländergrunderwerb nicht, und soweit Staatsverträge entgegenstehen (§ 8 Abs 2), ist Abs 1 nicht anzuwenden (`none`). -/
def auslaender8 (gleichgestellt staatsvertrag : Wertung) (landForstlich unbebautesBauland erklaerungBeigelegt : Bool)
    (vor6 staatspolitischUnbeeintraechtigt interesseAmErwerb : Wertung) : Option Wertung :=
  let v := und (und (if landForstlich then vor6 else ja) (ofBool (!unbebautesBauland || erklaerungBeigelegt)))
    (und staatspolitischUnbeeintraechtigt interesseAmErwerb)
  match oder gleichgestellt staatsvertrag with
  | .ja => none
  | .nein => some v
  | .offen => some offen

/-! ## Sätze -/

/-- Der Ausschluss steht genau dann fest, wenn einer der Fälle lit a bis g feststeht (ausgewiesen). -/
theorem ausschluss_gdw (p : Pruefung) :
    ausschluss p = ja ↔ p.entzug = ja ∨ p.ueberhoehterPreis = ja ∨ p.grossgrundOderJagd = ja ∨
      p.bewirtschaftungNichtGesichert = ja ∨ p.agrarverfahren = ja ∨ p.umgehung = ja ∨ p.landwirtVorrang = ja := by
  have h : ∀ a b : Wertung, oder a b = ja ↔ a = ja ∨ b = ja := by
    intro a b; cases a <;> cases b <;> simp [oder]
  simp only [ausschluss, h]

/-- Ein festgestellter Ausschlussgrund macht die Voraussetzungen `nein` (ausgewiesen). -/
theorem ausschluss_macht_nein (art : GrundArt) (ferien : Bool) (p : Pruefung) (h : ausschluss p = ja) :
    voraussetzung6 art ferien p = nein := by
  unfold voraussetzung6
  rw [h]
  cases grundVoraussetzung art p <;> cases (if ferien then p.ferienNutzungZulaessig else ja) <;> rfl

/-- Steht fest, dass „ein solches“ in Frage kommt, führen beide Lesarten der lit a zum selben Ergebnis: Es zählen das
    Interesse am Bauernstand, die Selbstbewirtschaftung und der Wohnsitz im Betrieb. -/
theorem litA_ohne_ausnahme_einig (p : Pruefung) (h : p.kommtNichtInFrage = nein) :
    litA p = und p.bauernstandInteresse (und p.selbstBewirtschaftet p.wohnsitzImBetrieb) := by
  unfold litA
  rw [h]
  cases p.bauernstandInteresse <;> cases p.selbstBewirtschaftet <;> cases p.wohnsitzImBetrieb <;>
    cases p.nichtWiderspruchGesund <;> rfl

/-- **Pfandrecht:** Der Tatbestand ist `offen` genau dann, wenn genau eines der beiden Merkmale zutrifft. -/
theorem pfand_offen_gdw (a : Auslaender) (h : a.recht = .pfandrecht) :
    auslaenderTatbestand a = offen ↔ a.glaeubigerKiOderVersicherung ≠ a.nurVormerkung := by
  unfold auslaenderTatbestand
  rw [h]
  dsimp only
  cases a.glaeubigerKiOderVersicherung <;> cases a.nurVormerkung <;> decide

/-- Wer gleichgestellt ist (§ 3), braucht die Genehmigung nach § 7 nicht (ausgewiesen). -/
theorem gleichgestellt_frei (a : Auslaender) (h : a.gleichgestellt = ja) : auslaenderPflicht a = nein := by
  unfold auslaenderPflicht
  rw [h]
  cases auslaenderTatbestand a <;> cases nicht (ausnahme9 (decide (a.recht = .eigentum)) a.ausnahme) <;> rfl

/-- Staatsvertrag: § 8 Abs 1 ist nicht anzuwenden (ausgewiesen). -/
theorem auslaender8_vertrag (g : Wertung) (l b e : Bool) (v s i : Wertung) : auslaender8 g ja l b e v s i = none := by
  cases g <;> rfl

/-- Ohne Gleichstellung und Staatsvertrag sind die Voraussetzungen genau dann erfüllt, wenn lit a bis d erfüllt sind
    (ausgewiesen). -/
theorem auslaender8_ja_gdw (l b e : Bool) (v s i : Wertung) :
    auslaender8 nein nein l b e v s i = some ja ↔
      (l = true → v = ja) ∧ (b = true → e = true) ∧ s = ja ∧ i = ja := by
  cases l <;> cases b <;> cases e <;> cases v <;> cases s <;> cases i <;> decide

/-! ## Nicht-Leerheit: Beispiele auf beiden Seiten -/

/-- Zwischen Fremden, 5 000 m², kein Fall des § 9. -/
def keineAusnahme : Ausnahme :=
  { familie := false, landForstlich := true, unbebaut := true, flaecheM2 := 5000, teilungBewilligt := false, andere := nein }

theorem beispiel_pflicht4 :
    genehmigungspflicht4 .eigentum true false keineAusnahme = ja ∧
    genehmigungspflicht4 .eigentum true false { keineAusnahme with landForstlich := false } = nein ∧
    genehmigungspflicht4 .pachtBetrieb true false keineAusnahme = ja ∧
    genehmigungspflicht4 .pachtBetrieb false false keineAusnahme = nein ∧
    genehmigungspflicht4 .pachtGrundstueck true false keineAusnahme = nein ∧
    genehmigungspflicht4 .pachtGrundstueck true true keineAusnahme = ja ∧
    genehmigungspflicht4 .pachtGrundstueck false true keineAusnahme = nein := by decide

/-- § 9 Abs 1: Familie ist frei; 300 m² mit bewilligter Teilung sind frei, 301 m² nicht. -/
theorem beispiel_ausnahme9 :
    genehmigungspflicht4 .eigentum true false { keineAusnahme with familie := true } = nein ∧
    genehmigungspflicht4 .eigentum true false { keineAusnahme with flaecheM2 := 300, teilungBewilligt := true } = nein ∧
    genehmigungspflicht4 .eigentum true false { keineAusnahme with flaecheM2 := 301, teilungBewilligt := true } = ja ∧
    genehmigungspflicht4 .eigentum true false { keineAusnahme with andere := offen } = offen := by decide

/-- Ein Pfandrecht einer Bank, das einverleibt wird. -/
def pfandBank : Auslaender :=
  { recht := .pfandrecht, wohnbedarf := false, fuehrtZuUeberwiegend := false, grundvermoegenVorarlberg := false,
    jahreSeitErwerb := 0, glaeubigerKiOderVersicherung := true, nurVormerkung := false, gleichgestellt := nein,
    ausnahme := keineAusnahme }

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

/-- Allein über lit c: öffentlicher Zweck ohne Interesse am Bauernstand. -/
theorem beispiel_litC :
    voraussetzung6 .landwirtschaftlich false
      { beispielLandwirt with bauernstandInteresse := nein, zweckOeffentlich := ja } = ja := by decide

theorem beispiel_ferien : voraussetzung6 .landwirtschaftlich true beispielLandwirt = nein := by decide

/-- Ohne Interesse am Bauernstand, aber mit dem Ausnahmeteil: die Lesarten gehen auseinander. -/
theorem beispiel_litA_abhaengig :
    litA { beispielLandwirt with bauernstandInteresse := nein, kommtNichtInFrage := ja } = offen := by decide

theorem beispiel_ausl8 :
    auslaender8 nein nein true false false ja ja ja = some ja ∧
    auslaender8 nein nein false true false ja ja ja = some nein ∧
    auslaender8 nein offen true false false ja ja ja = some offen ∧
    auslaender8 ja nein true false false ja ja ja = none := by decide

/-- § 3 nimmt die Pflicht nach § 7 weg. -/
theorem beispiel_gleichgestellt : auslaenderPflicht { pfandBank with gleichgestellt := ja } = nein :=
  gleichgestellt_frei _ rfl

/-! ## Weitere Grenzfälle und Anwendungen -/

example : auslaenderPflicht { pfandBank with ausnahme := { keineAusnahme with familie := true } } = nein := by decide
example : auslaenderTatbestand pfandBank = offen := (pfand_offen_gdw _ rfl).2 (by decide)
example : auslaender8 nein ja true false false ja ja ja = none := auslaender8_vertrag _ _ _ _ _ _ _
example := litA_ohne_ausnahme_einig beispielLandwirt rfl
example : voraussetzung6 .landwirtschaftlich false { beispielLandwirt with entzug := offen } = offen := by decide
example : auslaenderPflicht { pfandBank with recht := .baurecht } = ja ∧
    genehmigungspflicht4 .baurecht true false keineAusnahme = ja ∧
    genehmigungspflicht4 .gebrauchFrucht true false keineAusnahme = ja ∧
    genehmigungspflicht4 .ferien true false keineAusnahme = ja := by decide

end AustrianLawLean.VGVG.Genehmigung
