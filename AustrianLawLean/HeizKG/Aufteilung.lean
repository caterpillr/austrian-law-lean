import AustrianLawLean.ABGB.Miteigentum

/-!
# Heizkosten: Geltungsbereich und Aufteilung (§§ 3, 5, 6, 9, 10, 12, 13 HeizKG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (Heiz- und Kältekostenabrechnungsgesetz, HeizKG,
Gesetzesnummer 10007277; die Fassung gilt seit 5. Juni 2021, BGBl. I Nr. 101/2021). HeizKG § 3
(`NOR40234262`), § 5 (`NOR40234264`), § 6 (`NOR40234265`), § 9 (`NOR40234268`), § 10 (`NOR40234269`),
§ 12 (`NOR40234271`), § 13 (`NOR40234272`). Eine künftige Fassung ist im RIS nicht kundgemacht.

Zitate:
* **§ 3 Abs 1 HeizKG:** „Dieses Bundesgesetz gilt für die Aufteilung der Versorgungskosten in Gebäuden
  und wirtschaftlichen Einheiten mit mindestens vier Nutzungsobjekten, die 1. durch eine gemeinsame
  Versorgungsanlage mit Wärme, Warmwasser oder Kälte versorgt werden und 2. mit Vorrichtungen zur
  Ermittlung der Verbrauchsanteile ausgestattet sind oder nach den Bestimmungen dieses Bundesgesetzes,
  nach anderen Rechtsvorschriften oder auf Grund vertraglicher Verpflichtungen auszustatten sind.“
* **§ 5 Abs 1 HeizKG:** „Können die Verbrauchsanteile durch Verfahren, die dem Stand der Technik
  entsprechen, ermittelt werden und ist der Energieverbrauch – bezogen auf das Gebäude (wirtschaftliche
  Einheit) – überwiegend von den Abnehmern beeinflussbar, so sind die Energiekosten überwiegend nach den
  Verbrauchsanteilen aufzuteilen.“
* **§ 5 Abs 2 und 4 HeizKG:** „Ist die Erfassung (Messung) des Wärme- oder Kälteverbrauchs nicht
  wirtschaftlich oder aus technischen Gründen […] zur zumindest näherungsweisen Ermittlung der
  Verbrauchsanteile nicht tauglich, so hat das Gericht auf Antrag auszusprechen, dass die Energiekosten
  mit Wirksamkeit für die der Entscheidung folgenden Abrechnungen zur Gänze nach der versorgbaren
  Nutzfläche aufzuteilen sind.“ und „Eine Unwirtschaftlichkeit im Sinne des Abs. 2 liegt jedenfalls dann
  vor, wenn die Summe der laufenden Kosten für den Betrieb der Vorrichtungen zur Erfassung der
  Verbrauchsanteile und der laufenden Kosten für die Erfassung höher ist als die Energiekosten.“
* **§ 6 Abs 1 HeizKG:** „Soweit sonst keine Verpflichtung zur Ausstattung des Gebäudes mit Vorrichtungen
  zur Erfassung (Messung) der Verbrauchsanteile besteht, kann jeder Abnehmer auch nachträglich eine
  solche Ausstattung verlangen, wenn 1. jeder Abnehmer den Energieverbrauch im Sinn des § 5 Abs. 1
  beeinflussen kann und 2. sich die Wirtschaftlichkeit einer solchen Ausstattung aus einem Vergleich der
  dafür entstehenden Kosten mit dem daraus zu erzielenden Nutzen ergibt. Die Wirtschaftlichkeit ist
  gegeben, wenn die aus der Ermittlung der Verbrauchsanteile innerhalb der üblichen Nutzungsdauer zu
  erwartende Einsparung an Energiekosten a) mindestens 10 vH beträgt und b) höher ist als die Summe aus
  den nach dem Stand der Technik erforderlichen Kosten der Ausstattung einerseits und aus den innerhalb
  der üblichen Nutzungsdauer laufend anfallenden Aufwendungen für die Ermittlung der Verbrauchsanteile
  andererseits.“
