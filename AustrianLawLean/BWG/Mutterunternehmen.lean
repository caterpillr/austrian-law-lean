import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Drittlandsgruppen und Finanzholdinggesellschaften (§§ 5a, 7b BWG)

Fassung: RIS, Bankwesengesetz (BWG), Gesetzesnummer `10004827`, geltende Fassung am 1. Jänner 2027, CC BY 4.0.
§ 5a (`NOR40249818`), § 7b (`NOR40281345`).

Zitate:
* **§ 5a Abs 4:** „Die Abs. 1 bis 3 sind nicht anzuwenden, wenn die gesamte Bilanzsumme der Drittlandsgruppe innerhalb der
  Europäischen Union unter 40 Milliarden Euro liegt.“
* **§ 7b Abs 13:** „Die FMA als konsolidierende Aufsichtsbehörde hat bei Abweisung eines Antrags […] den abweisenden Bescheid
  samt Begründung zuzustellen. […] In jedem Fall hat die FMA […] innerhalb von sechs Monaten nach Eingang des Antrags gemäß
  Abs. 2 […] zu entscheiden und die Entscheidung der Antragstellerin zuzustellen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Zeitliche Geltung:** § 7b in dieser Fassung seit 30. Oktober 2026 (BGBl. I Nr. 93/2026). Nach dem Übergangsrecht zu § 5a
mussten Drittlandsgruppen mit 40 Milliarden Euro oder mehr am 27. Juni 2019 bis 30. Dezember 2023 ein (oder zwei)
zwischengeschaltete EU-Mutterunternehmen haben; nach dem Übergangsrecht zu § 7b war der Antrag bestehender
Finanzholdinggesellschaften bis 28. Juni 2021 zu stellen.

## Rechtsprechung

Abgefragt: Justiz, VwGH und VfGH „BWG §5a“ und „BWG §7b“, alle ohne Treffer.

**Annahmen:** Die Verfahrensfristen nach § 7b Abs 13 sind Behördenfristen; fällt ihr Ende auf ein Wochenende oder einen
Feiertag, ist offen, ob sie sich verschieben (`Fristende.rechtzeitigMitOderOhneVerschiebung`). Die vier Monate zählen ab Eingang,
oder ab Erhalt der vollständigen Angaben, wenn der Antrag unvollständig war.

## Nicht modelliert

* @nicht-modelliert p5a/abs5: Meldungen der FMA an die EBA.
* @nicht-modelliert p7b/abs1a: Jährliche Überprüfung der Mutterunternehmen durch die FMA.
* @nicht-modelliert p7b/abs1b: Zusammenarbeit der Aufsichtsbehörden.
* @nicht-modelliert p7b/abs1c: Liste im Internet.
* @nicht-modelliert p7b/abs3: Beilagen zum Antrag samt Verordnungsermächtigung.
* @nicht-modelliert p7b/abs4: Abstimmung bei Parallelverfahren.
* @nicht-modelliert p7b/abs7: Laufende Überwachung und Auskunftspflicht gegenüber der Aufsicht.
* @nicht-modelliert p7b/abs9: Abstimmung mit der Behörde des Sitzstaates.
* @nicht-modelliert p7b/abs10: Abstimmung bei Sitz in Österreich und Wirksamkeit gemeinsamer Entscheidungen.
* @nicht-modelliert p7b/abs11: Verweisung an die EBA bei Uneinigkeit.
* @nicht-modelliert p7b/abs12: Zustimmung des Koordinators, Verweisung an EBA oder EIOPA.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5a, 7b BWG: zwischengeschaltetes EU-Mutterunternehmen bei Drittlandsgruppen, Konzession und Befreiung für Finanzholdinggesellschaften, Entscheidungsfristen | `bwg_mutterunternehmen_schwelle`, `bwg_mutterunternehmen_zwei`, `bwg_holding_konzession`, `bwg_holding_frist`

namespace AustrianLawLean.BWG.Mutterunternehmen

open Grundlagen Grundlagen.Wertung

/-! ## Drittlandsgruppen (§ 5a) -/

/-- § 5a Abs 4: Anwendbar ab 40 Milliarden Euro Gesamtbilanzsumme in der EU (CRR-Institute, auch Wertpapierfirmen, Abs 6, plus
    konzessionierte Zweigstellen); `bilanzsummeEuroInEu` ist diese Summe. * @key p5a/abs4
    * @key p5a/abs6 -/
