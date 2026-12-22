import AustrianLawLean.ABGB.Miteigentum
import AustrianLawLean.HeizKG.Uebergang

/-!
# Heizkosten: Geltungsbereich und Aufteilung (§§ 3, 5, 6, 9, 10, 12, 13 HeizKG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, Stand der Überarbeitung am 22. Dezember 2026 (Heiz- und Kältekostenabrechnungsgesetz, HeizKG,
Gesetzesnummer `10007277`; die Fassung gilt seit 5. Juni 2021, BGBl. I Nr. 101/2021). HeizKG § 3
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

* @nicht-modelliert p3/abs3: Verweis auf § 29 für Gebäude mit verbrauchsabhängiger Abrechnung vor dem 1. Oktober 1992;
  die Regeln des § 29 rechnet `HeizKG.Uebergang`, das Regime `HeizKG.Verhaeltnis`.
* @nicht-modelliert p3/abs4: Derselbe Verweis für Kältekosten vor dem 25. Oktober 2020; das Modell fragt nicht nach
  diesem Stichtag, ‚Altfall‘ ist dort eine Eingabe.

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

* **Der Rahmen hält unter der geltenden Fassung ohne Ausspruch (`verbrauchsprozent_im_rahmen`, `trennungsprozent_im_rahmen`):**
  Was immer Abnehmer und Abgeber vereinbaren oder nicht vereinbaren: Für Perioden ab dem 31. Dezember 2021 liegt der
  angewendete Verbrauchsanteil für Heizung und Warmwasser zwischen 55 und 85 vH (bei Arbeitspreisen nach § 10 Abs 2 bis
  100 vH), für Kälte zwischen 80 und 100 vH, die Zuordnung zur Heizung zwischen 50 und 70 vH. Das gilt **nach der
  Modellierung** (Annahme 2), nicht als eigener Rechtssatz: Eine unwirksame oder außerhalb des Rahmens liegende
  Vereinbarung heißt im Modell „keine Vereinbarung“ und es gelten die Sätze des § 13 Abs 3 (`mehrheit_genuegt_nicht`).
* **Nach dem Ausspruch nach § 5 Abs 2 zählt der Verbrauch nicht mehr (`verbrauchsprozent_ausspruch`):** Der Verbrauchsanteil
  ist 0 vH, auch wenn der Schlüssel schon vor dem 1. Oktober 1992 vereinbart oder angewendet wurde (§ 29 Abs 6).
* **Ältere Perioden (§ 29 Abs 3 und 10):** Der Satz kommt aus einer Quelle (`Uebergang.periodenSatz`): vor dem
  5. Juni 2021 beendete Perioden nach den letzten angewendeten Grundsätzen (vor 1994 endende nach Abs 3), Perioden, bei
  denen offen ist, welche Fassung gilt, nur dann mit Ergebnis, wenn alt und neu übereinstimmen. Unbekannte Grundsätze
  geben kein Ergebnis.
* **Arbeitspreis (§ 10 Abs 2):** Der Satz gilt dort nur für den Arbeitspreis; Grund- und Messpreis gehen nach der
  Fläche (`Erfassung.aufteilungArbeitspreis`).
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

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach der Behebung der Review-Befunde): `verbrauchsprozent` und `trennungsprozent` 11 gültige Mutanten, 10 getötet; der überlebende (Verneinung von `arbeitspreisFall` in der Untergrenze) ist gleichwertig.

## Nicht modelliert

* Der Stand der Technik, die überwiegende Beeinflussbarkeit (§ 5 Abs 1, 3) und die technische
  Untauglichkeit (§ 5 Abs 2) sind Eingaben. Die gerichtliche Feststellung nach § 5 Abs 2 (Außerstreitverfahren,
  § 25) ist nicht modelliert, nur die Bedingung der Unwirtschaftlichkeit nach § 5 Abs 4.