* **§ 9 Abs 1 und 3 HeizKG:** „Wird von einer gemeinsamen Versorgungsanlage Wärme sowohl für die
  Heizung als auch für Warmwasser bereitgestellt, so hat der Abgeber die Versorgungskosten für Heizung
  und Warmwasser gemäß dem Wärmeverbrauch für die Heizung einerseits und für das Warmwasser
  andererseits zu trennen.“ und „Ist weder eine Messung nach Abs. 1 noch eine Ermittlung nach Abs. 2
  möglich, so sind von den gesamten Versorgungskosten für Heizung und Warmwasser mindestens 50 vH und
  höchstens 70 vH der Heizung und der jeweilige Rest dem Warmwasser zuzuordnen.“
* **§ 10 Abs 1 HeizKG:** „Von den Kosten für Heizung und den nach § 9 ermittelten Kostenanteilen für
  Heizung und Warmwasser hat der Abgeber mindestens 55 vH und höchstens 85 vH der Energiekosten und
  von den Kosten für Kälte mindestens 80 vH der Energiekosten nach den Verbrauchsanteilen und den
  jeweiligen Rest nach der versorgbaren Nutzfläche aufzuteilen.“
* **§ 12 HeizKG:** „Die nicht verbrauchsabhängig aufzuteilenden Energiekosten und die sonstigen Kosten
  des Betriebes sowie ein verbrauchsunabhängiger Anteil im Sinn des § 10 Abs. 2 (Grundpreis,
  Messpreis) sind nach dem Verhältnis der versorgbaren Nutzfläche der versorgten Nutzungsobjekte
  aufzuteilen.“
* **§ 13 Abs 1 bis 3 HeizKG:** „Die Abnehmer und der Abgeber können einstimmig festlegen: 1. die
  Zuordnung der Versorgungskosten für Heizung und Warmwasser gemäß § 9 Abs. 3, 2. jenen Teil der
  Energiekosten, der nach Verbrauchsanteilen zu tragen ist, innerhalb des in § 10 vorgegebenen Rahmens
  und 3. die Aufteilung des nicht verbrauchsabhängigen Anteils an den Versorgungskosten, besonders zur
  Berücksichtigung der unterschiedlichen Nutzungsmöglichkeiten der Abnehmer, abweichend von § 12.“,
  „Vereinbarungen über diese Festlegungen bedürfen zu ihrer Rechtswirksamkeit der Schriftform. Sie
  werden frühestens für die ihnen nachfolgende Abrechnungsperiode wirksam.“ und „Mangels einer
  entsprechenden Vereinbarung haben 1. die Trennung der Anteile von Versorgungskosten für Heizung und
  Warmwasser gemäß § 9 Abs. 3 in einem Verhältnis von 60 vH für Heizung zu 40 vH für Warmwasser und 2.
  die Aufteilung der Energiekosten für Heizung und Warmwasser zu 70 vH nach den Verbrauchsanteilen und
  zu 30 vH nach der versorgbaren Nutzfläche zu erfolgen. 3. die Aufteilung der Energiekosten für Kälte
  zu 90 vH nach den Verbrauchsanteilen und zu 10 vH nach der versorgbaren Nutzfläche zu erfolgen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfrage `ris.py judikatur "HeizKG" --gericht Justiz` (32 Treffer, die ersten zehn gesichtet).
* **RS0125915** (OGH 5 Ob 193/09g; 3 Ob 17/11p; 10 Ob 36/21y), zu § 3 Abs 1: »Erfolgt für jeden
  Wärmeabnehmer gesondert eine unmittelbare und vom Verbrauch anderer Wärmeabnehmer derselben
  wirtschaftlichen Einheit völlig unabhängige und unbeeinflussbare Ermittlung der Verbrauchsanteile
  aufgrund von Einzelverträgen, kommt es also gar nicht zu einer Aufteilung einer Gesamtsumme an
  Verbrauch oder Kosten für mehrere Nutzungsobjekte/Wärmeabnehmer, ist die Anwendbarkeit des HeizKG von
  vornherein zu verneinen.« Im Modell: Konstruktor `Geltung.einzelvertraege`.
* Weitere Rechtssätze zu § 6 Abs 1 Z 2 (RS0115397, RS0115398) und § 2 Z 3 (RS0131809) wurden nicht
  ausgewertet.

## Befunde

