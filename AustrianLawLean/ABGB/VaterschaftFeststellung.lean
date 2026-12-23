import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Gerichtliche Feststellung der Vaterschaft (§§ 148 bis 150 ABGB)

Fassung: RIS, geltende Fassung vom 15. Dezember 2026, CC BY 4.0, Allgemeines bürgerliches Gesetzbuch (ABGB, Gesetzesnummer `10001622`): § 148 (`NOR40258357`), § 149 (`NOR40192981`), § 150 (`NOR40146737`). Die Voraussetzungen der Vaterschaft und das Anerkenntnis (§§ 144 bis 147) stehen in `VaterschaftAnerkenntnis`, die allgemeinen Regeln (§§ 139 bis 143) in `AbstammungAllgemein`.

Zitate:
* **§ 148 ABGB:** „(1) Als Vater hat das Gericht den Mann festzustellen, von dem das Kind abstammt. Der Antrag kann vom Kind gegen den Mann oder von diesem gegen das Kind gestellt werden. (2) Auf Antrag des Kindes kann der Mann als Vater festgestellt werden, welcher der Mutter innerhalb von nicht mehr als 300 und nicht weniger als 180 Tagen vor der Geburt beigewohnt hat oder mit dessen Samen an der Mutter in diesem Zeitraum eine medizinisch unterstützte Fortpflanzung durchgeführt worden ist, es sei denn, er weist nach, dass das Kind nicht von ihm abstammt. Eine solche Feststellung ist nach Ablauf von zwei Jahren nach dem Tod des Mannes nicht mehr möglich, es sei denn, das Kind weist nach, dass ihm der Beweis nach Abs. 1 aus Gründen auf Seiten des Mannes nicht gelingt. (3) Ist an der Mutter innerhalb der im Abs. 2 genannten Frist eine medizinisch unterstützte Fortpflanzung mit dem Samen eines Dritten durchgeführt worden, so ist als Vater der Mann festzustellen, der dieser medizinisch unterstützten Fortpflanzung in Form eines Notariatsakts zugestimmt hat, es sei denn, er weist nach, dass das Kind nicht durch diese medizinisch unterstützte Fortpflanzung gezeugt worden ist. (3a) Ist an der Mutter innerhalb der in Abs. 2 genannten Frist eine nicht-medizinisch unterstützte Fortpflanzung mit dem Samen eines Dritten durchgeführt worden, so ist als Vater der Mann festzustellen, der als Ehegatte oder eingetragener Partner dieser nicht-medizinisch unterstützten Fortpflanzung zugestimmt hat, es sei denn, er weist nach, dass das Kind nicht durch diese nicht-medizinisch unterstützte Fortpflanzung gezeugt worden ist. (4) Ein Dritter, dessen Samen für eine medizinisch unterstützte Fortpflanzung verwendet wird, kann nicht als Vater des mit seinem Samen gezeugten Kindes festgestellt werden. Dritter ist, wer seinen Samen einer für medizinisch unterstützte Fortpflanzungen zugelassenen Krankenanstalt mit dem Willen überlässt, nicht selbst als Vater eines mit diesem Samen gezeugten Kindes festgestellt zu werden. (5) Ein Dritter, dessen Samen für eine nicht-medizinisch unterstützte Fortpflanzung verwendet wird, kann nicht als Vater des mit seinem Samen gezeugten Kindes festgestellt werden, wenn die Person, die mit der Mutter verheiratet oder in eingetragener Partnerschaft verbunden ist, der nicht-medizinisch unterstützten Fortpflanzung zugestimmt hat.“
* **§ 149 ABGB:** „(1) Der gesetzliche Vertreter hat dafür zu sorgen, dass die Vaterschaft festgestellt wird, es sei denn, dass die Feststellung der Vaterschaft für das Wohl des Kindes nachteilig ist oder die Mutter von ihrem Recht, den Namen des Vaters nicht bekanntzugeben, Gebrauch macht. (2) Der Kinder- und Jugendhilfeträger hat die Mutter darauf aufmerksam zu machen, welche Folgen es hat, wenn die Vaterschaft nicht festgestellt wird.“
* **§ 150 ABGB:** „Das Kind kann die Feststellung seiner Abstammung auch beantragen, wenn die Vaterschaft eines anderen Mannes bereits feststeht. In einem solchen Fall hat die Feststellung der Abstammung die vom Gericht auszusprechende Wirkung, dass das Kind nicht vom anderen Mann abstammt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abfragen am 15. 12. 2026, Justiz, mit Text, `ris.py judikatur "ABGB §<nr>" --text --anzahl 10`: § 148 (137 Treffer), § 149 (43 Treffer), § 150 (16 Treffer), jeweils die ersten zehn gelesen; zusätzlich zu § 148 mit dem Suchwort ‚Abstammung‘ (2 Treffer, beide gelesen). Nicht abgefragt: die übrigen Treffer, VwGH und VfGH. Die Suche über die Paragrafenzahl allein liefert für die §§ 148 und 149 überwiegend Rechtssätze zur früheren Fassung (Besuchsrecht, Vermögensverwaltung, Rechnungslegung); sie sind nicht verwertet.
* **§ 148, § 149, OGH RS0132348** (`ECLI:AT:OGH0002:2018:RS0132348`): »Im Vaterschaftsfeststellungsverfahren ist von einer materiellen Kollision der Interessen des Kindes und der Mutter auszugehen, sodass in der Regel ein Kollisionskurator zu bestellen ist.« Die Darlegungslast für besondere Umstände, die eine Interessenkollision dennoch ausgeschlossen scheinen lassen, treffe die Mutter. Das Modell führt das als Rechtsprechungsregel (`kollisionskurator148`).
* **§ 148, OGH RS0128912** (`ECLI:AT:OGH0002:2013:RS0128912`): Das durch Anerkenntnis oder gerichtliche Feststellung begründete Abstammungsverhältnis bleibe »solange bestehen, als es nicht auf dem gesetzlich vorgesehenen Weg beseitigt wird«; die Beseitigung könne durch eine Entscheidung nach den Vorgängerbestimmungen der §§ 151 und 148 oder bei gerichtlich festgestellter Vaterschaft durch einen Abänderungsantrag nach den §§ 72 ff AußStrG geschehen. Nicht modelliert.
* **§ 150, OGH RS0131464** (`ECLI:AT:OGH0002:2017:RS0131464`): Das Verfahren werde über den »unbefristet möglichen« Antrag des Kindes eingeleitet; Gegenstand sei die Feststellung, dass das Kind vom Antragsgegner abstamme. Die Nichtabstammung vom bisherigen (Schein-)Vater sei nicht Verfahrensgegenstand, sondern »lediglich gesetzlich zwingende automatische Folge« der gerichtlichen Feststellung der Vaterschaft des Antragsgegners. **RS0122992** (`ECLI:AT:OGH0002:2017:RS0122992`): Der Antrag auf „Vätertausch“ stehe dem Kind zeitlich unbeschränkt offen, auch wenn es vor dem 1. 1. 2005 geboren ist; der Rechtssatz nennt noch § 163b ABGB neben § 150 in der Fassung des KindNamRÄG 2013.
* **§ 149, übrige gelesene Rechtssätze** (etwa RS0008461, RS0117512, RS0048053): betreffen die Vermögensverwaltung nach früherem Recht; nicht verwertet.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt: Die gelesenen Rechtssätze zu den §§ 148 bis 150 weichen vom Wortlaut nicht ab, ergänzen ihn um das Verfahren oder betreffen die frühere Fassung.