* Ob eine neue Vereinbarung eine Periode vor dem 31. Dezember 2021 noch ändern kann (§ 29 Abs 10 nennt nur die letzten
  Grundsätze). § 29 Abs 7 und 8 (Altfälle) entscheidet `HeizKG.Verhaeltnis`.
* Der Inhalt eines abweichenden Schlüssels nach § 13 Abs 1 Z 3 (`flaechenSchluessel` nimmt ihn als Eingabe). § 9 Abs 1
  und 2 und § 10 Abs 2 sind in
  `HeizKG.Erfassung`, die Begriffe des § 2 in `HeizKG.Begriffe`, § 5 Abs 3 und § 6 Abs 2 und 3 in `HeizKG.Ausstattung`,
  § 15 in `HeizKG.WechselGrundbuch`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 5, 6, 9, 10, 12, 13 HeizKG, OGH RS0125915 | `verbrauchsprozent_im_rahmen`, `trennungsprozent_im_rahmen`, `mehrheit_genuegt_nicht`, `aufteilung_summe_le`, `mehr_verbrauch_nie_billiger`, `trennung_erhaelt_summe`

namespace AustrianLawLean.HeizKG.Aufteilung

open AustrianLawLean.Grundlagen
open AustrianLawLean.HeizKG.Uebergang (inkrafttreten2021 aufteilungsrecht periodenlage periodenSatz Grundsaetze)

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
    „auszustatten“ (nach HeizKG, anderen Vorschriften oder Vertrag) zusammen.

    @key p3/abs1 -/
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

/-- § 5 Abs 4 (seit 5. Juni 2021): Unwirtschaftlichkeit „jedenfalls“, wenn die laufenden Kosten für Betrieb der
    Vorrichtungen und für die Erfassung (zusammen, in Cent) höher sind als die Energiekosten. Vor dem 5. Juni 2021
    hatte § 5 keinen Abs 4 (`none`). Nur diese Bedingung steht im Gesetz; ob das Gericht ohne sie
    Unwirtschaftlichkeit annimmt, bleibt offen. -/
def jedenfallsUnwirtschaftlich (entscheidung : Datum) (laufendeMesskosten energiekosten : Nat) : Option Bool :=
  if Datum.lt entscheidung inkrafttreten2021 then none else some (decide (energiekosten < laufendeMesskosten))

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
    jedenfallsUnwirtschaftlich ⟨2025, 1, 1⟩ 1200000 1000000 = some true ∧
    jedenfallsUnwirtschaftlich ⟨2025, 1, 1⟩ 1000000 1000000 = some false ∧
    jedenfallsUnwirtschaftlich ⟨2021, 6, 4⟩ 1200000 1000000 = none ∧
    jedenfallsUnwirtschaftlich ⟨2021, 6, 5⟩ 1200000 1000000 = some true ∧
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
  einstimmig : Bool
  /-- § 13 Abs 2 Satz 1: Schriftform. -/
  schriftlich : Bool
  /-- § 13 Abs 2 Satz 2: gilt erst für die der Vereinbarung nachfolgende Abrechnungsperiode; hier: die
      betrachtete Periode ist eine nachfolgende. -/
  nachfolgendePeriode : Bool
  deriving DecidableEq, Repr

/-- Der wirksame Prozentsatz zwischen `min` und `max` (beide eingeschlossen). Eine Vereinbarung, die
    nicht einstimmig, nicht schriftlich, nicht für eine nachfolgende Periode oder außerhalb des
    Rahmens ist, gilt nicht, „mangels einer entsprechenden Vereinbarung“ gilt `standard`
    (§ 13 Abs 3).

    @key p13/abs2, p13/abs1/satz1 -/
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
    ist die Rechenlogik, nicht Wortlaut). Bei Versorgung nach § 4 Abs 2 mit Trennung in Arbeits- und Grundpreis
    (`arbeitspreisFall`, § 10 Abs 2) nennt das Gesetz nur die Untergrenze; die Obergrenze ist dann 100. -/