* **Der Rahmen hält immer (`verbrauchsprozent_im_rahmen`, `trennungsprozent_im_rahmen`):** Was immer
  Abnehmer und Abgeber vereinbaren oder nicht vereinbaren: der im Modell angewendete Verbrauchsanteil liegt
  für Heizung und Warmwasser zwischen 55 und 85 vH, für Kälte zwischen 80 und 100 vH, die Zuordnung zur
  Heizung zwischen 50 und 70 vH. Das gilt **nach der Modellierung** (Annahme 2), nicht als eigener
  Rechtssatz: Eine unwirksame oder außerhalb des Rahmens liegende Vereinbarung
  (nicht einstimmig, nicht schriftlich, nicht für eine nachfolgende Periode) heißt im Modell „keine
  Vereinbarung“ und es gelten die Sätze des § 13 Abs 3 (`mehrheit_genuegt_nicht`).
* **Nie mehr verteilt als angefallen (`aufteilung_summe_le`):** Die ganzzahlig abgerundete Aufteilung
  verteilt nie mehr als Energie- plus sonstige Kosten. Wegen des Abrundens kann ein Rest von wenigen
  Cent offen bleiben (im Beispiel `beispiel_haus`).
* **Mehr Verbrauch kostet nie weniger (`mehr_verbrauch_nie_billiger`):** Bei gleichen Gesamtgrößen
  bleibt der Verbrauchsteil eines Objekts mit steigendem Verbrauch gleich oder steigt.
* **Heizung und Warmwasser (`trennung_erhaelt_summe`):** Die Trennung nach § 9 verliert keinen Cent.
* **Wirtschaftlichkeit (`wirtschaftlichkeit_beispiele`):** Die nachträgliche Ausstattung nach § 6 Abs 1
  verlangt beide Bedingungen: 10 vH Einsparung und Einsparung über den Kosten.

**Annahmen:** (1) Prozente sind ganze Zahlen (Kreuzmultiplikation, Abrunden auf Cent). Die Kosten- und
Verbrauchswerte kommen als Eingabe; wie der Verbrauch gemessen wird (Stand der Technik), ist nicht
modelliert. Die Obergrenze 100 vH für Kälte ergibt sich aus der Rechenlogik, nicht aus dem Wortlaut.
(2) Welche Rechtsfolge eine Vereinbarung hat, die zwar einstimmig und schriftlich ist, aber den Rahmen des
§ 10 Abs 1 verlässt (etwa 90 vH für Heizung), sagt das Gesetz nicht: Das Modell nimmt an, dass sie
nicht wirkt und der Standard des § 13 Abs 3 gilt. Denkbar wäre auch, dass sie auf die Grenze (85 vH)
zurückgeführt wird; eine Entscheidung dazu wurde nicht gefunden.

## Nicht modelliert

* Der Stand der Technik, die überwiegende Beeinflussbarkeit (§ 5 Abs 1, 3) und die technische
  Untauglichkeit (§ 5 Abs 2) sind Eingaben. Die gerichtliche Feststellung nach § 5 Abs 2 (Außerstreitverfahren,
  § 25) ist nicht modelliert, nur die Bedingung der Unwirtschaftlichkeit nach § 5 Abs 4.
* § 13 Abs 1 Z 3 (abweichende Verteilung des nicht verbrauchsabhängigen Anteils). § 9 Abs 1 und 2 und § 10 Abs 2 sind in
  `HeizKG.Erfassung`, die Begriffe des § 2 in `HeizKG.Begriffe`, § 5 Abs 3 und § 6 Abs 2 und 3 in `HeizKG.Ausstattung`,
  § 15 in `HeizKG.WechselGrundbuch`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 6, 9, 10, 12, 13 HeizKG, OGH RS0125915 | `verbrauchsprozent_im_rahmen`, `trennungsprozent_im_rahmen`, `mehrheit_genuegt_nicht`, `aufteilung_summe_le`, `mehr_verbrauch_nie_billiger`, `trennung_erhaelt_summe`

namespace AustrianLawLean.HeizKG.Aufteilung

/-! ## Geltungsbereich (§ 3 Abs 1) -/