**Wortlautfragen und Nachbarfragen, die das Modell offenlässt:**
* § 148 Abs 2 sagt „nicht mehr als 300 und nicht weniger als 180 Tagen vor der Geburt“. Das Modell zählt die Tage zwischen Beiwohnung (oder medizinisch unterstützter Fortpflanzung) und Geburt über Tageszahlen ab 1. 1. 2000 (`Datum.toTag`) und nimmt beide Grenzen in den Zeitraum auf (`zeitraum148_grenzen`); wie Tage vor der Geburt zu zählen sind, sagt der Wortlaut nicht.
* § 148 Abs 2 Satz 2 sagt „Eine solche Feststellung ist nach Ablauf von zwei Jahren nach dem Tod des Mannes nicht mehr möglich“. Der Wortlaut knüpft an die Feststellung, nicht an den Antrag. Das Modell nimmt den Tag der Feststellung als Eingabe und rechnet bis zum letzten Tag der Frist, den `Datum.plusJahre` zwei Jahre nach dem Tod liefert; ob es auf den Tag des Antrags oder der Entscheidung ankommt, ist eine Frage, die der Wortlaut nicht beantwortet und die das Modell nur durch die Eingabe offenlässt.
* § 148 Abs 2 sagt „kann ... festgestellt werden“; ob das Gericht damit ein Ermessen hat, sagt der Wortlaut nicht. Das Modell führt nur, ob die Feststellung unter den Voraussetzungen des Abs 2 möglich ist (`feststellungMoeglich148`), und sagt nichts darüber, ob sie erfolgt.
* § 148 Abs 3 und 3a sagen „ist als Vater ... festzustellen“; Abs 3 verlangt für die Zustimmung einen Notariatsakt, Abs 3a nennt keine Form, aber den Ehegatten oder eingetragenen Partner. Das Modell folgt dem Wortlaut (`vaterDritterSamen148`).
* § 148 Abs 4 Satz 2 sagt „Dritter ist, wer seinen Samen einer ... Krankenanstalt mit dem Willen überlässt, nicht selbst als Vater ... festgestellt zu werden“; ob der Wille bei der Überlassung oder später maßgebend ist, sagt der Wortlaut nicht. Das Modell führt ihn als Tatsache der Eingabe.
* § 149 Abs 1 sagt „für das Wohl des Kindes nachteilig“; das Modell führt das als Wertung (`ja`, `nein`, `offen`), nicht als Rechenergebnis. § 149 Abs 1 sagt nicht, wer „gesetzlicher Vertreter“ ist und was bei Interessenkollision gilt; RS0132348 nennt den Kollisionskurator (siehe Rechtsprechung).
* § 150 sagt „die vom Gericht auszusprechende Wirkung“; RS0131464 versteht die Nichtabstammung als gesetzlich zwingende automatische Folge. Das Modell folgt dem Wortlaut und führt die Wirkung als Folge der Feststellung (`wirkung150`).