def rahmenVerbrauch : Energieart → Bool → Nat × Nat
  | .heizungWarmwasser, false => (55, 85)
  | .heizungWarmwasser, true => (55, 100)
  | .kaelte, _ => (80, 100)

/-- § 13 Abs 3 Z 2 und 3 HeizKG: Standard des Verbrauchsanteils in vH (Heizung und Warmwasser 70, Kälte 90).

    @key p13/abs3/satz1, p13/abs3/z2-3 -/
def standardVerbrauch : Energieart → Nat
  | .heizungWarmwasser => 70
  | .kaelte => 90

/-- Der für die Abrechnung geltende Verbrauchsanteil in vH (§ 5 Abs 2, § 10, § 13, § 29 Abs 3 und 10). Ein für diese
    Abrechnung wirkender Ausspruch des Gerichts nach § 5 Abs 2 („zur Gänze nach der versorgbaren Nutzfläche“)
    ergibt 0, auch bei Schlüsseln aus der Zeit vor dem 1. Oktober 1992 (§ 29 Abs 6). Sonst entscheidet
    `Uebergang.periodenSatz` je Periode, welcher Satz gilt (alte Grundsätze, neue Fassung oder `none`). Im Fall des
    § 10 Abs 2 (`arbeitspreisFall`) ist der Satz auf den Arbeitspreis anzuwenden (`Erfassung.aufteilungArbeitspreis`),
    nicht auf die gesamten Energiekosten (`aufteilung`).

    @key p29/abs6, p13/abs1/z2 -/
def verbrauchsprozent (art : Energieart) (periodenBeginn periodenEnde : Datum) (ausspruchNachFlaeche arbeitspreisFall : Bool)
    (grundsaetze : Grundsaetze) (v : Option Vereinbarung) : Option Nat :=
  if ausspruchNachFlaeche then some 0
  else periodenSatz periodenBeginn periodenEnde grundsaetze
    (wirksamerProzent (rahmenVerbrauch art arbeitspreisFall).1 (rahmenVerbrauch art arbeitspreisFall).2
      (standardVerbrauch art) v)

/-- Nach dem Ausspruch des Gerichts ist der Verbrauchsanteil null, gleich welche Periode, welche früheren
    Grundsätze und welche Vereinbarung.

    @key p29/abs6 -/
theorem verbrauchsprozent_ausspruch (art : Energieart) (b e : Datum) (a : Bool) (g : Grundsaetze) (v : Option Vereinbarung) :
    verbrauchsprozent art b e true a g v = some 0 := rfl

/-- Der angewendete Verbrauchsanteil liegt bei Perioden unter der geltenden Fassung ohne Ausspruch im Rahmen, egal was
    vereinbart wurde. -/
theorem verbrauchsprozent_im_rahmen (art : Energieart) (b e : Datum) (a : Bool) (g : Grundsaetze) (v : Option Vereinbarung)
    (hb : aufteilungsrecht b e = .geltend) (p : Nat) (h : verbrauchsprozent art b e false a g v = some p) :
    (rahmenVerbrauch art a).1 ≤ p ∧ p ≤ (rahmenVerbrauch art a).2 := by
  simp only [verbrauchsprozent, periodenSatz, hb, Bool.false_eq_true, ↓reduceIte, Option.some.injEq] at h
  subst h
  cases art <;> cases a <;> exact wirksamerProzent_im_rahmen _ _ _ v (by decide) (by decide)

/-- § 9 Abs 3 und § 13 Abs 3 Z 1: der der Heizung zuzuordnende Anteil der gesamten Versorgungskosten
    in vH, wenn weder Messung noch Ermittlung möglich ist: 50 bis 70, mangels Vereinbarung 60; für ältere Perioden
    entscheidet wie beim Verbrauchsanteil `Uebergang.periodenSatz`.

    @key p13/abs1/z1, p13/abs3/z1 -/