/-- Ob das HeizKG gilt, und wenn nicht: warum nicht. Ein „gilt nicht“ ist nie ein „erlaubt“. -/
inductive Geltung where
  /-- § 3 Abs 1: mindestens vier Nutzungsobjekte, gemeinsame Versorgungsanlage, Vorrichtungen
      vorhanden oder auszustatten. -/
  | gilt
  /-- § 3 Abs 1: weniger als vier Nutzungsobjekte. -/
  | wenigerAlsVierObjekte
  /-- § 3 Abs 1 Z 1: keine gemeinsame Versorgungsanlage. -/
  | keineGemeinsameAnlage
  /-- § 3 Abs 1 Z 2: keine Vorrichtungen und keine Pflicht dazu. -/
  | keineVorrichtungen
  /-- RS0125915: jeder Abnehmer wird auf Grund von Einzelverträgen gesondert und unabhängig vom
      Verbrauch der anderen abgerechnet. -/
  | einzelvertraege
  deriving DecidableEq, Repr

/-- § 3 Abs 1 HeizKG, ergänzt um RS0125915. Reihenfolge der Prüfung: Zahl der Objekte, gemeinsame
    Anlage, Einzelverträge, Vorrichtungen. `ausgestattetOderAuszustatten` fasst „ausgestattet“ und
    „auszustatten“ (nach HeizKG, anderen Vorschriften oder Vertrag) zusammen. -/
def geltung (nutzungsobjekte : Nat) (gemeinsameAnlage ausgestattetOderAuszustatten einzelvertraege : Bool) :
    Geltung :=
  if nutzungsobjekte < 4 then .wenigerAlsVierObjekte
  else if !gemeinsameAnlage then .keineGemeinsameAnlage
  else if einzelvertraege then .einzelvertraege
  else if !ausgestattetOderAuszustatten then .keineVorrichtungen
  else .gilt

/-- Genau vier Nutzungsobjekte reichen, drei nicht; alle Ausgänge sind erreichbar. -/
theorem geltung_beispiele :
    geltung 4 true true false = .gilt ∧ geltung 3 true true false = .wenigerAlsVierObjekte ∧
    geltung 8 false true false = .keineGemeinsameAnlage ∧ geltung 8 true false false = .keineVorrichtungen ∧
    geltung 8 true true true = .einzelvertraege := by
  decide

/-- Das HeizKG gilt nur, wenn alle Voraussetzungen erfüllt sind. -/
theorem gilt_nur_mit_allen_voraussetzungen (n : Nat) (a b c : Bool)
    (h : geltung n a b c = .gilt) : 4 ≤ n ∧ a = true ∧ b = true ∧ c = false := by
  unfold geltung at h
  split at h <;> try (exact absurd h (by decide))
  split at h <;> try (exact absurd h (by decide))
  split at h <;> try (exact absurd h (by decide))
  split at h <;> try (exact absurd h (by decide))
  simp_all <;> omega

/-! ## Unwirtschaftlichkeit und nachträgliche Ausstattung (§ 5 Abs 4, § 6 Abs 1) -/

/-- § 5 Abs 4: Unwirtschaftlichkeit „jedenfalls“, wenn die laufenden Kosten für Betrieb der
    Vorrichtungen und für die Erfassung (zusammen, in Cent) höher sind als die Energiekosten. Nur
    diese Bedingung steht im Gesetz; ob das Gericht ohne sie Unwirtschaftlichkeit annimmt, bleibt offen. -/
def jedenfallsUnwirtschaftlich (laufendeMesskosten energiekosten : Nat) : Bool :=
  energiekosten < laufendeMesskosten

/-- § 6 Abs 1 letzter Satz: Wirtschaftlichkeit der nachträglichen Ausstattung. Einsparung in Cent über
    die übliche Nutzungsdauer: a) mindestens 10 vH der Energiekosten (`10 * einsparung ≥ energiekosten`)
    und b) höher als Ausstattungskosten plus laufende Aufwendungen. -/
def wirtschaftlich (einsparung energiekosten ausstattung laufend : Nat) : Bool :=
  energiekosten ≤ 10 * einsparung && ausstattung + laufend < einsparung