## Befunde

* **§ 148 Abs 1: Der Antrag kann vom Kind gegen den Mann oder vom Mann gegen das Kind gestellt werden (`antrag148_gdw`, `antrag148_symmetrisch`).**
* **§ 148 Abs 2: Die Feststellung des Mannes, der innerhalb von 180 bis 300 Tagen vor der Geburt beigewohnt hat, ist auf Antrag des Kindes möglich, wenn er den Gegenbeweis nicht erbringt, kein Dritter nach Abs 4 oder 5 vorliegt und, nach Ablauf von zwei Jahren nach seinem Tod, das Kind nachweist, dass ihm der Beweis aus Gründen auf Seiten des Mannes nicht gelingt (`zeitraum148_grenzen`, `feststellungMoeglich148_gdw`, `feststellungMoeglich148_ohne_antrag_nein`, `feststellungMoeglich148_ausserhalb_zeitraum_nein`, `feststellungMoeglich148_gegenbeweis_nein`, `feststellungMoeglich148_nach_frist_ohne_nachweis_nein`, `feststellungMoeglich148_nach_frist_mit_nachweis`, `feststellungMoeglich148_beispiele`).**
* **§ 148 Abs 3, 3a, 4, 5: Bei einer Fortpflanzung mit dem Samen eines Dritten wird als Vater der Mann festgestellt, der zugestimmt hat (in Form eines Notariatsakts bei medizinisch unterstützter, als Ehegatte oder Partner bei nicht-medizinisch unterstützter Fortpflanzung), es sei denn, er weist nach, dass das Kind nicht so gezeugt wurde; der Dritte selbst kann nicht festgestellt werden (`vaterDritterSamen148_gdw`, `vaterDritterSamen148_gegenbeweis_nein`, `schliesstAus148_gdw`, `vater_dritter_beispiele`).**
* **§ 149: Der gesetzliche Vertreter hat dafür zu sorgen, dass die Vaterschaft festgestellt wird, außer die Feststellung ist für das Wohl des Kindes nachteilig oder die Mutter macht von ihrem Recht Gebrauch, den Namen nicht bekanntzugeben (`pflicht149_gdw`, `pflicht149_nachteil_nein`, `pflicht149_mutter_schweigt_nein`, `pflicht149_beispiele`); im Verfahren ist in der Regel ein Kollisionskurator zu bestellen (`kollisionskurator148_gdw`, `kollisionskurator148_beispiele`).**
* **§ 150: Das Kind kann die Feststellung auch beantragen, wenn die Vaterschaft eines anderen Mannes feststeht; wird die Abstammung vom Antragsgegner festgestellt, stammt das Kind nicht vom anderen Mann ab (`antrag150_kind_immer`, `wirkung150_gdw`, `wirkung150_ohne_anderen_nein`).**

**Annahmen:** (1) Alle Tatsachen sind Eingaben ohne Voreinstellung; Nachweise, der Nachteil für das Kindeswohl und die Darlegung durch die Mutter sind Wertungen (`ja`, `nein`, `offen`). (2) Daten sind gültige Kalendertage ab dem 1. 1. 2000, weil `Datum.toTag` erst ab diesem Jahr rechnet. (3) Das Ende der Zweijahresfrist nach dem Tod ist der Tag, den `Datum.plusJahre` liefert; die Feststellung ist an diesem Tag noch möglich. (4) „Möglich“ in Abs 2 heißt, dass die Voraussetzungen vorliegen; ob das Gericht feststellt, ist nicht modelliert. (5) Die Kollisionskurator-Regel folgt allein RS0132348 und nimmt „in der Regel“ als: ohne Darlegung besonderer Umstände durch die Mutter wird bestellt.

## Nicht modelliert