def mutterunternehmensRegelAnwendbar (drittlandsgruppe weiteresEuCrrInstitut : Bool) (bilanzsummeEuroInEu : Nat) : Bool :=
  drittlandsgruppe && weiteresEuCrrInstitut && decide (40000000000 ≤ bilanzsummeEuroInEu)

/-- § 5a Abs 2 Z 1, 2: Darf die FMA zwei zwischengeschaltete Mutterunternehmen zulassen? Nur nach ihrer Feststellung eines der
    Gründe. * @key p5a/abs2 -/
def zweiMutterunternehmenZulaessig (trennungspflichtDesDrittlandsUnvereinbar abwicklungsfaehigkeitGeschwaecht
    vonFmaFestgestellt : Bool) : Bool :=
  (trennungspflichtDesDrittlandsUnvereinbar || abwicklungsfaehigkeitGeschwaecht) && vonFmaFestgestellt

/-- Wie die CRR-Institute der Gruppe in der EU angeordnet sind. -/
inductive Aufstellung where
  /-- Antragsteller und andere haben dasselbe zwischengeschaltete EU-Mutterunternehmen. -/
  | gemeinsamesMutterunternehmen
  /-- Der Antragsteller ist selbst das zwischengeschaltete EU-Mutterunternehmen. -/
  | antragstellerIstMutter
  /-- Zwei zwischengeschaltete EU-Mutterunternehmen. -/
  | zweiMutterunternehmen
  /-- Keines davon. -/
  | andere
  deriving DecidableEq, Repr

/-- § 5a Abs 1, 2: Steht § 5a der Konzession entgegen? `ja`: erfüllt; `nein`: nicht erfüllt; bei zwei Mutterunternehmen „kann“
    die FMA erteilen (`offen`), wenn die Voraussetzungen festgestellt sind. * @key p5a/abs1
    * @key p5a/abs2 -/
def voraussetzungErfuellt (anwendbar : Bool) (a : Aufstellung) (zweiZulaessig : Bool) : Wertung :=
  if !anwendbar then .ja
  else match a with
    | .gemeinsamesMutterunternehmen => .ja
    | .antragstellerIstMutter => .ja
    | .zweiMutterunternehmen => if zweiZulaessig then .offen else .nein
    | .andere => .nein

/-- Die Art des Rechtsträgers, der als zwischengeschaltetes Mutterunternehmen dienen soll. -/
inductive Mutterart where
  /-- CRR-Kreditinstitut. -/
  | crrKreditinstitut
  /-- Nach § 7b oder Art 21a RL konzessionierte (gemischte) Finanzholdinggesellschaft. -/
  | holdingKonzessioniert
  /-- CRR-Wertpapierfirma nach § 2 Z 3 BaSAG. -/
  | crrWertpapierfirma
  /-- Etwas anderes. -/
  | andere
  deriving DecidableEq, Repr

/-- § 5a Abs 3: Gilt der Rechtsträger als zwischengeschaltetes EU-Mutterunternehmen? Die Wertpapierfirma nur, wenn keines der
    CRR-Institute der Gruppe ein CRR-Kreditinstitut ist, oder als **zweites** Mutterunternehmen für Anlagetätigkeiten nach Abs 2
    Z 1. * @key p5a/abs3 -/
def giltAlsMutterunternehmen (art : Mutterart) (keinCrrKreditinstitutInGruppe zweitesFuerAnlagetaetigkeitNoetig : Bool) : Bool :=
  match art with
  | .crrKreditinstitut => true
  | .holdingKonzessioniert => true
  | .crrWertpapierfirma => keinCrrKreditinstitutInGruppe || zweitesFuerAnlagetaetigkeitNoetig
  | .andere => false

/-- **40 Milliarden:** Bei genau 40 Milliarden gilt die Regel, darunter nicht. -/
theorem bwg_mutterunternehmen_schwelle :
    mutterunternehmensRegelAnwendbar true true 40000000000 = true ∧
    mutterunternehmensRegelAnwendbar true true 39999999999 = false ∧
    mutterunternehmensRegelAnwendbar true false 50000000000 = false ∧
    mutterunternehmensRegelAnwendbar false true 50000000000 = false ∧
    voraussetzungErfuellt true .gemeinsamesMutterunternehmen false = .ja ∧
    voraussetzungErfuellt true .antragstellerIstMutter false = .ja ∧ voraussetzungErfuellt true .andere false = .nein ∧
    voraussetzungErfuellt false .andere false = .ja := by
  decide

