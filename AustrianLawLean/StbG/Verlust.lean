/-!
# Staatsbürgerschaft: Verlust durch Erwerb einer fremden Staatsangehörigkeit (§ 27 StbG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. StbG 1985 § 27 (`NOR40205578`).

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

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "StbG §27" --gericht Vwgh`.
* **VwGH Ra 2025/01/0217** (ECLI:AT:VWGH:2025:RA2025010217.L02, StbG § 27 und § 28), im Wortlaut: „In
  der Konstellation des möglichen Verlusts der Staats- und damit Unionsbürgerschaft des
  Antragstellers im Falle des Erwerbs der fremden Staatsangehörigkeit gemäß § 27 StbG hat bereits im
  Vorfeld, nämlich im Rahmen des Beibehaltungsverfahrens nach § 28 StbG, die unionsrechtlich gebotene
  Verhältnismäßigkeitsprüfung […] vor dem Hintergrund von Art. 8 EMRK zu erfolgen“. Die Bewilligung
  der Beibehaltung (§ 28) ist im Modell ein Parameter.
* **VwGH Ra 2025/01/0244** (ECLI:AT:VWGH:2025:RA2025010244.L04, Stammrechtssatz Ra 2025/01/0097): Hat
  der Betroffene die ihm nach § 28 StbG eingeräumte Möglichkeit zur Beibehaltung nicht
  wahrgenommen, sei es „nicht zu beanstanden“, wenn das Verwaltungsgericht davon ausgeht, dass die
  öffentlichen Interessen an der Vermeidung mehrfacher Staatsangehörigkeiten überwiegen. Das Modell
  folgt dem: ohne Bewilligung kein Schutz vor dem Verlust.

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

* Die Voraussetzungen der Beibehaltung (§ 28), Verzicht (§ 37), Entziehung (§§ 32 bis 34), die
  Feststellung des Verlusts und die Verhältnismäßigkeitsprüfung.
* Wer im Einzelfall „nicht voll handlungsfähig“ ist (ABGB).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.StbG.Verlust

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
    14. Lebensjahr der eigenen ausdrücklichen Zustimmung. -/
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

end AustrianLawLean.StbG.Verlust