/-- Laufende Messkosten von 12 000 Euro bei 10 000 Euro Energiekosten sind jedenfalls unwirtschaftlich
    (§ 5 Abs 4), bei genau gleichen Kosten nicht. Wirtschaftlich nach § 6 Abs 1: Einsparung 1 000 Euro bei
    10 000 Euro Energiekosten (genau 10 vH) und Kosten von 900 Euro; nicht bei 999 Euro Einsparung (unter
    10 vH) und nicht bei Kosten von 1 000 Euro (nicht höher als die Einsparung). -/
theorem wirtschaftlichkeit_beispiele :
    jedenfallsUnwirtschaftlich 1200000 1000000 = true ∧ jedenfallsUnwirtschaftlich 1000000 1000000 = false ∧
    wirtschaftlich 100000 1000000 60000 30000 = true ∧ wirtschaftlich 99900 1000000 60000 30000 = false ∧
    wirtschaftlich 100000 1000000 60000 40000 = false := by
  decide

/-- Wer 10 vH spart, aber nicht mehr als die Ausstattung kostet, kann keine Ausstattung verlangen. -/
theorem wirtschaftlich_braucht_beides (e en a l : Nat) (h : wirtschaftlich e en a l = true) :
    en ≤ 10 * e ∧ a + l < e := by
  simp only [wirtschaftlich, Bool.and_eq_true, decide_eq_true_eq] at h
  exact h

/-! ## Rahmen und Vereinbarung (§ 9 Abs 3, § 10 Abs 1, § 13) -/

/-- Eine Vereinbarung nach § 13 Abs 1 über einen Prozentsatz. -/
structure Vereinbarung where
  /-- Der vereinbarte Prozentsatz (vH). -/
  prozent : Nat
  /-- § 13 Abs 1: „einstimmig“, also alle Abnehmer und der Abgeber. -/
  einstimmig : Bool := true
  /-- § 13 Abs 2 Satz 1: Schriftform. -/
  schriftlich : Bool := true
  /-- § 13 Abs 2 Satz 2: gilt erst für die der Vereinbarung nachfolgende Abrechnungsperiode; hier: die
      betrachtete Periode ist eine nachfolgende. -/
  nachfolgendePeriode : Bool := true
  deriving DecidableEq, Repr

/-- Der wirksame Prozentsatz zwischen `min` und `max` (beide eingeschlossen). Eine Vereinbarung, die
    nicht einstimmig, nicht schriftlich, nicht für eine nachfolgende Periode oder außerhalb des
    Rahmens ist, gilt nicht, „mangels einer entsprechenden Vereinbarung“ gilt `standard`
    (§ 13 Abs 3). -/
def wirksamerProzent (min max standard : Nat) (v : Option Vereinbarung) : Nat :=
  match v with
  | none => standard
  | some v =>
      if v.einstimmig && v.schriftlich && v.nachfolgendePeriode && min ≤ v.prozent && v.prozent ≤ max
      then v.prozent else standard

/-- Wenn der Standard im Rahmen liegt, liegt der wirksame Prozentsatz immer im Rahmen. -/
theorem wirksamerProzent_im_rahmen (min max standard : Nat) (v : Option Vereinbarung)
    (h1 : min ≤ standard) (h2 : standard ≤ max) :
    min ≤ wirksamerProzent min max standard v ∧ wirksamerProzent min max standard v ≤ max := by
  unfold wirksamerProzent
  cases v with
  | none => exact ⟨h1, h2⟩
  | some v =>
    simp only []
    split
    · rename_i hc
      simp only [Bool.and_eq_true, decide_eq_true_eq] at hc
      exact ⟨hc.1.2, hc.2⟩
    · exact ⟨h1, h2⟩

/-- Die Energieart nach § 10 Abs 1: Heizung (mit Warmwasser) oder Kälte. -/
inductive Energieart where
  | heizungWarmwasser
  | kaelte
  deriving DecidableEq, Repr

/-- § 10 Abs 1 HeizKG: Rahmen des nach Verbrauchsanteilen aufzuteilenden Teils der Energiekosten in
    vH (Untergrenze, Obergrenze): Heizung und Warmwasser 55 bis 85, Kälte mindestens 80 (Obergrenze 100
    ist die Rechenlogik, nicht Wortlaut). -/
