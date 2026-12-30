import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Staatsbürgerschaft: Verlust durch Erwerb einer fremden Staatsangehörigkeit (§ 27 StbG)

Fassung: RIS, geltende Fassung am 30. Dezember 2026, Gesetzesnummer `10005579`. StbG 1985 § 27 (`NOR40205578`), § 28 (`NOR40205579`), § 29 (`NOR40154209`), § 32 (`NOR40128738`).

Zitate:
* **§ 27 Abs 1 StbG:** „Die Staatsbürgerschaft verliert, wer auf Grund seines Antrages, seiner
  Erklärung oder seiner ausdrücklichen Zustimmung eine fremde Staatsangehörigkeit erwirbt, sofern
  ihm nicht vorher die Beibehaltung der Staatsbürgerschaft bewilligt worden ist.“
* **§ 27 Abs 2 StbG:** „Ein nicht voll handlungsfähiger Staatsbürger verliert die Staatsbürgerschaft
  nur dann, wenn die auf den Erwerb der fremden Staatsangehörigkeit gerichtete Willenserklärung
  (Abs. 1) für ihn entweder von seinem gesetzlichen Vertreter oder mit dessen ausdrücklicher
  Zustimmung von ihm selbst oder einer dritten Person abgegeben wird. Die Zustimmung des gesetzlichen
  Vertreters muß vor dem Erwerb der fremden Staatsangehörigkeit vorliegen. Ist jemand anderer als die
  Eltern oder die Wahleltern gesetzlicher Vertreter, so tritt der Verlust der Staatsbürgerschaft
  überdies nur dann ein, wenn das Pflegschaftsgericht die Willenserklärung (Zustimmung) des
  gesetzlichen Vertreters vor dem Erwerb der fremden Staatsangehörigkeit genehmigt hat.“
* **§ 27 Abs 3 StbG:** „Ein minderjähriger Staatsbürger, der das 14. Lebensjahr vollendet hat,
  verliert die Staatsbürgerschaft außerdem nur, wenn er der auf den Erwerb der fremden
  Staatsangehörigkeit gerichteten Willenserklärung (Abs. 1) seines gesetzlichen Vertreters oder der
  dritten Person (Abs. 2) vor dem Erwerb der fremden Staatsangehörigkeit ausdrücklich zugestimmt hat.“

* **§ 28 Abs 3 StbG:** „Die Beibehaltung der Staatsbürgerschaft darf nur auf schriftlichen Antrag und unter der Bedingung bewilligt werden, daß die fremde
  Staatsangehörigkeit binnen zwei Jahren erworben wird.“
* **§ 29 Abs 1 StbG:** „Der Verlust der Staatsbürgerschaft gemäß § 27 erstreckt sich auf die Kinder des Fremden, sofern sie minderjährig und ledig sind und ihm
  von Rechts wegen in die fremde Staatsangehörigkeit folgen oder folgen würden, wenn sie diese nicht bereits besäßen“, wenn Mutter (§ 143 ABGB) oder Vater
  (§ 144 Abs 1 ABGB) die Staatsbürgerschaft verliert, „es sei denn der andere Elternteil ist weiterhin Staatsbürger. § 27 Abs. 3 ist sinngemäß anzuwenden.“
* **§ 32 StbG:** „Einem Staatsbürger, der freiwillig in den Militärdienst eines fremden Staates tritt, ist die Staatsbürgerschaft zu entziehen. § 27 Abs. 2 ist
  sinngemäß anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StbG §27" --gericht Vwgh`.
* **VwGH Ra 2025/01/0217** (ECLI:AT:VWGH:2025:RA2025010217.L02, StbG § 27 und § 28), im Wortlaut: »In
  der Konstellation des möglichen Verlusts der Staats- und damit Unionsbürgerschaft des
  Antragstellers im Falle des Erwerbs der fremden Staatsangehörigkeit gemäß § 27 StbG hat bereits im
  Vorfeld, nämlich im Rahmen des Beibehaltungsverfahrens nach § 28 StbG, die unionsrechtlich gebotene
  Verhältnismäßigkeitsprüfung […] vor dem Hintergrund von Art. 8 EMRK zu erfolgen«. Die Bewilligung
  der Beibehaltung (§ 28) ist im Modell ein Parameter.