def trennungsprozent (periodenBeginn periodenEnde : Datum) (grundsaetze : Grundsaetze) (v : Option Vereinbarung) : Option Nat :=
  periodenSatz periodenBeginn periodenEnde grundsaetze (wirksamerProzent 50 70 60 v)

/-- Die Zuordnung zur Heizung liegt unter der geltenden Fassung immer zwischen 50 und 70 vH. -/
theorem trennungsprozent_im_rahmen (b e : Datum) (g : Grundsaetze) (v : Option Vereinbarung)
    (hb : aufteilungsrecht b e = .geltend) (p : Nat) (h : trennungsprozent b e g v = some p) : 50 ≤ p ∧ p ≤ 70 := by
  simp only [trennungsprozent, periodenSatz, hb, Option.some.injEq] at h
  subst h
  exact wirksamerProzent_im_rahmen 50 70 60 v (by decide) (by decide)

/-- Beispiele für alle Ausgänge (Periode 2025): 80 vH vereinbart (einstimmig, schriftlich, nächste
    Periode) für Heizung gilt; 90 vH (über 85) nicht, dann 70; nicht einstimmig, nicht schriftlich oder für die
    laufende Periode nicht; bei Arbeitspreisen (§ 10 Abs 2) sind 90 zulässig; Kälte 90 ohne Vereinbarung; 60 vH
    bei Kälte (unter 80) nicht. Ein Ausspruch ergibt 0; eine Periode vor dem 5. Juni 2021 die letzten
    Grundsätze; eine offene Periode nur ein gleiches Ergebnis. Trennung: 55 vH vereinbart gilt, 75 nicht. -/
theorem vereinbarung_beispiele :
    let u : Grundsaetze := ⟨none, none, none⟩
    let p (art : Energieart) (ausspruch arbeit : Bool) (v : Option Vereinbarung) : Option Nat :=
      verbrauchsprozent art ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ausspruch arbeit u v
    p .heizungWarmwasser false false (some ⟨80, true, true, true⟩) = some 80 ∧
    p .heizungWarmwasser false false (some ⟨90, true, true, true⟩) = some 70 ∧
    p .heizungWarmwasser false true (some ⟨90, true, true, true⟩) = some 90 ∧
    p .heizungWarmwasser false false (some ⟨80, false, true, true⟩) = some 70 ∧
    p .heizungWarmwasser false false (some ⟨80, true, false, true⟩) = some 70 ∧
    p .heizungWarmwasser false false (some ⟨80, true, true, false⟩) = some 70 ∧
    p .kaelte false false none = some 90 ∧
    p .kaelte false false (some ⟨60, true, true, true⟩) = some 90 ∧
    p .heizungWarmwasser true false (some ⟨80, true, true, true⟩) = some 0 ∧
    verbrauchsprozent .heizungWarmwasser ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ false false ⟨some 65, none, none⟩ none = some 65 ∧
    verbrauchsprozent .heizungWarmwasser ⟨2021, 12, 31⟩ ⟨2022, 12, 30⟩ false false ⟨some 65, none, none⟩ none = some 70 ∧
    verbrauchsprozent .heizungWarmwasser ⟨2021, 12, 30⟩ ⟨2022, 12, 29⟩ false false ⟨some 65, none, none⟩ none = none ∧
    verbrauchsprozent .heizungWarmwasser ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ false false u none = none ∧
    trennungsprozent ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ u (some ⟨55, true, true, true⟩) = some 55 ∧
    trennungsprozent ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ u (some ⟨75, true, true, true⟩) = some 60 ∧
    trennungsprozent ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ ⟨some 55, none, none⟩ none = some 60 ∧
    trennungsprozent ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ ⟨some 55, none, none⟩ none = some 55 := by
  decide