def rahmenVerbrauch : Energieart → Nat × Nat
  | .heizungWarmwasser => (55, 85)
  | .kaelte => (80, 100)

/-- § 13 Abs 3 Z 2 und 3 HeizKG: Standard des Verbrauchsanteils in vH (Heizung und Warmwasser 70, Kälte 90). -/
def standardVerbrauch : Energieart → Nat
  | .heizungWarmwasser => 70
  | .kaelte => 90

/-- Der für die Abrechnung geltende Verbrauchsanteil in vH (§ 10 Abs 1, § 13). -/
def verbrauchsprozent (art : Energieart) (v : Option Vereinbarung) : Nat :=
  wirksamerProzent (rahmenVerbrauch art).1 (rahmenVerbrauch art).2 (standardVerbrauch art) v

/-- Der angewendete Verbrauchsanteil liegt immer im Rahmen des § 10 Abs 1, egal was vereinbart wurde. -/
theorem verbrauchsprozent_im_rahmen (art : Energieart) (v : Option Vereinbarung) :
    (rahmenVerbrauch art).1 ≤ verbrauchsprozent art v ∧ verbrauchsprozent art v ≤ (rahmenVerbrauch art).2 := by
  cases art <;> exact wirksamerProzent_im_rahmen _ _ _ v (by decide) (by decide)

/-- § 9 Abs 3 und § 13 Abs 3 Z 1: der der Heizung zuzuordnende Anteil der gesamten Versorgungskosten
    in vH, wenn weder Messung noch Ermittlung möglich ist: 50 bis 70, mangels Vereinbarung 60. -/
def trennungsprozent (v : Option Vereinbarung) : Nat := wirksamerProzent 50 70 60 v

/-- Die Zuordnung zur Heizung liegt immer zwischen 50 und 70 vH. -/
theorem trennungsprozent_im_rahmen (v : Option Vereinbarung) :
    50 ≤ trennungsprozent v ∧ trennungsprozent v ≤ 70 :=
  wirksamerProzent_im_rahmen 50 70 60 v (by decide) (by decide)

/-- Beispiele für alle Ausgänge: 80 vH vereinbart (einstimmig, schriftlich, nächste Periode) für Heizung
    gilt; 90 vH (über 85) nicht, dann 70; nicht einstimmig nicht, dann 70; nicht schriftlich nicht;
    Kälte 90 ohne Vereinbarung; 60 vH bei Kälte (unter 80) nicht. Trennung: 55 vH vereinbart gilt, 75 nicht. -/
theorem vereinbarung_beispiele :
    verbrauchsprozent .heizungWarmwasser (some { prozent := 80 }) = 80 ∧
    verbrauchsprozent .heizungWarmwasser (some { prozent := 90 }) = 70 ∧
    verbrauchsprozent .heizungWarmwasser (some { prozent := 80, einstimmig := false }) = 70 ∧
    verbrauchsprozent .heizungWarmwasser (some { prozent := 80, schriftlich := false }) = 70 ∧
    verbrauchsprozent .heizungWarmwasser (some { prozent := 80, nachfolgendePeriode := false }) = 70 ∧
    verbrauchsprozent .kaelte none = 90 ∧ verbrauchsprozent .kaelte (some { prozent := 60 }) = 90 ∧
    trennungsprozent (some { prozent := 55 }) = 55 ∧ trennungsprozent (some { prozent := 75 }) = 60 ∧
    trennungsprozent none = 60 := by
  decide

/-- Eine Mehrheit, auch eine überwältigende, genügt für eine Änderung des Verbrauchsanteils nicht:
    ohne Einstimmigkeit gilt der Standard, welcher Prozentsatz auch beschlossen wurde (§ 13 Abs 1
    verlangt „einstimmig“). -/
theorem mehrheit_genuegt_nicht (art : Energieart) (p : Nat) (s n : Bool) :
    verbrauchsprozent art (some { prozent := p, einstimmig := false,
                                  schriftlich := s, nachfolgendePeriode := n }) = standardVerbrauch art := by
  cases art <;> simp [verbrauchsprozent, wirksamerProzent, standardVerbrauch, rahmenVerbrauch]

/-! ## Kosten, Trennung und Aufteilung (§§ 9, 10, 12) -/