/-- **Zwei Mutterunternehmen:** nur nach Feststellung der FMA und dann im Ermessen; eine Wertpapierfirma als Mutter nur
    ausnahmsweise. -/
theorem bwg_mutterunternehmen_zwei :
    zweiMutterunternehmenZulaessig true false true = true ∧ zweiMutterunternehmenZulaessig false true true = true ∧
    zweiMutterunternehmenZulaessig true true false = false ∧ zweiMutterunternehmenZulaessig false false true = false ∧
    voraussetzungErfuellt true .zweiMutterunternehmen true = .offen ∧
    voraussetzungErfuellt true .zweiMutterunternehmen false = .nein ∧
    giltAlsMutterunternehmen .crrWertpapierfirma false false = false ∧
    giltAlsMutterunternehmen .crrWertpapierfirma true false = true ∧
    giltAlsMutterunternehmen .crrKreditinstitut false false = true ∧ giltAlsMutterunternehmen .andere true true = false := by
  decide

/-! ## Finanzholdinggesellschaften (§ 7b) -/

/-- Welche Finanzholdinggesellschaft. -/
inductive Holding where
  /-- Mutter- oder EU-Mutter-(gemischte-)Finanzholdinggesellschaft. -/
  | mutter
  /-- Andere (gemischte) Finanzholdinggesellschaft mit Sitz im Inland. -/
  | andereImInland
  /-- Andere im Ausland. -/
  | andereAusland
  deriving DecidableEq, Repr

/-- § 7b Abs 1: Braucht die Gesellschaft eine Konzession? Nicht, soweit die Behörde sie befreit hat (`befreit`, nach Abs 6 oder
    Art 21a Abs 4 RL); dass die Voraussetzungen erfüllt sind, genügt allein nicht. Andere im Inland nur bei Teilkonsolidierung oder wenn sie nach Abs 6 Z 4 verantwortlich benannt werden sollen.
    Entfallen die Befreiungsvoraussetzungen, ist die Konzession zu beantragen. * @key p7b/abs1 -/
def konzessionsbeduerftig (h : Holding) (befreit teilkonsolidierung alsVerantwortlicheBenannt : Bool) : Bool :=
  match h with
  | .mutter => !befreit
  | .andereImInland => (teilkonsolidierung && !befreit) || alsVerantwortlicheBenannt
  | .andereAusland => false

/-- § 7b Abs 2: Wohin ist der Antrag zu richten? `fmaKonsolidierendeAufsicht`: Ist die FMA die konsolidierende Behörde? Sonst
    geht er zeitgleich auch an die FMA. * @key p7b/abs2 -/
def antragAuchAnFma (fmaKonsolidierendeAufsicht : Bool) : Bool := !fmaKonsolidierendeAufsicht

/-- Die Merkmale der Konzession nach Abs 5. -/
structure Konzessionsmerkmale where
  /-- Z 1: FMA ist konsolidierende Aufsichtsbehörde. -/
  fmaKonsolidierendeAufsicht : Bool
  /-- Z 2: mindestens zwei Geschäftsleiter. -/
  geschaeftsleiter : Nat
  /-- Z 3: Vereinbarungen und Aufgabenverteilung angemessen und geeignet (lit a bis c). -/
  vereinbarungenAngemessen : Wertung
  /-- Z 4: Aufbau beeinträchtigt die Aufsicht nicht. -/
  aufbauUnschaedlich : Wertung
  /-- Z 5: Anforderungen des § 20b Abs 1. -/
  paragraph20b : Wertung
  /-- Z 6: Geschäftsleiter erfüllen § 30 Abs 7a. -/
  paragraph30 : Wertung
  deriving Repr

/-- § 7b Abs 5: Muss die FMA die Konzession erteilen? * @key p7b/abs5/satz1
    * @key p7b/abs5/z1
    * @key p7b/abs5/z2
    * @key p7b/abs5/z3
    * @key p7b/abs5/z4
    * @key p7b/abs5/z5
    * @key p7b/abs5/z6 -/