* § 148: Ablauf und Beweis im Feststellungsverfahren (Abs 1), Beweis der Abstammung, Verfahren und Zuständigkeit, Einwilligung und Wirksamkeit des Notariatsakts (Abs 3), Wirkung der Feststellung gegenüber jedermann und Beseitigung (RS0128912).
* § 149: Hinweispflicht des Kinder- und Jugendhilfeträgers (Abs 2), wer gesetzlicher Vertreter ist, Inhalt der Sorgepflicht im Einzelnen.
* § 150: Verfahren und Zuständigkeit sowie Ausspruch der Wirkung durch das Gericht; die Unbefristetheit des Antrags (RS0131464, RS0122992) ist nur beschrieben.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 148–150 ABGB, OGH RS0132348, RS0131464, RS0122992 | `zeitraum148_grenzen`, `feststellungMoeglich148_gdw`, `pflicht149_gdw`, `wirkung150_gdw`

namespace AustrianLawLean.ABGB.VaterschaftFeststellung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Gerichtliche Feststellung der Vaterschaft (§ 148 ABGB) -/

/-- Die Beteiligten des Antrags nach § 148 Abs 1. -/
inductive Partei148 where
  | kind
  | mann
  deriving DecidableEq, Repr

/-- § 148 Abs 1 Satz 2: Der Antrag kann vom Kind gegen den Mann oder von diesem gegen das Kind gestellt werden. Andere Paarungen nennt der Satz nicht (`none`). -/
def antrag148 (antragsteller antragsgegner : Partei148) : Option Bool :=
  match antragsteller, antragsgegner with
  | .kind, .mann => some true
  | .mann, .kind => some true
  | _, _ => none

/-- **Befund (§ 148 Abs 1):** Der Antrag ist nach Abs 1 Satz 2 möglich genau dann, wenn Antragsteller und Antragsgegner das Kind und der Mann (in einer Reihenfolge) sind. -/
theorem antrag148_gdw (a b : Partei148) : antrag148 a b = some true ↔ a ≠ b := by
  cases a <;> cases b <;> simp [antrag148]

/-- **Befund (§ 148 Abs 1):** Der Antrag ist in beide Richtungen möglich. -/
theorem antrag148_symmetrisch (a b : Partei148) : antrag148 a b = some true ↔ antrag148 b a = some true := by
  cases a <;> cases b <;> simp [antrag148]

/-- § 148 Abs 2 Satz 1: Die Beiwohnung (oder medizinisch unterstützte Fortpflanzung) liegt nicht mehr als 300 und nicht weniger als 180 Tage vor der Geburt. -/
def imZeitraum148 (geburt beiwohnung : Datum) : Bool :=
  decide (beiwohnung.toTag + 180 ≤ geburt.toTag ∧ geburt.toTag ≤ beiwohnung.toTag + 300)

/-- § 148 Abs 2 Satz 2: Zwei Jahre nach dem Tod des Mannes ist die Feststellung nicht mehr möglich (der Tag der Feststellung liegt nach dem Ende der Frist). Ohne Tod läuft keine Frist. -/
def fristAbgelaufen148 (feststellungstag : Datum) (todDesMannes : Option Datum) : Bool :=
  match todDesMannes with
  | some t => decide ((t.plusJahre 2).toTag < feststellungstag.toTag)
  | none => false

/-- Die Voraussetzungen des § 148 Abs 2 für einen Mann. Keine Voreinstellungen. -/
structure Vermutung148 where
  /-- Das Kind hat den Antrag gestellt. -/
  antragDesKindes : Bool
  /-- Der Tag der Beiwohnung oder der medizinisch unterstützten Fortpflanzung mit dem Samen des Mannes. -/
  beiwohnung : Datum
  /-- Der Tag des Todes des Mannes, falls er verstorben ist. -/
  todDesMannes : Option Datum
  /-- Der Mann ist Dritter nach Abs 4 oder Abs 5 (siehe `schliesstAus148`). -/
  ausgeschlossenAlsDritter : Bool
  /-- Der Mann weist nach, dass das Kind nicht von ihm abstammt (Wertung). -/
  mannWeistNichtAbstammungNach : Wertung
  /-- Das Kind weist nach, dass ihm der Beweis nach Abs 1 aus Gründen auf Seiten des Mannes nicht gelingt (Wertung). -/
  kindWeistBeweisnotNach : Wertung
  deriving DecidableEq, Repr

/-- § 148 Abs 2: Auf Antrag des Kindes kann der Mann als Vater festgestellt werden, der im Zeitraum beigewohnt hat, es sei denn, er weist die Nichtabstammung nach;
    nach Ablauf von zwei Jahren nach seinem Tod nur, wenn das Kind die Beweisnot nachweist; ein Dritter nach Abs 4 und 5 kann nicht festgestellt werden. -/