/-- Die Grenzen des § 10 Abs 1 und 2. -/
theorem rahmen_beispiele :
    rahmenVerbrauch .heizungWarmwasser false = (55, 85) ∧ rahmenVerbrauch .heizungWarmwasser true = (55, 100) ∧
    rahmenVerbrauch .kaelte false = (80, 100) ∧ rahmenVerbrauch .kaelte true = (80, 100) := by decide

/-- Eine Mehrheit, auch eine überwältigende, genügt für eine Änderung des Verbrauchsanteils nicht:
    ohne Einstimmigkeit gilt unter der geltenden Fassung der Standard, welcher Prozentsatz auch beschlossen wurde (§ 13 Abs 1
    verlangt „einstimmig“). -/
theorem mehrheit_genuegt_nicht (art : Energieart) (p : Nat) (s n a : Bool) :
    verbrauchsprozent art ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false a ⟨none, none, none⟩ (some ⟨p, false, s, n⟩)
      = some (standardVerbrauch art) := by
  have : aufteilungsrecht ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ = .geltend := by decide
  cases art <;> cases a <;> simp [verbrauchsprozent, periodenSatz, this, wirksamerProzent, standardVerbrauch]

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

/-- § 13 Abs 1 Z 3 und Abs 2: Der nicht verbrauchsabhängige Anteil wird nach den versorgbaren Nutzflächen aufgeteilt
    (§ 12), außer Abnehmer und Abgeber haben einstimmig, schriftlich und für eine nachfolgende Periode einen
    abweichenden Schlüssel festgelegt. Der Inhalt des Schlüssels ist frei (Eingabe).

    @key p13/abs1/z3 -/
def flaechenSchluessel (versorgbar vereinbart : List Nat) (einstimmig schriftlich nachfolgendePeriode : Bool) : List Nat :=
  if einstimmig && schriftlich && nachfolgendePeriode then vereinbart else versorgbar

/-- Ohne Einstimmigkeit, ohne Schriftform oder für die laufende Periode bleibt es bei den Nutzflächen. -/
theorem schluessel_beispiele :
    flaechenSchluessel [50, 70] [60, 60] true true true = [60, 60] ∧
    flaechenSchluessel [50, 70] [60, 60] false true true = [50, 70] ∧
    flaechenSchluessel [50, 70] [60, 60] true false true = [50, 70] ∧
    flaechenSchluessel [50, 70] [60, 60] true true false = [50, 70] := by
  decide

/-- § 10 Abs 1: der nach Verbrauchsanteilen aufzuteilende Topf (`verbrauchsProzent` vH der
    Energiekosten). -/
def verbrauchsTopf (k : Kosten) (verbrauchsProzent : Nat) : Nat := teilProzent k.energie verbrauchsProzent

/-- § 10 Abs 1 und § 12: der nach der versorgbaren Nutzfläche aufzuteilende Topf: der Rest der
    Energiekosten und die sonstigen Kosten des Betriebes.

    @key p12 -/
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

/-- Der Anteil einer Wohnung mit 50 von 260 m² und 100 von 1 000 Verbrauchseinheiten. -/
theorem objektanteil_beispiel : objektAnteil ⟨100000, 26000⟩ 70 100 1000 50 260 = 17769 := by decide

/-- Der Standard 70/30 (§ 13 Abs 3 Z 2) liegt im Rahmen des § 10 Abs 1; ebenso 90 vH bei Kälte. -/
theorem standard_im_rahmen (a : Bool) :
    (rahmenVerbrauch .heizungWarmwasser a).1 ≤ standardVerbrauch .heizungWarmwasser ∧
    standardVerbrauch .heizungWarmwasser ≤ (rahmenVerbrauch .heizungWarmwasser a).2 ∧
    (rahmenVerbrauch .kaelte a).1 ≤ standardVerbrauch .kaelte ∧
    standardVerbrauch .kaelte ≤ (rahmenVerbrauch .kaelte a).2 := by
  cases a <;> decide

end AustrianLawLean.HeizKG.Aufteilung