def konzessionZuErteilen (m : Konzessionsmerkmale) : Wertung :=
  (Wertung.ofBool (m.fmaKonsolidierendeAufsicht && decide (2 ≤ m.geschaeftsleiter))).und
    (m.vereinbarungenAngemessen.und (m.aufbauUnschaedlich.und (m.paragraph20b.und m.paragraph30)))

/-- Die sechs Voraussetzungen der Befreiung nach Abs 6. -/
structure Befreiungsmerkmale where
  /-- Z 1: FMA ist konsolidierende Aufsichtsbehörde. -/
  fmaKonsolidierendeAufsicht : Bool
  /-- Z 2: Haupttätigkeit ist der Erwerb von Beteiligungen an Tochterunternehmen. -/
  haupttaetigkeitBeteiligungen : Bool
  /-- Z 3: nicht als Abwicklungseinheit benannt. -/
  keineAbwicklungseinheit : Bool
  /-- Z 4: Tochterinstitut oder Tochterholding verantwortlich benannt und ausgestattet. -/
  verantwortlicherBenannt : Bool
  /-- Z 5: keine Beteiligung an Entscheidungen mit Gruppenwirkung. -/
  keineMitwirkungAnEntscheidungen : Bool
  /-- Z 6: kein Hindernis für die konsolidierte Aufsicht. -/
  keinAufsichtshindernis : Bool
  deriving DecidableEq, Repr

/-- § 7b Abs 6: Muss die FMA befreien? Alle sechs Voraussetzungen. * @key p7b/abs6 -/
def befreiungZuErteilen (m : Befreiungsmerkmale) : Bool :=
  m.fmaKonsolidierendeAufsicht && m.haupttaetigkeitBeteiligungen && m.keineAbwicklungseinheit && m.verantwortlicherBenannt &&
  m.keineMitwirkungAnEntscheidungen && m.keinAufsichtshindernis

/-- § 7b Abs 6a: **Kann** die FMA eine befreite Gesellschaft aus dem Konsolidierungskreis ausnehmen? Möglich nur, wenn alle vier
    Voraussetzungen erfüllt sind; die Entscheidung ist Ermessen. * @key p7b/abs6a -/
def ausnahmeAusKonsolidierungskreisMoeglich (befreit fmaKonsolidierendeAufsicht aufsichtNichtBeeintraechtigt
    keineAnderenBeteiligungen keineErheblicheVerschuldungUndFremdrisiken : Bool) : Bool :=
  befreit && fmaKonsolidierendeAufsicht && aufsichtNichtBeeintraechtigt && keineAnderenBeteiligungen &&
  keineErheblicheVerschuldungUndFremdrisiken

/-- § 7b Abs 8: Welche Maßnahmen sind anzuwenden, wenn die Voraussetzungen des Abs 5 nicht oder nicht mehr erfüllt sind?
    * @key p7b/abs8 -/
def massnahmenAnzuwenden (voraussetzungenDesAbs5 : Wertung) : Wertung := voraussetzungenDesAbs5.nicht

/-- **Holding:** Mutter-Holdings brauchen die Konzession, solange sie nicht befreit sind; alle Merkmale für Erteilung und
    Befreiung; bei verletzten Merkmalen sind Maßnahmen anzuwenden. -/
theorem bwg_holding_konzession :
    konzessionsbeduerftig .mutter false false false = true ∧ konzessionsbeduerftig .mutter true false false = false ∧
    konzessionsbeduerftig .andereImInland false true false = true ∧
    konzessionsbeduerftig .andereImInland false false false = false ∧
    konzessionsbeduerftig .andereImInland true false true = true ∧ antragAuchAnFma false = true ∧
    konzessionZuErteilen ⟨true, 2, .ja, .ja, .ja, .ja⟩ = .ja ∧ konzessionZuErteilen ⟨true, 1, .ja, .ja, .ja, .ja⟩ = .nein ∧
    konzessionZuErteilen ⟨true, 2, .offen, .ja, .ja, .ja⟩ = .offen ∧
    befreiungZuErteilen ⟨true, true, true, true, true, true⟩ = true ∧
    befreiungZuErteilen ⟨true, true, true, true, false, true⟩ = false ∧
    ausnahmeAusKonsolidierungskreisMoeglich true true true true false = false ∧
    massnahmenAnzuwenden .nein = .ja ∧ massnahmenAnzuwenden .ja = .nein := by
  decide

