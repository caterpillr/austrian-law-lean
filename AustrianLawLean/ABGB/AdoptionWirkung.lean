import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.ABGB.Name
import AustrianLawLean.ABGB.Erbrecht

/-!
# Wirkungen der Annahme an Kindesstatt: Familie, Unterhalt, Erbrecht, Name (§§ 197 bis 199 ABGB, § 157 Abs 2)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. ABGB § 197 (`NOR40154952`), § 198
(`NOR40146810`), § 199 (`NOR40172811`), § 157 (`NOR40146752`). Mit `--datum 2028-01-01` abgefragt: dieselben Dokumentnummern, keine bekannte künftige
Fassung.

Zitate:
* **§ 197 Abs 1 ABGB:** „Zwischen dem Annehmenden und dessen Nachkommen einerseits und dem Wahlkind und
  dessen im Zeitpunkt des Wirksamwerdens der Annahme minderjährigen Nachkommen andererseits entstehen mit
  diesem Zeitpunkt die gleichen Rechte, wie sie durch die Abstammung begründet werden.“
* **§ 197 Abs 2 ABGB:** „Wird das Wahlkind durch Ehegatten als Wahleltern angenommen, so erlöschen mit
  den in § 198 bestimmten Ausnahmen die nicht bloß in der Verwandtschaft an sich (§ 40) bestehenden
  familienrechtlichen Beziehungen zwischen den leiblichen Eltern und deren Verwandten einerseits und dem
  Wahlkind und dessen im Zeitpunkt des Wirksamwerdens der Annahme minderjährigen Nachkommen andererseits
  mit diesem Zeitpunkt.“
* **§ 197 Abs 3 ABGB:** „Wird das Wahlkind nur durch einen Wahlvater (eine Wahlmutter) angenommen, so
  erlöschen die familienrechtlichen Beziehungen nach Maßgabe des Abs. 2 zum leiblichen Vater (zur
  leiblichen Mutter) und zu dessen (deren) Verwandten. Dem nicht verdrängten leiblichen Elternteil
  gegenüber hat das Gericht das Erlöschen auszusprechen, wenn dieser dem zustimmt. Das Erlöschen wirkt
  vom Zeitpunkt der Abgabe der Zustimmungserklärung an, frühestens jedoch vom Zeitpunkt des Wirksamwerdens
  der Annahme an.“
* **§ 197 Abs 4 ABGB:** „Nimmt ein Ehegatte, ein eingetragener Partner oder ein Lebensgefährte das Kind
  seines Ehegatten, eingetragenen Partners oder Lebensgefährten an, so erlöschen die familienrechtlichen
  Beziehungen nach Maßgabe des Abs. 2 lediglich zum anderen Elternteil und zu dessen Verwandten.“
* **§ 198 ABGB:** „(1) Die im Familienrecht begründeten Pflichten der leiblichen Eltern und deren
  Verwandten zur Leistung des Unterhaltes und der Ausstattung gegenüber dem Wahlkind und dessen im
  Zeitpunkt des Wirksamwerdens der Annahme minderjährigen Nachkommen bleiben aufrecht. (2) Das gleiche
  gilt für die Unterhaltspflicht des Wahlkindes gegenüber den leiblichen Eltern, sofern diese ihre
  Unterhaltspflicht gegenüber dem noch nicht vierzehn Jahre alten Kinde vor dessen Annahme an Kindesstatt
  nicht gröblich vernachlässigt haben. (3) Die nach den Abs. 1 und 2 aufrecht bleibenden Pflichten stehen
  jedoch den durch die Annahme begründeten gleichen Pflichten im Range nach.“