def feststellungMoeglich148 (geburt feststellungstag : Datum) (v : Vermutung148) : Wertung :=
  und (ofBool (v.antragDesKindes && imZeitraum148 geburt v.beiwohnung && !v.ausgeschlossenAlsDritter))
    (und (nicht v.mannWeistNichtAbstammungNach)
      (oder (ofBool (!fristAbgelaufen148 feststellungstag v.todDesMannes)) v.kindWeistBeweisnotNach))

/-- **Befund (§ 148 Abs 2 Satz 1):** Der Zeitraum umfasst genau die Beiwohnungen, die 180 bis 300 Tage vor der Geburt liegen, beide Grenzen eingeschlossen. -/
theorem zeitraum148_grenzen (g b : Datum) : imZeitraum148 g b = true ↔ b.toTag + 180 ≤ g.toTag ∧ g.toTag ≤ b.toTag + 300 := by
  unfold imZeitraum148
  exact ⟨of_decide_eq_true, decide_eq_true⟩

/-- **Befund (§ 148 Abs 2):** Die Feststellung ist möglich genau dann, wenn das Kind den Antrag stellt, die Beiwohnung im Zeitraum liegt, der Mann kein Dritter nach Abs 4 oder 5 ist,
    der Mann die Nichtabstammung nicht nachweist und, nach Ablauf der Frist, das Kind die Beweisnot nachweist. -/
theorem feststellungMoeglich148_gdw (g f : Datum) (v : Vermutung148) :
    feststellungMoeglich148 g f v = ja ↔
      v.antragDesKindes = true ∧ imZeitraum148 g v.beiwohnung = true ∧ v.ausgeschlossenAlsDritter = false ∧
        v.mannWeistNichtAbstammungNach = nein ∧ (fristAbgelaufen148 f v.todDesMannes = false ∨ v.kindWeistBeweisnotNach = ja) := by
  obtain ⟨a, b, t, d, m, k⟩ := v
  unfold feststellungMoeglich148
  cases a <;> cases hz : imZeitraum148 g b <;> cases d <;> cases m <;> cases k <;> cases hf : fristAbgelaufen148 f t <;>
    simp [und, oder, nicht, ofBool]

/-- **Befund (§ 148 Abs 2 Satz 1):** Ohne Antrag des Kindes kann der Mann nach Abs 2 nicht festgestellt werden. -/
theorem feststellungMoeglich148_ohne_antrag_nein (g f b : Datum) (t : Option Datum) (d : Bool) (m k : Wertung) :
    feststellungMoeglich148 g f ⟨false, b, t, d, m, k⟩ = nein := by
  unfold feststellungMoeglich148
  cases hz : imZeitraum148 g b <;> cases d <;> cases m <;> cases k <;> cases hf : fristAbgelaufen148 f t <;> simp [und, oder, nicht, ofBool]

/-- **Befund (§ 148 Abs 2 Satz 1):** Liegt die Beiwohnung nicht im Zeitraum, kann der Mann nach Abs 2 nicht festgestellt werden. -/
theorem feststellungMoeglich148_ausserhalb_zeitraum_nein (g f : Datum) (v : Vermutung148) (h : imZeitraum148 g v.beiwohnung = false) :
    feststellungMoeglich148 g f v = nein := by
  obtain ⟨a, b, t, d, m, k⟩ := v
  simp only at h
  unfold feststellungMoeglich148
  cases a <;> cases d <;> cases m <;> cases k <;> cases hf : fristAbgelaufen148 f t <;> simp [und, oder, nicht, ofBool, h]

/-- **Befund (§ 148 Abs 2 Satz 1):** Weist der Mann nach, dass das Kind nicht von ihm abstammt, kann er nicht festgestellt werden. -/
theorem feststellungMoeglich148_gegenbeweis_nein (g f : Datum) (a : Bool) (b : Datum) (t : Option Datum) (d : Bool) (k : Wertung) :
    feststellungMoeglich148 g f ⟨a, b, t, d, ja, k⟩ = nein := by
  unfold feststellungMoeglich148
  cases a <;> cases hz : imZeitraum148 g b <;> cases d <;> cases k <;> cases hf : fristAbgelaufen148 f t <;> simp [und, oder, nicht, ofBool]

/-- **Befund (§ 148 Abs 2 Satz 2):** Nach Ablauf der Frist und ohne Nachweis der Beweisnot kann der Mann nicht festgestellt werden. -/
theorem feststellungMoeglich148_nach_frist_ohne_nachweis_nein (g f : Datum) (a : Bool) (b : Datum) (t : Datum) (d : Bool) (m : Wertung)
    (h : fristAbgelaufen148 f (some t) = true) : feststellungMoeglich148 g f ⟨a, b, some t, d, m, nein⟩ = nein := by
  unfold feststellungMoeglich148
  cases a <;> cases hz : imZeitraum148 g b <;> cases d <;> cases m <;> simp [und, oder, nicht, ofBool, h]