/-- Versorgungskosten einer Abrechnungsperiode in Cent (§ 2 Z 8): Energiekosten (Z 9) und sonstige
    Kosten des Betriebes (Z 10). -/
structure Kosten where
  energie : Nat
  sonstige : Nat
  deriving DecidableEq, Repr

/-- Gesamte Versorgungskosten. -/
def Kosten.gesamt (k : Kosten) : Nat := k.energie + k.sonstige

/-- § 9 Abs 3: der Teil `prozent` vH (abgerundet auf Cent) einer Kostengruppe. -/
def teilProzent (betrag prozent : Nat) : Nat := betrag * prozent / 100

/-- § 9: Heizungsanteil der Versorgungskosten bei einem Prozentsatz für die Heizung; der Rest ist
    Warmwasser. -/
def Kosten.heizung (k : Kosten) (heizProzent : Nat) : Kosten :=
  { energie := teilProzent k.energie heizProzent, sonstige := teilProzent k.sonstige heizProzent }

/-- § 9: Warmwasseranteil, der „jeweilige Rest“. -/
def Kosten.warmwasser (k : Kosten) (heizProzent : Nat) : Kosten :=
  { energie := k.energie - teilProzent k.energie heizProzent,
    sonstige := k.sonstige - teilProzent k.sonstige heizProzent }

/-- § 9: Die Trennung in Heizung und Warmwasser verliert keinen Cent (Annahme `heizProzent ≤ 100`). -/
theorem trennung_erhaelt_summe (k : Kosten) (p : Nat) (h : p ≤ 100) :
    (k.heizung p).gesamt + (k.warmwasser p).gesamt = k.gesamt := by
  have h1 : teilProzent k.energie p ≤ k.energie :=
    Nat.div_le_of_le_mul (by
      have := Nat.mul_le_mul_left k.energie h
      omega)
  have h2 : teilProzent k.sonstige p ≤ k.sonstige :=
    Nat.div_le_of_le_mul (by
      have := Nat.mul_le_mul_left k.sonstige h
      omega)
  simp only [Kosten.gesamt, Kosten.heizung, Kosten.warmwasser]
  omega

/-- § 10 Abs 1: der nach Verbrauchsanteilen aufzuteilende Topf (`verbrauchsProzent` vH der
    Energiekosten). -/
def verbrauchsTopf (k : Kosten) (verbrauchsProzent : Nat) : Nat := teilProzent k.energie verbrauchsProzent

/-- § 10 Abs 1 und § 12: der nach der versorgbaren Nutzfläche aufzuteilende Topf: der Rest der
    Energiekosten und die sonstigen Kosten des Betriebes. -/
def flaechenTopf (k : Kosten) (verbrauchsProzent : Nat) : Nat :=
  k.energie - verbrauchsTopf k verbrauchsProzent + k.sonstige

/-- Aufteilung auf die Nutzungsobjekte (Cent je Objekt): der Verbrauchstopf im Verhältnis der
    Verbrauchsanteile (`verbrauch`, in beliebiger Einheit) plus der Flächentopf im Verhältnis der
    versorgbaren Nutzflächen (`flaechen`, etwa in Hundertstel Quadratmetern). Beide Listen haben je
    Objekt einen Eintrag. Abgerundet nach § 839 ABGB (`ABGB.Miteigentum.verteile`). -/
def aufteilung (k : Kosten) (verbrauchsProzent : Nat) (verbrauch flaechen : List Nat) : List Nat :=
  List.zipWith (· + ·) (ABGB.Miteigentum.verteile (verbrauchsTopf k verbrauchsProzent) verbrauch)
    (ABGB.Miteigentum.verteile (flaechenTopf k verbrauchsProzent) flaechen)

private theorem sum_zipWith_add_le (l1 l2 : List Nat) :
    (List.zipWith (· + ·) l1 l2).sum ≤ l1.sum + l2.sum := by
  induction l1 generalizing l2 with
  | nil => simp
  | cons a r ih =>
    cases l2 with
    | nil => simp
    | cons b s =>
      simp only [List.zipWith_cons_cons, List.sum_cons]
      have := ih s
      omega