* **§ 199 ABGB:** „(1) Die im Erbrecht begründeten Rechte zwischen den leiblichen Eltern und deren
  Verwandten einerseits und dem Wahlkind und dessen im Zeitpunkt des Wirksamwerdens der Annahme
  minderjährigen Nachkommen andererseits bleiben aufrecht. (2) Bei der gesetzlichen Erbfolge in das
  Vermögen des Wahlkindes in der zweiten Linie gehen die Wahleltern und deren Nachkommen einerseits den
  leiblichen Eltern und deren Nachkommen andererseits vor. (3) Ist das Wahlkind nur durch eine Person
  angenommen worden und sind sowohl diese Person oder deren Nachkommen als auch der nicht verdrängte
  leibliche Elternteil oder dessen Nachkommen vorhanden, so fällt die Verlassenschaft – ungeachtet eines
  allfälligen Erlöschens der familienrechtlichen Beziehungen nach § 197 Abs. 3 zweiter Satz – je zur
  Hälfte auf den Stamm der annehmenden Person und des nicht verdrängten leiblichen Elternteils.“
* **§ 157 Abs 2 ABGB:** „Ändert sich der Familienname der Eltern oder eines Elternteils oder heiraten die
  Eltern einander, so kann der Familienname des Kindes erneut bestimmt werden. Das Gleiche gilt bei
  Änderungen in der Person eines Elternteils, etwa bei einer Annahme an Kindesstatt oder bei einer
  Begründung oder Änderung der Abstammung des Kindes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "ABGB §199" --gericht Justiz` und `"ABGB §195"`. Die beiden Treffer zu § 199
(RS0049012, RS0049007) betreffen die Bestellung eines Vormunds nach früherer Rechtslage (§§ 198 Abs 2, 199
aF) und passen nicht zur heutigen Bestimmung. Keine Rechtsprechung zu den Wirkungen der Annahme gefunden;
das Modell setzt den Wortlaut um.

## Befunde

* **Wahlkind erbt von beiden Seiten (`wahlkind_erbt_nach_beiden`):** Das Wahlkind ist gesetzlicher Erbe
  der Wahleltern (§ 197 Abs 1: gleiche Rechte wie durch Abstammung) und bleibt gesetzlicher Erbe der
  leiblichen Eltern (§ 199 Abs 1). Im Modell erscheint es in der ersten Linie beider Verlassenschaften als
  gewöhnlicher Stamm (`Erbrecht.Stamm.lebend`): Es teilt mit einem leiblichen Geschwister jeweils zur Hälfte.
* **Wahleltern gehen den leiblichen Eltern vor (`wahlstamm_geht_vor`, `ehegatten_wahleltern_vor`):** In
  der zweiten Linie des Wahlkindes erben die Wahleltern, nur sie, solange sie oder ihre Nachkommen da sind
  (§ 199 Abs 2). Das Modell liest den Vorrang gegenüber dem verdrängten leiblichen Elternteil ebenso.
* **Hälfte-Hälfte bei Einzelannahme (`einzeln_haelfte_haelfte`):** Nimmt nur eine Person an und lebt auch
  der nicht verdrängte leibliche Elternteil, erben beide Stämme je zur Hälfte (§ 199 Abs 3), der verdrängte
  leibliche Elternteil erbt dann nichts.
* **Stiefkind (`stief_laesst_partner_bestehen`):** Bei der Annahme des Kindes des Ehegatten oder Partners
  erlöschen die familienrechtlichen Beziehungen nur zum anderen Elternteil (§ 197 Abs 4); der Ehegatte oder
  Partner bleibt Elternteil.
* **Einzelannahme verdrängt nur den gleichgeschlechtlichen Elternteil
  (`einzelperson_verdraengt_nur_gleichgeschlechtlichen`):** Der andere erlischt nur mit seiner Zustimmung
  (§ 197 Abs 3 Satz 2), wirkt aber nie vor dem Wirksamwerden der Annahme (`erloeschen_nie_vor_wirksamwerden`).
* **Rang des Unterhalts (`leibliche_unterhaltspflicht_nachrangig`):** Die Unterhaltspflicht der leiblichen
  Eltern bleibt aufrecht, steht aber im Rang hinter der der Wahleltern (§ 198 Abs 3). Die Pflicht des
  Wahlkindes gegenüber den leiblichen Eltern entfällt bei gröblicher Vernachlässigung vor dem 14.
  Lebensjahr (§ 198 Abs 2).
* **Name (`annahme_eroeffnet_namensbestimmung`):** Eine Annahme ist ein Anlass, den Familiennamen des
  Kindes erneut zu bestimmen (§ 157 Abs 2); einen eigenen Namensparagraphen kennen die §§ 191 ff nicht.

**Annahmen:** (1) Die zweite Linie wird als `Erbrecht.ElternPaar` dargestellt; bei der Einzelannahme sind
die Seiten die annehmende Person und der nicht verdrängte leibliche Elternteil, sonst die Wahleltern und
die leiblichen Eltern. (2) Ist bei der Einzelannahme der Stamm der annehmenden Person da, aber der nicht
verdrängte leibliche Elternteil nicht, so geht die annehmende Person dem verdrängten leiblichen Elternteil
vor (§ 199 Abs 2); das ist eine Lesart, der Wortlaut des Abs 3 nennt nur den Fall, dass beide vorhanden
sind. (3) Fehlt der Stamm der annehmenden Person, erben der nicht verdrängte und der verdrängte leibliche
Elternteil nach den allgemeinen Regeln (§ 199 Abs 1, § 736 ABGB).

## Nicht modelliert

* Verwandte der Eltern (Geschwister, Großeltern) außerhalb der Nachkommen in der zweiten Linie, die dritte
  und vierte Linie (§ 199 Abs 2 spricht nur von der zweiten Linie), Ehegatten- und Pflichtteilsrecht des
  Wahlkindes. Die Quoten rechnet `Erbrecht.gesetzlicheErbfolge`.
* Die Höhe des Unterhalts (siehe `Unterhalt.lean`), die Ausstattung (§ 198 Abs 1), der Rang unter mehreren
  Verpflichteten genauer und die Verteilung unter Wahleltern und Wahlgeschwistern.
* Die Wirkungen für Nachkommen des Wahlkindes sind nur durch die Altersgrenze `nachkommeErfasst`
  (minderjährig im Zeitpunkt des Wirksamwerdens) abgebildet.
* Staatsbürgerschaft, Obsorge, Pflegschaft und Namensführung im Einzelnen (`Name.kindName` ist nutzbar).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ABGB.AdoptionWirkung

open AustrianLawLean.Grundlagen
open AustrianLawLean.ABGB.Erbrecht

/-! ## Familienrechtliche Beziehungen (§ 197) -/

/-- Ein leiblicher Elternteil. -/
inductive Elternteil where
  | mutter
  | vater
  deriving DecidableEq, Repr

/-- Art der Annahme für die Wirkung auf die leiblichen Eltern. -/
inductive Annahmeart where
  /-- Annahme durch Ehegatten als Wahleltern (§ 197 Abs 2). -/
  | ehegattenGemeinsam
  /-- Annahme nur durch einen Wahlvater (§ 197 Abs 3). Der Parameter sagt, ob das Gericht gegenüber der
      leiblichen Mutter (dem nicht verdrängten Elternteil) das Erlöschen ausgesprochen hat. -/
  | einzelnerWahlvater (gegenMutterAusgesprochen : Bool)
  /-- Annahme nur durch eine Wahlmutter (§ 197 Abs 3), ebenso gegenüber dem leiblichen Vater. -/
  | einzelneWahlmutter (gegenVaterAusgesprochen : Bool)
  /-- Annahme des Kindes des Ehegatten, eingetragenen Partners oder Lebensgefährten (§ 197 Abs 4);
      `anderer` ist der andere leibliche Elternteil (nicht der Ehegatte, Partner oder Lebensgefährte). -/
  | partnerKind (anderer : Elternteil)
  deriving DecidableEq, Repr

/-- Welche familienrechtlichen Beziehungen zu den leiblichen Eltern (und ihren Verwandten) erlöschen. -/
structure Erloschen where
  mutter : Bool
  vater : Bool
  deriving DecidableEq, Repr

/-- § 197 Abs 2 bis 4 ABGB: Erlöschen der familienrechtlichen Beziehungen zu den leiblichen Eltern mit
    den Ausnahmen des § 198 (nicht modelliert; Unterhalt siehe unten). -/
def erloschen : Annahmeart → Erloschen
  | .ehegattenGemeinsam => ⟨true, true⟩
  | .einzelnerWahlvater a => ⟨a, true⟩
  | .einzelneWahlmutter a => ⟨true, a⟩
  | .partnerKind .mutter => ⟨true, false⟩
  | .partnerKind .vater => ⟨false, true⟩

/-- Der nicht verdrängte leibliche Elternteil bei der Annahme durch eine einzelne Person (§ 197 Abs 3,
    Abs 4, § 199 Abs 3). Bei der Annahme durch Ehegatten gibt es keinen. -/
def Annahmeart.nichtVerdraengt : Annahmeart → Option Elternteil
  | .ehegattenGemeinsam => none
  | .einzelnerWahlvater _ => some .mutter
  | .einzelneWahlmutter _ => some .vater
  | .partnerKind .mutter => some .vater
  | .partnerKind .vater => some .mutter

/-- § 197 Abs 3 Satz 3 ABGB: Das Erlöschen gegenüber dem nicht verdrängten Elternteil wirkt ab der
    Zustimmungserklärung, frühestens ab dem Wirksamwerden der Annahme. -/
def erloeschenZeitpunkt (wirksamkeit zustimmung : Datum) : Datum :=
  if Datum.le wirksamkeit zustimmung then zustimmung else wirksamkeit

/-- § 197 Abs 1 bis 3 und § 198, § 199: Nachkommen des Wahlkindes sind erfasst, wenn sie im Zeitpunkt
    des Wirksamwerdens der Annahme minderjährig waren (Alter in vollendeten Lebensjahren). -/
def nachkommeErfasst (alterBeiWirksamwerden : Nat) : Bool :=
  Geschaeftsfaehigkeit.minderjaehrig alterBeiWirksamwerden

/-- Bei der Annahme durch Ehegatten erlöschen beide Beziehungen. -/
theorem ehegatten_verdraengen_beide : erloschen .ehegattenGemeinsam = ⟨true, true⟩ := rfl

/-- § 197 Abs 4: Bei der Annahme des Kindes des Partners erlischt nur die Beziehung zum anderen
    Elternteil; der Ehegatte oder Partner bleibt Elternteil. -/
theorem stief_laesst_partner_bestehen (e : Elternteil) :
    (e = .vater → (erloschen (.partnerKind e)).vater = true ∧ (erloschen (.partnerKind e)).mutter = false) ∧
    (e = .mutter → (erloschen (.partnerKind e)).mutter = true ∧ (erloschen (.partnerKind e)).vater = false) := by
  cases e <;> simp [erloschen]

/-- § 197 Abs 3: Eine einzelne Wahlmutter (ein einzelner Wahlvater) verdrängt ohne gerichtlichen
    Ausspruch nur die leibliche Mutter (den leiblichen Vater). -/
theorem einzelperson_verdraengt_nur_gleichgeschlechtlichen :
    erloschen (.einzelneWahlmutter false) = ⟨true, false⟩ ∧
    erloschen (.einzelnerWahlvater false) = ⟨false, true⟩ := by decide

/-- Mit dem Ausspruch des Gerichts (Zustimmung des nicht verdrängten Elternteils) erlischt nie weniger. -/
theorem ausspruch_erloescht_mehr (a : Bool) (ha : a = true) :
    (erloschen (.einzelnerWahlvater a)).mutter = true ∧ (erloschen (.einzelneWahlmutter a)).vater = true := by
  subst ha; simp [erloschen]

/-- § 197 Abs 3 Satz 3: Das Erlöschen wirkt nie vor dem Wirksamwerden der Annahme. -/
theorem erloeschen_nie_vor_wirksamwerden (w z : Datum) :
    Datum.le w (erloeschenZeitpunkt w z) = true := by
  unfold erloeschenZeitpunkt
  split
  · assumption
  · simp [Datum.le]

/-- Das Erlöschen wirkt nie vor der Zustimmungserklärung. -/
theorem erloeschen_nie_vor_zustimmung (w z : Datum) :
    Datum.le z (erloeschenZeitpunkt w z) = true := by
  unfold erloeschenZeitpunkt
  split
  · simp [Datum.le]
  · rename_i h
    simp only [Datum.le, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq, beq_iff_eq] at h ⊢
    omega

/-! ## Unterhalt (§ 198) -/

/-- Wer dem Wahlkind Unterhalt schuldet. -/
inductive Pflichtiger where
  | wahleltern
  | leiblicheEltern
  deriving DecidableEq, Repr

/-- § 198 Abs 3 ABGB: Rang (kleiner ist vorrangig). Die aufrechten Pflichten der leiblichen Eltern
    stehen den durch die Annahme begründeten im Range nach. -/
def rang : Pflichtiger → Nat
  | .wahleltern => 0
  | .leiblicheEltern => 1

/-- § 198 Abs 1 und 3: Die Pflicht der leiblichen Eltern bleibt aufrecht, aber im Nachrang. -/
theorem leibliche_unterhaltspflicht_nachrangig : rang .wahleltern < rang .leiblicheEltern := by decide

/-- § 198 Abs 2 ABGB: Das Wahlkind schuldet den leiblichen Eltern weiter Unterhalt, außer diese haben
    ihre Unterhaltspflicht gegenüber dem noch nicht vierzehnjährigen Kind vor der Annahme gröblich
    vernachlässigt (Wertung, Parameter). -/
def wahlkindSchuldetLeiblichen (groeblichVernachlaessigtVor14 : Bool) : Bool :=
  !groeblichVernachlaessigtVor14

/-- Bei gröblicher Vernachlässigung entfällt die Pflicht, sonst bleibt sie. -/
theorem vernachlaessigung_beendet_pflicht :
    wahlkindSchuldetLeiblichen true = false ∧ wahlkindSchuldetLeiblichen false = true := by decide

/-! ## Name (§ 157 Abs 2 ABGB, Anschluss an `Name`) -/

/-- Eine Annahme an Kindesstatt ist eine Änderung in der Person eines Elternteils: Der Familienname des
    Kindes kann erneut bestimmt werden, auch wenn er schon einmal bestimmt war. -/
theorem annahme_eroeffnet_namensbestimmung (schonBestimmt elternNameGeaendert elternHeiraten : Bool) :
    ABGB.Name.kindNeubestimmungZulaessig schonBestimmt elternNameGeaendert elternHeiraten true = true := by
  simp [ABGB.Name.kindNeubestimmungZulaessig]

/-! ## Erbrecht (§ 199, Anschluss an `Erbrecht`) -/

/-- Kein Erbe auf dieser Seite. -/
def leer : ElternKnoten := .vorverstorben []

/-- § 199 Abs 2 ABGB bei Annahme durch Ehegatten: Haben die Wahleltern oder deren Nachkommen Erben, so
    bilden sie die zweite Linie des Wahlkindes, sonst die leiblichen Eltern (§ 199 Abs 1: ihre
    Erbrechte bleiben). -/
def zweiteLinieEhegatten (wahl leiblich : ElternPaar) : ElternPaar :=
  if wahl.hatErben then wahl else leiblich

/-- § 199 Abs 2 und 3 ABGB bei Annahme durch eine einzelne Person: `annehmend` ist der Stamm der
    annehmenden Person (sie selbst oder ihre Nachkommen), `nichtVerdraengt` der des nicht verdrängten,
    `verdraengt` der des verdrängten leiblichen Elternteils. Sind der Stamm der annehmenden Person und
    der nicht verdrängte Stamm vorhanden, je zur Hälfte (Abs 3); ist nur der Stamm der annehmenden
    Person vorhanden, geht er vor (Abs 2, Lesart); sonst die leiblichen Eltern (Abs 1). -/
def zweiteLinieEinzeln (annehmend nichtVerdraengt verdraengt : ElternKnoten) : ElternPaar :=
  if annehmend.hatErben then
    (if nichtVerdraengt.hatErben then ⟨annehmend, nichtVerdraengt⟩ else ⟨annehmend, leer⟩)
  else ⟨nichtVerdraengt, verdraengt⟩

/-- Die gesetzliche Erbfolge in das Vermögen eines Wahlkindes ohne Ehegatten und Nachkommen, mit der
    zweiten Linie `paar` (die übrigen Linien leer). -/
def erbfallWahlkind (paar : ElternPaar) : Erbfall :=
  { ehegatte := none, ersteLinie := [], zweiteLinie := paar, dritteLinie := leereDritteLinie,
    vierteLinie := leereVierteLinie, lebensgefaehrte := none }

/-- § 199 Abs 2 (Ehegatten als Wahleltern): Haben die Wahleltern Erben, so ist die zweite Linie genau
    das Elternpaar der Wahleltern; die leiblichen Eltern erben nicht. -/
theorem ehegatten_wahleltern_vor (wahl leiblich : ElternPaar) (h : wahl.hatErben = true) :
    zweiteLinieEhegatten wahl leiblich = wahl := by
  simp [zweiteLinieEhegatten, h]

/-- § 199 Abs 1: Fehlen die Wahleltern und ihre Nachkommen, erben die leiblichen Eltern. -/
theorem ehegatten_ohne_wahleltern_leibliche (wahl leiblich : ElternPaar) (h : wahl.hatErben = false) :
    zweiteLinieEhegatten wahl leiblich = leiblich := by
  simp [zweiteLinieEhegatten, h]

/-- § 199 Abs 2 (Einzelannahme): Ist nur der Stamm der annehmenden Person vorhanden, bleibt auf der
    anderen Seite niemand; der verdrängte leibliche Elternteil erbt nicht. -/
theorem wahlstamm_geht_vor (a n v : ElternKnoten) (ha : a.hatErben = true) (hn : n.hatErben = false) :
    zweiteLinieEinzeln a n v = ⟨a, leer⟩ ∧ (zweiteLinieEinzeln a n v).seiteB.hatErben = false := by
  have h : zweiteLinieEinzeln a n v = ⟨a, leer⟩ := by
    unfold zweiteLinieEinzeln
    simp only [ha, hn]
    rfl
  refine ⟨h, ?_⟩
  rw [h]
  rfl

/-- § 199 Abs 3: Sind der Stamm der annehmenden Person und der nicht verdrängte leibliche Elternteil
    vorhanden, bilden sie die zweite Linie, der verdrängte erbt nicht. Der Anteil jeder Seite ist die
    Hälfte (`verteileElternPaar`). -/
theorem einzeln_haelfte_haelfte (a n v : ElternKnoten) (anteil : Quote) (ha : a.hatErben = true)
    (hn : n.hatErben = true) :
    zweiteLinieEinzeln a n v = ⟨a, n⟩ ∧
    verteileElternPaar anteil (zweiteLinieEinzeln a n v) =
      verteileElternKnoten (Quote.mul Quote.halb anteil) a ++
      verteileElternKnoten (Quote.mul Quote.halb anteil) n := by
  have h : zweiteLinieEinzeln a n v = ⟨a, n⟩ := by simp [zweiteLinieEinzeln, ha, hn]
  refine ⟨h, ?_⟩
  rw [h]
  simp [verteileElternPaar, ha, hn]

/-- § 199 Abs 1: Fehlt der Stamm der annehmenden Person, bilden die leiblichen Eltern die zweite
    Linie (die Erbrechte des verdrängten Elternteils bleiben). -/
theorem einzeln_ohne_wahlstamm_leibliche (a n v : ElternKnoten) (ha : a.hatErben = false) :
    zweiteLinieEinzeln a n v = ⟨n, v⟩ := by
  simp [zweiteLinieEinzeln, ha]

/-- Die Erbquoten in das Vermögen eines Wahlkindes ergeben immer ganz (siehe
    `Erbrecht.gesetzliche_erbfolge_summe_eins`). -/
theorem erbfall_wahlkind_summe_eins (paar : ElternPaar) :
    (Quote.summe ((gesetzlicheErbfolge (erbfallWahlkind paar)).map Prod.snd)).gleich Quote.eins :=
  gesetzliche_erbfolge_summe_eins _

/-! ## Beispiele und Befund zum Wahlkind als Erbe -/

/-- Der Erbfall nach einem Elternteil (Wahlvater oder leiblichem Vater) mit zwei Kindern, ohne Ehegatten:
    das Wahlkind `w` und ein weiteres Kind `k`. Beide sind im Modell ein gewöhnlicher Stamm der ersten
    Linie: Die Annahme schafft die „gleichen Rechte, wie sie durch die Abstammung begründet werden“
    (§ 197 Abs 1), und lässt die Erbrechte gegenüber den leiblichen Eltern aufrecht (§ 199 Abs 1). -/
def erbfallNachElternteil (w k : Nat) : Erbfall :=
  { ehegatte := none, ersteLinie := [.lebend w, .lebend k], zweiteLinie := leereZweiteLinie,
    dritteLinie := leereDritteLinie, vierteLinie := leereVierteLinie, lebensgefaehrte := none }

/-- **Befund (§ 197 Abs 1, § 199 Abs 1):** Ein Wahlkind (id 10) erbt nach den Wahleltern (mit dem
    leiblichen Kind id 11) und nach dem leiblichen Vater (mit dem anderen Kind id 12) je die Hälfte der
    Verlassenschaft. -/
theorem wahlkind_erbt_nach_beiden :
    (erbquoteVon (.verwandter 10) (gesetzlicheErbfolge (erbfallNachElternteil 10 11))).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 10) (gesetzlicheErbfolge (erbfallNachElternteil 10 12))).gleich Quote.halb := by
  decide

/-- Auch mit Ehegatten: Neben der Ehegattin erben das Wahlkind und das leibliche Kind je ein Drittel
    (§ 744 Abs 1 ABGB, aus `Erbrecht`). -/
theorem wahlkind_neben_ehegattin :
    let f : Erbfall :=
      { ehegatte := some ⟨true, false, false, false⟩, ersteLinie := [.lebend 10, .lebend 11],
        zweiteLinie := leereZweiteLinie, dritteLinie := leereDritteLinie, vierteLinie := leereVierteLinie,
        lebensgefaehrte := none }
    let v := gesetzlicheErbfolge f
    (erbquoteVon .ehegatte v).gleich Quote.drittel ∧ (erbquoteVon (.verwandter 10) v).gleich Quote.drittel ∧
    (erbquoteVon (.verwandter 11) v).gleich Quote.drittel := by
  decide

/-- Hilfsmittel: ein lebender Elternteil (Wahlvater id 1, Wahlmutter id 2, leibliche Eltern id 3, 4). -/
def lebt (i : Nat) : ElternKnoten := .lebend i

/-- Einzelannahme durch den Stiefvater (id 1), die leibliche Mutter (id 2) lebt, der verdrängte
    leibliche Vater (id 3) auch: Wahlvater und Mutter je die Hälfte, der leibliche Vater nichts
    (§ 199 Abs 3 und Abs 2). -/
theorem stiefkind_erbfolge_beispiel :
    let f := erbfallWahlkind (zweiteLinieEinzeln (lebt 1) (lebt 2) (lebt 3))
    let v := gesetzlicheErbfolge f
    (erbquoteVon (.verwandter 1) v).gleich Quote.halb ∧ (erbquoteVon (.verwandter 2) v).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 3) v).gleich Quote.null := by
  decide

/-- Fehlt der Stiefvater (und seine Nachkommen), erben Mutter und leiblicher Vater je zur Hälfte (§ 199
    Abs 1). -/
theorem stiefkind_ohne_stiefvater :
    let f := erbfallWahlkind (zweiteLinieEinzeln leer (lebt 2) (lebt 3))
    let v := gesetzlicheErbfolge f
    (erbquoteVon (.verwandter 2) v).gleich Quote.halb ∧ (erbquoteVon (.verwandter 3) v).gleich Quote.halb := by
  decide

/-- Ist der nicht verdrängte Elternteil tot, erbt der annehmende Stiefvater allein, der leibliche Vater
    nichts (Lesart zu § 199 Abs 2). -/
theorem stiefkind_nur_stiefvater :
    let f := erbfallWahlkind (zweiteLinieEinzeln (lebt 1) leer (lebt 3))
    let v := gesetzlicheErbfolge f
    (erbquoteVon (.verwandter 1) v).gleich Quote.eins ∧ (erbquoteVon (.verwandter 3) v).gleich Quote.null := by
  decide

/-- Annahme durch Ehegatten (id 1, 2): leibliche Eltern (id 3, 4) erben nichts. -/
theorem ehegatten_beispiel :
    let f := erbfallWahlkind (zweiteLinieEhegatten ⟨lebt 1, lebt 2⟩ ⟨lebt 3, lebt 4⟩)
    let v := gesetzlicheErbfolge f
    (erbquoteVon (.verwandter 1) v).gleich Quote.halb ∧ (erbquoteVon (.verwandter 2) v).gleich Quote.halb ∧
    (erbquoteVon (.verwandter 3) v).gleich Quote.null ∧ (erbquoteVon (.verwandter 4) v).gleich Quote.null := by
  decide

/-- Sind die Wahleltern ohne Nachkommen gestorben, erben die leiblichen Eltern. -/
theorem ehegatten_wahleltern_tot :
    let f := erbfallWahlkind (zweiteLinieEhegatten ⟨leer, leer⟩ ⟨lebt 3, lebt 4⟩)
    let v := gesetzlicheErbfolge f
    (erbquoteVon (.verwandter 3) v).gleich Quote.halb ∧ (erbquoteVon (.verwandter 4) v).gleich Quote.halb := by
  decide

/-- Wahlgeschwister (Nachkommen der Wahleltern, id 20) erben nach dem Wahlkind vor den leiblichen
    Eltern (§ 199 Abs 2: „und deren Nachkommen“). -/
theorem wahlgeschwister_vor_leiblichen :
    let wahl : ElternPaar := ⟨.vorverstorben [.lebend 20], .vorverstorben [.lebend 20]⟩
    let f := erbfallWahlkind (zweiteLinieEhegatten wahl ⟨lebt 3, lebt 4⟩)
    let v := gesetzlicheErbfolge f
    (erbquoteVon (.verwandter 20) v).gleich Quote.eins ∧ (erbquoteVon (.verwandter 3) v).gleich Quote.null := by
  decide

/-! ## Beispiele zu § 197 und § 198 -/

example : erloschen (.einzelnerWahlvater true) = ⟨true, true⟩ := by decide
example : erloschen (.einzelneWahlmutter true) = ⟨true, true⟩ := by decide
example : erloschen (.partnerKind .vater) = ⟨false, true⟩ := by decide
example : (Annahmeart.partnerKind .vater).nichtVerdraengt = some .mutter := by decide
example : Annahmeart.ehegattenGemeinsam.nichtVerdraengt = none := by decide
example : erloeschenZeitpunkt ⟨2026, 12, 5⟩ ⟨2027, 1, 10⟩ = ⟨2027, 1, 10⟩ := by decide
example : erloeschenZeitpunkt ⟨2026, 12, 5⟩ ⟨2026, 11, 1⟩ = ⟨2026, 12, 5⟩ := by decide
example : nachkommeErfasst 17 = true ∧ nachkommeErfasst 18 = false := by decide
example : rang .leiblicheEltern = 1 := by decide

end AustrianLawLean.ABGB.AdoptionWirkung