/-- **Befund (§ 148 Abs 2 Satz 2):** Weist das Kind die Beweisnot nach, kann der Mann auch nach Ablauf der Frist festgestellt werden, wenn die übrigen Voraussetzungen vorliegen. -/
theorem feststellungMoeglich148_nach_frist_mit_nachweis (g f b t : Datum)
    (h : fristAbgelaufen148 f (some t) = true) (hz : imZeitraum148 g b = true) :
    feststellungMoeglich148 g f ⟨true, b, some t, false, nein, ja⟩ = ja := by
  unfold feststellungMoeglich148
  simp [und, oder, nicht, ofBool, h, hz]

/-- Beispiel: Geburt am 28. 10. 2025; Beiwohnung am 1. 1. 2025 (300 Tage vorher) und am 1. 5. 2025 (180 Tage vorher) liegen gerade noch im Zeitraum. -/
def geburtBeispiel : Datum := ⟨2025, 10, 28⟩

/-- Ein Mann, der beigewohnt hat (Ausgangspunkt der Beispiele). -/
def mannBeispiel : Vermutung148 :=
  { antragDesKindes := true, beiwohnung := ⟨2025, 3, 1⟩, todDesMannes := none, ausgeschlossenAlsDritter := false,
    mannWeistNichtAbstammungNach := nein, kindWeistBeweisnotNach := nein }

/-- Beispiele (alle Ausgänge): Grenzen 300 und 180 Tage und je ein Tag außerhalb, Gegenbeweis, Tod mit Fristende, Tod mit Fristablauf mit und ohne Nachweis, Dritter. -/
theorem feststellungMoeglich148_beispiele :
    imZeitraum148 geburtBeispiel ⟨2025, 1, 1⟩ = true ∧ imZeitraum148 geburtBeispiel ⟨2024, 12, 31⟩ = false ∧
    imZeitraum148 geburtBeispiel ⟨2025, 5, 1⟩ = true ∧ imZeitraum148 geburtBeispiel ⟨2025, 5, 2⟩ = false ∧
    feststellungMoeglich148 geburtBeispiel ⟨2026, 1, 1⟩ mannBeispiel = ja ∧
    feststellungMoeglich148 geburtBeispiel ⟨2026, 1, 1⟩ { mannBeispiel with mannWeistNichtAbstammungNach := offen } = offen ∧
    feststellungMoeglich148 geburtBeispiel ⟨2026, 1, 1⟩ { mannBeispiel with mannWeistNichtAbstammungNach := ja } = nein ∧
    feststellungMoeglich148 geburtBeispiel ⟨2027, 6, 30⟩ { mannBeispiel with todDesMannes := some ⟨2025, 6, 30⟩ } = ja ∧
    feststellungMoeglich148 geburtBeispiel ⟨2027, 7, 1⟩ { mannBeispiel with todDesMannes := some ⟨2025, 6, 30⟩ } = nein ∧
    feststellungMoeglich148 geburtBeispiel ⟨2027, 7, 1⟩
      { mannBeispiel with todDesMannes := some ⟨2025, 6, 30⟩, kindWeistBeweisnotNach := ja } = ja ∧
    feststellungMoeglich148 geburtBeispiel ⟨2026, 1, 1⟩ { mannBeispiel with ausgeschlossenAlsDritter := true } = nein := by
  decide

/-- Die Art der Fortpflanzung mit dem Samen eines Dritten (§ 148 Abs 3 und 3a). -/
inductive Fortpflanzung148 where
  /-- Medizinisch unterstützte Fortpflanzung (Abs 3, 4). -/
  | medizinisch
  /-- Nicht-medizinisch unterstützte Fortpflanzung (Abs 3a, 5). -/
  | nichtMedizinisch
  deriving DecidableEq, Repr

/-- § 148 Abs 3 und 3a: Wurde innerhalb des Zeitraums an der Mutter eine Fortpflanzung mit dem Samen eines Dritten durchgeführt, ist als Vater der Mann festzustellen, der zugestimmt
    hat (bei medizinisch unterstützter in Form eines Notariatsakts, bei nicht-medizinisch unterstützter als Ehegatte oder eingetragener Partner), es sei denn, er weist nach, dass das Kind
    nicht durch diese Fortpflanzung gezeugt worden ist. -/