/-- **Jedes Merkmal zählt:** Fehlt eines der Konzessionsmerkmale, wird nicht erteilt; für die Ausnahme aus dem
    Konsolidierungskreis braucht es alle; eine konzessionierte Holding gilt als Mutterunternehmen. -/
theorem bwg_holding_je_merkmal :
    giltAlsMutterunternehmen .holdingKonzessioniert false false = true ∧ konzessionsbeduerftig .andereAusland false true true = false ∧
    konzessionZuErteilen ⟨true, 2, .ja, .nein, .ja, .ja⟩ = .nein ∧ konzessionZuErteilen ⟨true, 2, .ja, .ja, .nein, .ja⟩ = .nein ∧
    konzessionZuErteilen ⟨true, 2, .ja, .ja, .ja, .nein⟩ = .nein ∧ konzessionZuErteilen ⟨false, 2, .ja, .ja, .ja, .ja⟩ = .nein ∧
    ausnahmeAusKonsolidierungskreisMoeglich true true true true true = true ∧
    ausnahmeAusKonsolidierungskreisMoeglich false true true true true = false ∧
    ausnahmeAusKonsolidierungskreisMoeglich true false true true true = false ∧
    ausnahmeAusKonsolidierungskreisMoeglich true true false true true = false ∧
    ausnahmeAusKonsolidierungskreisMoeglich true true true false true = false := by
  decide

/-! ## Entscheidungsfristen (§ 7b Abs 13) -/

/-- § 7b Abs 13 Satz 1: War der abweisende Bescheid rechtzeitig zugestellt? `fristbeginn`: Eingang des Antrags, oder bei
    unvollständigem Antrag Erhalt der vollständigen Angaben. Eine Zustellung davor ergibt `offen`. * @key p7b/abs13 -/
def abweisungRechtzeitig (fristbeginn zugestellt : Datum) : Wertung :=
  if Datum.lt zugestellt fristbeginn then .offen else Fristende.rechtzeitigMitOderOhneVerschiebung (fristbeginn.plusMonate 4) zugestellt

/-- § 7b Abs 13 Satz 3: War die Entscheidung (Erteilung oder Abweisung) rechtzeitig zugestellt? Sechs Monate ab Eingang des
    Antrags, ohne Rücksicht auf die Vollständigkeit; der Satz nennt nur den Antrag auf Konzession, nicht den auf Befreiung. * @key p7b/abs13 -/
def entscheidungRechtzeitig (antragEingang zugestellt : Datum) : Wertung :=
  if Datum.lt zugestellt antragEingang then .offen else Fristende.rechtzeitigMitOderOhneVerschiebung (antragEingang.plusMonate 6) zugestellt

/-- **Vier und sechs Monate:** Die sechs Monate zählen ab Eingang des Antrags; am Werktag nach Fristende zu spät. -/
theorem bwg_holding_frist :
    abweisungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 6, 1⟩ = .ja ∧ abweisungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 6, 2⟩ = .nein ∧
    entscheidungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 7, 30⟩ = .ja ∧
    entscheidungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 8, 3⟩ = .nein ∧
    abweisungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ = .offen ∧
    entscheidungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 1, 31⟩ = .offen ∧
    abweisungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = .ja ∧ entscheidungRechtzeitig ⟨2027, 2, 1⟩ ⟨2027, 2, 1⟩ = .ja := by
  decide

/-! ## Schlüsselfunktionen (§ 7b Abs 14) -/

/-- § 7b Abs 14: Gelten für die konzessionierte oder zugelassene Holding in Österreich die Bestimmungen über die Inhaber von
    Schlüsselfunktionen (§ 5 Abs 4, § 39 Abs 5 bis 6, § 39f, § 42, § 73 Abs 1b)? * @key p7b/abs14 -/
def schluesselfunktionsRegelnAnwendbar (inOesterreichNiedergelassen konzessioniertOderZugelassen : Bool) : Bool :=
  inOesterreichNiedergelassen && konzessioniertOderZugelassen

/-- **Schlüsselfunktionen:** nur für österreichische konzessionierte Holdings. -/
theorem bwg_holding_schluesselfunktionen :
    schluesselfunktionsRegelnAnwendbar true true = true ∧ schluesselfunktionsRegelnAnwendbar true false = false ∧
    schluesselfunktionsRegelnAnwendbar false true = false := by
  decide

end AustrianLawLean.BWG.Mutterunternehmen