* **VwGH Ra 2025/01/0244** (ECLI:AT:VWGH:2025:RA2025010244.L04, Stammrechtssatz Ra 2025/01/0097): Hat der Betroffene die ihm nach § 28 StbG eingeräumte Möglichkeit zur Beibehaltung nicht wahrgenommen, sei es »nicht zu beanstanden«, wenn das Verwaltungsgericht davon ausgeht, dass die
  öffentlichen Interessen an der Vermeidung mehrfacher Staatsangehörigkeiten überwiegen. Das Modell
  folgt dem: ohne Bewilligung kein Schutz vor dem Verlust.

* **VwGH Ra 2021/01/0356** (ECLI:AT:VWGH:2022:RA2021010356.L06, Rechtssatz; § 27 Abs 1), im Wortlaut: »Das Unionsrecht steht dem ex lege eintretenden Verlust
  der Staatsbürgerschaft nach § 27 Abs. 1 StbG 1985 nur bei Vorliegen besonders gewichtiger bzw. außergewöhnlicher Umstände (des Privat- und Familienlebens
  des Betroffenen) entgegen«. Diese Ausnahme ist nicht Teil von `verliert`; das Modell sagt nur, was aus dem Gesetz folgt.

## Befunde

* **Ohne Bewilligung geht die Staatsbürgerschaft verloren (`antrag_ohne_beibehaltung_verlust`):**
  Wer als voll handlungsfähige Person auf eigenen Antrag eine fremde Staatsangehörigkeit erwirbt,
  verliert die österreichische Staatsbürgerschaft, es sei denn, die Beibehaltung wurde vorher
  bewilligt (`beibehaltung_schuetzt`).
* **Der Verlust braucht eine Willenserklärung (`ohne_willenserklaerung_kein_verlust`):** Ein Erwerb
  kraft Gesetzes (etwa kraft fremden Rechts) ohne Antrag, Erklärung oder
  ausdrückliche Zustimmung führt nicht nach § 27 zum Verlust.
* **Kinder (`kind_ab_14_braucht_eigene_zustimmung`, `kind_unter_14_vertreter_genuegt`):** Bei nicht
  voll Handlungsfähigen genügt die Erklärung des gesetzlichen Vertreters (vor dem Erwerb); ab dem
  vollendeten 14. Lebensjahr ist zusätzlich die ausdrückliche Zustimmung des Minderjährigen nötig,
  und ist nicht ein Elternteil Vertreter, auch die Genehmigung des Pflegschaftsgerichts.

**Annahmen:** Die Bool-Felder sind Tatsachenparameter; die Wirksamkeit der Bewilligung nach § 28 und
Rechtsfolgen wie die Feststellung des Verlusts sind nicht modelliert.

## Nicht modelliert

* Verzicht (§ 37), Entziehung nach §§ 33 und 34, die Feststellung des Verlusts und die Verhältnismäßigkeitsprüfung. Die Gründe des § 28 Abs 1 und 2 sind
  Wertungen; `beibehaltungGrund` verknüpft sie nur.