def vaterDritterSamen148 (art : Fortpflanzung148) (imZeitraum zugestimmt notariatsakt ehegatteOderPartner : Bool) (gegenbeweis : Wertung) : Wertung :=
  und (ofBool (imZeitraum && zugestimmt &&
      match art with
      | .medizinisch => notariatsakt
      | .nichtMedizinisch => ehegatteOderPartner))
    (nicht gegenbeweis)

/-- § 148 Abs 4 und 5: Der Dritte kann nicht als Vater festgestellt werden. Abs 4: Wer den Samen einer zugelassenen Krankenanstalt mit dem Willen überlässt, nicht als Vater festgestellt
    zu werden. Abs 5: Der Dritte bei nicht-medizinisch unterstützter Fortpflanzung, wenn die mit der Mutter verheiratete oder verpartnerte Person zugestimmt hat. `false` heißt: Abs 4 und 5
    schließen die Feststellung nicht aus (sie sagen nicht, dass sie erfolgt). -/
def schliesstAus148 (art : Fortpflanzung148) (dritter ueberlassenAnKrankenanstaltMitWillen zustimmungEhegatteOderPartner : Bool) : Bool :=
  match art with
  | .medizinisch => dritter && ueberlassenAnKrankenanstaltMitWillen
  | .nichtMedizinisch => dritter && zustimmungEhegatteOderPartner

/-- **Befund (§ 148 Abs 3 und 3a):** Der Mann ist festzustellen genau dann, wenn die Fortpflanzung im Zeitraum liegt, er in der für die Art geforderten Weise zugestimmt hat und er den Gegenbeweis nicht erbringt. -/
theorem vaterDritterSamen148_gdw (art : Fortpflanzung148) (z zu n e : Bool) (g : Wertung) :
    vaterDritterSamen148 art z zu n e g = ja ↔
      z = true ∧ zu = true ∧ (match art with | .medizinisch => n = true | .nichtMedizinisch => e = true) ∧ g = nein := by
  cases art <;> cases z <;> cases zu <;> cases n <;> cases e <;> cases g <;> simp [vaterDritterSamen148, und, nicht, ofBool]

/-- **Befund (§ 148 Abs 3 und 3a):** Weist der Mann nach, dass das Kind nicht durch diese Fortpflanzung gezeugt wurde, ist er nicht festzustellen. -/
theorem vaterDritterSamen148_gegenbeweis_nein (art : Fortpflanzung148) (z zu n e : Bool) :
    vaterDritterSamen148 art z zu n e ja = nein := by
  cases art <;> cases z <;> cases zu <;> cases n <;> cases e <;> rfl

/-- **Befund (§ 148 Abs 4 und 5):** Der Dritte ist ausgeschlossen genau dann, wenn er Dritter ist und bei medizinisch unterstützter Fortpflanzung den Samen mit dem entsprechenden Willen überlassen hat,
    bei nicht-medizinisch unterstützter die mit der Mutter verbundene Person zugestimmt hat. -/
theorem schliesstAus148_gdw (art : Fortpflanzung148) (d u z : Bool) :
    schliesstAus148 art d u z = true ↔ d = true ∧ (match art with | .medizinisch => u = true | .nichtMedizinisch => z = true) := by
  cases art <;> cases d <;> cases u <;> cases z <;> simp [schliesstAus148]

/-- Beispiele (alle Ausgänge): Medizinisch unterstützt mit Notariatsakt, ohne Notariatsakt, nicht-medizinisch als Ehegatte, ohne Ehe, Gegenbeweis, offener Gegenbeweis, Dritter. -/
theorem vater_dritter_beispiele :
    vaterDritterSamen148 .medizinisch true true true false nein = ja ∧
    vaterDritterSamen148 .medizinisch true true false true nein = nein ∧
    vaterDritterSamen148 .nichtMedizinisch true true false true nein = ja ∧
    vaterDritterSamen148 .nichtMedizinisch true true true false nein = nein ∧
    vaterDritterSamen148 .medizinisch true true true false ja = nein ∧
    vaterDritterSamen148 .medizinisch true true true false offen = offen ∧
    vaterDritterSamen148 .medizinisch false true true false nein = nein ∧
    schliesstAus148 .medizinisch true true false = true ∧ schliesstAus148 .medizinisch true false true = false ∧
    schliesstAus148 .nichtMedizinisch true false true = true ∧ schliesstAus148 .nichtMedizinisch true true false = false ∧
    schliesstAus148 .medizinisch false true true = false := by
  decide

/-! ## Pflicht des gesetzlichen Vertreters (§ 149 ABGB) und Kollisionskurator -/

/-- § 149 Abs 1: Der gesetzliche Vertreter hat dafür zu sorgen, dass die Vaterschaft festgestellt wird, es sei denn, die Feststellung ist für das Wohl des Kindes nachteilig oder die Mutter macht
    von ihrem Recht Gebrauch, den Namen des Vaters nicht bekanntzugeben. -/