/-- Es wird nie mehr verteilt als angefallen (Annahme `verbrauchsProzent ≤ 100`). Der abgerundete Rest
    bleibt unverteilt. -/
theorem aufteilung_summe_le (k : Kosten) (p : Nat) (hp : p ≤ 100) (v f : List Nat) :
    (aufteilung k p v f).sum ≤ k.gesamt := by
  have h1 := ABGB.Miteigentum.verteile_summe_le (verbrauchsTopf k p) v
  have h2 := ABGB.Miteigentum.verteile_summe_le (flaechenTopf k p) f
  have h3 := sum_zipWith_add_le (ABGB.Miteigentum.verteile (verbrauchsTopf k p) v)
    (ABGB.Miteigentum.verteile (flaechenTopf k p) f)
  have h4 : verbrauchsTopf k p ≤ k.energie :=
    Nat.div_le_of_le_mul (by
      have := Nat.mul_le_mul_left k.energie hp
      omega)
  have h5 : flaechenTopf k p = k.energie - verbrauchsTopf k p + k.sonstige := rfl
  unfold aufteilung
  simp only [Kosten.gesamt]
  omega

/-- Der Kostenanteil eines einzelnen Objekts für Verbrauchsanteil `v` von `vGes` und Fläche `f` von
    `fGes` (dieselbe Rechnung wie `aufteilung`, für ein Objekt). -/
def objektAnteil (k : Kosten) (p v vGes f fGes : Nat) : Nat :=
  verbrauchsTopf k p * v / vGes + flaechenTopf k p * f / fGes

/-- Mehr Verbrauch ist nie billiger: bei gleicher Fläche und gleichen Gesamtgrößen steigt der Anteil
    mit dem Verbrauch nicht an. -/
theorem mehr_verbrauch_nie_billiger (k : Kosten) (p v v' vGes f fGes : Nat) (h : v ≤ v') :
    objektAnteil k p v vGes f fGes ≤ objektAnteil k p v' vGes f fGes := by
  unfold objektAnteil
  have := Nat.div_le_div_right (c := vGes) (Nat.mul_le_mul_left (verbrauchsTopf k p) h)
  omega

/-- Das Haus: vier Wohnungen mit 50, 60, 70 und 80 m² und den Verbrauchsanteilen 100, 200, 300 und 400
    von 1000 Einheiten; Energiekosten 10 000 Euro, sonstige Kosten 1 000 Euro. Beim Standard (70 vH) zahlt
    die kleinste Wohnung 1 469,23 Euro, bei 55 vH Verbrauchsanteil 1 607,69 Euro, bei 85 vH 1 330,76 Euro:
    je höher der Verbrauchsanteil, desto stärker zahlen die sparsamen Objekte weniger. Es bleiben
    wenige Cent Rest (abgerundet). -/
theorem beispiel_haus :
    aufteilung ⟨1000000, 100000⟩ 70 [100, 200, 300, 400] [5000, 6000, 7000, 8000]
      = [146923, 232307, 317692, 403076] ∧
    aufteilung ⟨1000000, 100000⟩ 55 [100, 200, 300, 400] [5000, 6000, 7000, 8000]
      = [160769, 236923, 313076, 389230] ∧
    aufteilung ⟨1000000, 100000⟩ 85 [100, 200, 300, 400] [5000, 6000, 7000, 8000]
      = [133076, 227692, 322307, 416923] ∧
    ([146923, 232307, 317692, 403076].sum = 1099998) := by
  decide

/-- Der Standard 70/30 (§ 13 Abs 3 Z 2) liegt im Rahmen des § 10 Abs 1; ebenso 90 vH bei Kälte. -/
theorem standard_im_rahmen :
    (rahmenVerbrauch .heizungWarmwasser).1 ≤ standardVerbrauch .heizungWarmwasser ∧
    standardVerbrauch .heizungWarmwasser ≤ (rahmenVerbrauch .heizungWarmwasser).2 ∧
    (rahmenVerbrauch .kaelte).1 ≤ standardVerbrauch .kaelte ∧
    standardVerbrauch .kaelte ≤ (rahmenVerbrauch .kaelte).2 := by
  decide

end AustrianLawLean.HeizKG.Aufteilung