* Wer im Einzelfall „nicht voll handlungsfähig“ ist (ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 27 bis 29, 32 StbG, VwGH Ra 2025/01/0217 | `beibehaltung_schuetzt`, `kind_ab_14_braucht_eigene_zustimmung`

namespace AustrianLawLean.StbG.Verlust

open Grundlagen.Wertung (Wertung)

/-- Sachlage zu § 27 StbG: Erwerb einer fremden Staatsangehörigkeit durch einen Staatsbürger. -/
structure Erwerb where
  /-- Der Erwerb erfolgt auf Grund eines Antrags, einer Erklärung oder einer ausdrücklichen
      Zustimmung (bei nicht voll Handlungsfähigen: auf Grund der Willenserklärung nach Abs 2). -/
  willenserklaerung : Bool
  /-- Die Beibehaltung der Staatsbürgerschaft wurde vorher bewilligt (§ 28, Parameter). -/
  beibehaltungBewilligt : Bool
  /-- Der Staatsbürger ist voll handlungsfähig. -/
  vollHandlungsfaehig : Bool
  /-- Abs 2: Die Willenserklärung wird vom gesetzlichen Vertreter oder mit dessen ausdrücklicher
      Zustimmung abgegeben, und diese liegt vor dem Erwerb vor. -/
  vertreterWillenserklaerungVorErwerb : Bool
  /-- Abs 2 Satz 3: Der gesetzliche Vertreter sind die Eltern oder Wahleltern. -/
  vertreterSindEltern : Bool
  /-- Abs 2 Satz 3: Das Pflegschaftsgericht hat die Willenserklärung vorher genehmigt. -/
  pflegschaftsgerichtGenehmigt : Bool
  /-- Abs 3: Der Staatsbürger ist minderjährig und hat das 14. Lebensjahr vollendet. -/
  minderjaehrigAb14 : Bool
  /-- Abs 3: Er hat der Willenserklärung vor dem Erwerb ausdrücklich zugestimmt. -/
  selbstZugestimmt : Bool
  deriving DecidableEq, Repr

/-- § 27 Abs 1 bis 3: Die Staatsbürgerschaft geht verloren, wenn eine Willenserklärung auf Erwerb
    der fremden Staatsangehörigkeit vorliegt und die Beibehaltung nicht bewilligt wurde; bei nicht
    voll Handlungsfähigen zusätzlich nur mit der Willenserklärung des Vertreters vor dem Erwerb, der
    Genehmigung des Pflegschaftsgerichts, wenn der Vertreter nicht Elternteil ist, und ab dem
    14. Lebensjahr der eigenen ausdrücklichen Zustimmung.
    @key 10005579/p27/abs1
    @key 10005579/p27/abs2
    @key 10005579/p27/abs3 -/
def verliert (e : Erwerb) : Bool :=
  e.willenserklaerung && !e.beibehaltungBewilligt
    && (e.vollHandlungsfaehig
        || (e.vertreterWillenserklaerungVorErwerb
            && (e.vertreterSindEltern || e.pflegschaftsgerichtGenehmigt)
            && (!e.minderjaehrigAb14 || e.selbstZugestimmt)))

/-- Befund: Mit vorheriger Bewilligung der Beibehaltung geht die Staatsbürgerschaft nie verloren. -/
theorem beibehaltung_schuetzt (e : Erwerb) (h : e.beibehaltungBewilligt = true) :
    verliert e = false := by
  simp [verliert, h]

/-- Befund: Ohne Antrag, Erklärung oder ausdrückliche Zustimmung gibt es keinen Verlust. -/
theorem ohne_willenserklaerung_kein_verlust (e : Erwerb) (h : e.willenserklaerung = false) :
    verliert e = false := by
  simp [verliert, h]

/-- Befund: Eine voll handlungsfähige Person, die auf eigenen Antrag eine fremde Staatsangehörigkeit
    erwirbt und keine Bewilligung hat, verliert die Staatsbürgerschaft. -/
theorem antrag_ohne_beibehaltung_verlust (e : Erwerb) (hw : e.willenserklaerung = true)
    (hb : e.beibehaltungBewilligt = false) (hv : e.vollHandlungsfaehig = true) :
    verliert e = true := by
  simp [verliert, hw, hb, hv]

/-- Befund: Ein nicht voll handlungsfähiger Minderjähriger ab 14, der nicht selbst zugestimmt hat,
    verliert die Staatsbürgerschaft nie. -/
theorem kind_ab_14_braucht_eigene_zustimmung (e : Erwerb) (hv : e.vollHandlungsfaehig = false)
    (ha : e.minderjaehrigAb14 = true) (hz : e.selbstZugestimmt = false) : verliert e = false := by
  simp [verliert, hv, ha, hz]

/-- Befund: Bei einem Kind unter 14, dessen Eltern vor dem Erwerb die Erklärung abgeben, geht die
    Staatsbürgerschaft ohne Bewilligung verloren. -/
theorem kind_unter_14_vertreter_genuegt (e : Erwerb) (hw : e.willenserklaerung = true)
    (hb : e.beibehaltungBewilligt = false) (hv : e.vertreterWillenserklaerungVorErwerb = true)
    (he : e.vertreterSindEltern = true) (ha : e.minderjaehrigAb14 = false) :
    verliert e = true := by
  simp [verliert, hw, hb, hv, he, ha]

/-- Eine erwachsene Person mit Antrag, ohne Bewilligung (für Beispiele). -/
def erwachsenerAntrag : Erwerb :=
  { willenserklaerung := true, beibehaltungBewilligt := false, vollHandlungsfaehig := true,
    vertreterWillenserklaerungVorErwerb := false, vertreterSindEltern := false,
    pflegschaftsgerichtGenehmigt := false, minderjaehrigAb14 := false, selbstZugestimmt := false }

/-- Beispiele (beide Ausgänge): Der Erwachsene verliert die Staatsbürgerschaft; mit Bewilligung
    nicht; ohne Antrag nicht; ein 15-jähriges Kind, für das die Eltern den Erwerb erklären, verliert
    sie erst mit eigener Zustimmung; bei einem Vormund braucht es zusätzlich das Pflegschaftsgericht. -/
example :
    verliert erwachsenerAntrag = true ∧
    verliert { erwachsenerAntrag with beibehaltungBewilligt := true } = false ∧
    verliert { erwachsenerAntrag with willenserklaerung := false } = false ∧
    verliert { erwachsenerAntrag with
      vollHandlungsfaehig := false, vertreterWillenserklaerungVorErwerb := true,
      vertreterSindEltern := true, minderjaehrigAb14 := true } = false ∧
    verliert { erwachsenerAntrag with
      vollHandlungsfaehig := false, vertreterWillenserklaerungVorErwerb := true,
      vertreterSindEltern := true, minderjaehrigAb14 := true, selbstZugestimmt := true } = true ∧
    verliert { erwachsenerAntrag with
      vollHandlungsfaehig := false, vertreterWillenserklaerungVorErwerb := true } = false ∧
    verliert { erwachsenerAntrag with
      vollHandlungsfaehig := false, vertreterWillenserklaerungVorErwerb := true,
      pflegschaftsgerichtGenehmigt := true } = true := by
  decide

/-! ## § 28: Beibehaltung -/

/-- § 28 Abs 1 Z 1 und 2 und Abs 2: Gibt es einen Grund für die Bewilligung? Alle Merkmale sind Wertungen; bei Z 1 müssen auch die Zustimmung des fremden
    Staates (soweit Gegenseitigkeit) und § 10 Abs 1 Z 2 bis 6 und 8 erfüllt sein (`bedingungenZ1`); Abs 2 verlangt den Erwerb der österreichischen
    Staatsbürgerschaft durch Abstammung.
    @key 10005579/p28/abs1/satz1
    @key 10005579/p28/abs1/z1
    @key 10005579/p28/abs1/z2
    @key 10005579/p28/abs2 -/
def beibehaltungGrund (interesseRepublik bedingungenZ1 : Wertung) (minderjaehrig : Bool) (kindeswohl : Wertung) (durchAbstammung : Bool)
    (privatFamiliaer : Wertung) : Wertung :=
  (interesseRepublik.und bedingungenZ1).oder
    (((Wertung.ofBool minderjaehrig).und kindeswohl).oder ((Wertung.ofBool durchAbstammung).und privatFamiliaer))

/-- § 28 Abs 3: Die Bewilligung wirkt nur, wenn die fremde Staatsangehörigkeit binnen zwei Jahren erworben wird; gezählt ab der Bewilligung.
    @key 10005579/p28/abs3 -/
def bewilligungWirkt (bewilligt erworben : Grundlagen.Datum) : Bool := Grundlagen.Datum.le erworben (Grundlagen.Datum.plusMonate bewilligt 24)

/-! ## § 29: Erstreckung des Verlusts auf Kinder

@nicht-modelliert 10005579/p28/abs4: Form des Antrags (Unterschrift, Zustimmung, Genehmigung), nur im Text der Bäume.
@nicht-modelliert 10005579/p28/abs5: Schriftform des Bescheids.
@nicht-modelliert 10005579/p29/abs2: Erstreckung auf Wahlkinder, im Baum nur mitgenannt. -/

/-- § 29 Abs 1: Der Verlust der Mutter (§ 143 ABGB) oder des Vaters (§ 144 Abs 1 ABGB) nach § 27 erstreckt sich auf das Kind (`mutterOderVater`), wenn es minderjährig und ledig ist, dem Elternteil von Rechts wegen in die
    fremde Staatsangehörigkeit folgt (oder folgen würde), der andere Elternteil nicht Staatsbürger bleibt und, ab 14, das Kind zugestimmt hat (§ 27 Abs 3).
    @key 10005579/p29/abs1/satz1
    @key 10005579/p29/abs1/z1
    @key 10005579/p29/abs1/z2
    @key 10005579/p29/abs1/s1/satz1
    @key 10005579/p29/abs1/s1/satz2 -/
def erstrecktAufKind (mutterOderVater elternteilVerliert minderjaehrigLedig folgtVonRechtsWegen andererBleibt ab14 zugestimmt : Bool) : Bool :=
  mutterOderVater && elternteilVerliert && minderjaehrigLedig && folgtVonRechtsWegen && !andererBleibt && (!ab14 || zugestimmt)

/-! ## § 32: Militärdienst eines fremden Staates -/

/-- § 32: Ist die Staatsbürgerschaft zu entziehen? Nur bei freiwilligem Eintritt; bei nicht voll Handlungsfähigen gilt § 27 Abs 2 sinngemäß
    (`vertretung` heißt: dessen Voraussetzungen sind erfüllt). Die Entziehung geschieht durch Bescheid.
    @key 10005579/p32/t1/satz1
    @key 10005579/p32/t1/satz2 -/
def entziehungMilitaerdienst (freiwillig vollHandlungsfaehig vertretung : Bool) : Bool := freiwillig && (vollHandlungsfaehig || vertretung)

example : beibehaltungGrund .ja .ja false .nein false .nein = .ja ∧ beibehaltungGrund .ja .nein false .ja false .ja = .nein ∧
    beibehaltungGrund .nein .nein true .ja false .nein = .ja ∧ beibehaltungGrund .nein .nein false .ja false .ja = .nein ∧
    beibehaltungGrund .nein .nein false .nein true .ja = .ja ∧ beibehaltungGrund .nein .nein false .nein true .offen = .offen := by decide

example : bewilligungWirkt ⟨2026, 3, 1⟩ ⟨2028, 3, 1⟩ = true ∧ bewilligungWirkt ⟨2026, 3, 1⟩ ⟨2028, 3, 2⟩ = false := by decide

example : erstrecktAufKind true true true true false false false = true ∧ erstrecktAufKind true false true true false false false = false ∧
    erstrecktAufKind true true false true false false false = false ∧ erstrecktAufKind true true true false false false false = false ∧
    erstrecktAufKind true true true true true false false = false ∧ erstrecktAufKind true true true true false true false = false ∧
    erstrecktAufKind true true true true false true true = true ∧ erstrecktAufKind false true true true false false false = false := by decide

example : entziehungMilitaerdienst true true false = true ∧ entziehungMilitaerdienst true false true = true ∧
    entziehungMilitaerdienst true false false = false ∧ entziehungMilitaerdienst false true true = false := by decide

end AustrianLawLean.StbG.Verlust