def pflicht149 (feststellungNachteiligFuerKind : Wertung) (mutterGibtNamenNichtBekannt : Bool) : Wertung :=
  und (nicht feststellungNachteiligFuerKind) (ofBool (!mutterGibtNamenNichtBekannt))

/-- **Befund (§ 149 Abs 1):** Die Pflicht besteht genau dann, wenn die Feststellung nicht nachteilig ist und die Mutter den Namen nicht verschweigt. -/
theorem pflicht149_gdw (w : Wertung) (b : Bool) : pflicht149 w b = ja ↔ w = nein ∧ b = false := by
  cases w <;> cases b <;> decide

/-- **Befund (§ 149 Abs 1):** Ist die Feststellung für das Wohl des Kindes nachteilig, besteht die Pflicht nicht. -/
theorem pflicht149_nachteil_nein (b : Bool) : pflicht149 ja b = nein := by
  cases b <;> rfl

/-- **Befund (§ 149 Abs 1):** Macht die Mutter von ihrem Recht Gebrauch, den Namen nicht bekanntzugeben, besteht die Pflicht nicht, auch wenn der Nachteil offen ist. -/
theorem pflicht149_mutter_schweigt_nein (w : Wertung) : pflicht149 w true = nein := by
  cases w <;> rfl

/-- Beispiele (alle Ausgänge). -/
theorem pflicht149_beispiele :
    pflicht149 nein false = ja ∧ pflicht149 offen false = offen ∧ pflicht149 ja false = nein ∧ pflicht149 nein true = nein := by
  decide

/-- RS0132348: Im Vaterschaftsfeststellungsverfahren ist von einer Interessenkollision auszugehen, sodass in der Regel ein Kollisionskurator zu bestellen ist; die Darlegungslast für
    besondere Umstände, die die Kollision dennoch ausschließen, trifft die Mutter. -/
def kollisionskurator148 (mutterLegtBesondereUmstaendeDar : Wertung) : Wertung :=
  nicht mutterLegtBesondereUmstaendeDar

/-- **Befund (RS0132348):** Ein Kollisionskurator wird bestellt genau dann, wenn die Mutter keine besonderen Umstände darlegt. -/
theorem kollisionskurator148_gdw (w : Wertung) : kollisionskurator148 w = ja ↔ w = nein := by
  cases w <;> decide

/-- Beispiele (alle Ausgänge). -/
theorem kollisionskurator148_beispiele :
    kollisionskurator148 nein = ja ∧ kollisionskurator148 ja = nein ∧ kollisionskurator148 offen = offen := by
  decide

/-! ## Feststellung bei bestehender Abstammung (§ 150 ABGB) -/

/-- § 150 Satz 1: Das Kind kann die Feststellung seiner Abstammung auch beantragen, wenn die Vaterschaft eines anderen Mannes bereits feststeht. Für andere Antragsteller sagt der Satz nichts (`none`). -/
def antrag150 (antragstellerIstKind : Bool) (_andererVaterFeststeht : Bool) : Option Bool :=
  if antragstellerIstKind then some true else none

/-- § 150 Satz 2: Wird die Abstammung vom Antragsgegner festgestellt, obwohl die Vaterschaft eines anderen Mannes feststand, hat die Feststellung die vom Gericht auszusprechende Wirkung,
    dass das Kind nicht vom anderen Mann abstammt. -/
def wirkung150 (abstammungFestgestellt andererVaterStand : Bool) : Bool :=
  abstammungFestgestellt && andererVaterStand

/-- **Befund (§ 150 Satz 1):** Das Kind kann den Antrag stellen, gleich ob die Vaterschaft eines anderen feststeht. -/
theorem antrag150_kind_immer (a : Bool) : antrag150 true a = some true := rfl

/-- **Befund (§ 150 Satz 2):** Die Nichtabstammung vom anderen Mann ist die Wirkung genau dann, wenn die Abstammung festgestellt wird und die Vaterschaft eines anderen feststand. -/
theorem wirkung150_gdw (f a : Bool) : wirkung150 f a = true ↔ f = true ∧ a = true := by
  simp [wirkung150]

/-- **Befund (§ 150 Satz 2):** Stand keine Vaterschaft eines anderen fest, gibt es keine Wirkung nach Satz 2. -/
theorem wirkung150_ohne_anderen_nein (f : Bool) : wirkung150 f false = false := by
  simp [wirkung150]

/-- Beispiele (alle Ausgänge). -/
theorem wirkung150_beispiele :
    wirkung150 true true = true ∧ wirkung150 true false = false ∧ wirkung150 false true = false ∧
    antrag150 true false = some true ∧ antrag150 false true = none := by
  decide

end AustrianLawLean.ABGB.VaterschaftFeststellung
