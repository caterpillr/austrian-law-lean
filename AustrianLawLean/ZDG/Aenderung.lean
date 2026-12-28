import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Versetzt, unterbrochen, angefochten: Änderung der Zuweisung (§§ 2a, 11, 17 bis 19 ZDG)

Fassung: RIS, geltende Fassung am 27. Dezember 2026, Gesetzesnummer `10005603`: § 2a (`NOR40154819`, gilt seit 1. Jänner 2014), § 11
(`NOR40068154`, seit 1. Oktober 2005), § 17 (`NOR40068163`), § 18 (`NOR40068164`), § 19 (`NOR40068165`, alle seit 1. Oktober 2005).

Zitate:
* **§ 2a Abs 4 Satz 2:** „Beschwerden gegen Zuweisungs- oder Entlassungsbescheide der Zivildienstserviceagentur haben keine aufschiebende
  Wirkung.“
* **§ 2a Abs 4 Satz 4:** „In diesen Fällen hat das Bundesverwaltungsgericht auf Antrag des Beschwerdeführers die aufschiebende Wirkung der
  Beschwerde mit Beschluss zuzuerkennen, wenn dem nicht zwingende öffentliche Interessen entgegenstehen und nach Abwägung der berührten
  öffentlichen Interessen und dem Interesse der Partei mit dem Vollzug des angefochtenen Bescheides ein unverhältnismäßiger Nachteil
  verbunden wäre.“
* **§ 11 Abs 2:** „Mit dem Tag, an dem der Zivildienstpflichtige den Dienst anzutreten hat, wird er Zivildienstleistender. Hat der
  Dienstantritt zum ordentlichen Zivildienst erst nach dem Monatsersten zu erfolgen, so gilt dieser Monatserste als Beginn der Ableistung
  des ordentlichen Zivildienstes.“
* **§ 17:** „Die Zivildienstserviceagentur hat den Zivildienstpflichtigen zu einer anderen Dienstleistung in derselben Einrichtung zu
  verpflichten, wenn 1. seine Eignung für die bisherige Dienstleistung nicht mehr gegeben ist, 2. die Einrichtung keinen Bedarf mehr an
  seinen Dienstleistungen der bisherigen Art hat oder 3. den Interessen des Zivildienstes durch eine andere Art der Dienstleistung besser
  entsprochen wird.“
* **§ 18:** „Die Zivildienstserviceagentur hat den Zivildienstpflichtigen einer anderen Einrichtung zuzuweisen, wenn 1. die Anerkennung der
  bisherigen Einrichtung als Träger des Zivildienstes widerrufen wurde (§ 4 Abs. 4), 2. die bisherige Einrichtung keinen Bedarf mehr an den
  Dienstleistungen des Zivildienstpflichtigen hat und eine Verfügung nach § 17 Z 2 nicht in Betracht kommt, 3. die Eignung des
  Zivildienstpflichtigen für die Dienstleistungen nicht mehr gegeben ist, sofern eine Verfügung nach § 17 Z 1 nicht in Betracht kommt,
  4. die bisherige Einrichtung von einem Streik oder einer Aussperrung betroffen ist oder 5. den Interessen des Zivildienstes durch die
  Dienstleistung bei einer anderen Einrichtung besser entsprochen wird.“
* **§ 19 Abs 3 Satz 1:** „Wenn im Falle des § 18 die Voraussetzungen der Z 1, 2 oder 3 vorliegen, eine geeignete andere Einrichtung aber
  nicht zu finden ist, hat die Zivildienstserviceagentur den Dienst des Zivildienstleistenden zu unterbrechen.“

Ältere Fassungen (vor 1. Oktober 2005, vor 1. Jänner 2014) sind nicht modelliert; die Funktionen geben dafür `none`.

## Rechtsprechung

Abgefragt am 27. Dezember 2026: `ris.py judikatur "ZDG §18" --gericht Vwgh --text` (12 Treffer), `"ZDG §19"` (17 Treffer).
* **VwGH 17. 11. 2023, Ro 2022/11/0016** (Rechtssatz, `ECLI:AT:VWGH:2023:RO2022110016.J02`): »Dienstunfähigkeit ist nicht gegeben, wenn bloß
  die gesundheitliche Eignung für die bisherige Dienstleistung fehlt. In diesem Fall kommen nur Verfügungen nach den §§ 17 Z 1, 18 Z 3 oder
  19 Abs. 3 ZDG 1986 in Betracht«.
* **VwGH 26. 2. 2002, 2001/11/0203** (Rechtssatz, `ECLI:AT:VWGH:2002:2001110203.X02`): »Verfehlungen des Zivildienstpflichtigen wie das
  grundlose Fernbleiben vom Dienst und die Nichtvorlage oder verspätete Vorlage von ärztlichen Bestätigungen über seine Erkrankungen
  beeinträchtigen nicht die Eignung zur Dienstleistung.«
* **VwGH 11. 2. 1992, 91/11/0128** (Rechtssatz, `ECLI:AT:VWGH:1992:1991110128.X01`): Die mangelnde Bereitschaft zur geforderten Leistung ist
  kein fehlender Bedarf; er hängt »vielmehr von den Gegebenheiten der betreffenden Einrichtung« ab.
* **VwGH 26. 2. 2002, 2001/11/0191** (Rechtssatz, `ECLI:AT:VWGH:2002:2001110191.X02`): Für die Unterbrechung nach § 19 Abs 3 kommt es
  »allein darauf an, dass eine geeignete andere Einrichtung nicht zu finden ist«, nicht auf die Zustimmung ihres Trägers.

## Geltungsbeginn

§ 11 Abs 2 und §§ 17 bis 19 gelten in der modellierten Fassung seit 1. Oktober 2005 (BGBl. I Nr. 106/2005; § 76c Abs 21 ZDG), § 2a Abs 4
seit 1. Jänner 2014 (BGBl. I Nr. 161/2013; § 76c Abs 30; gelesen in `NOR40270926`). Für frühere Tage geben die Funktionen mit Stichtag
`none`.

## Befunde

* **Erst die andere Tätigkeit im Haus** (`andere_taetigkeit_schliesst_wechsel_aus`): Fehlen Eignung oder Bedarf und ist eine andere
  Tätigkeit in derselben Einrichtung möglich, ist kein Wechsel nach Z 2 oder Z 3 geboten.
* **Beschwerde bremst nicht von selbst** (`ohne_antrag_keine_wirkung_zdg`): Gegen Zuweisung und Entlassung gibt es die aufschiebende Wirkung nur
  auf Antrag.
* **Der Monatserste zählt** (`beginn_ist_monatserster_zdg`): Ist der Dienstantritt zum ordentlichen Zivildienst erst nach dem Ersten
  vorgeschrieben, gilt der Erste dieses Monats als Beginn der Ableistung.

## Annahmen und Lesarten

* Ob eine andere Tätigkeit in derselben Einrichtung möglich ist, entscheidet, ob „eine Verfügung nach § 17 Z 1“ oder „Z 2 nicht in Betracht
  kommt“ (**Lesart**: eine Eingabe für beide, weil beide dieselbe Frage nach einer anderen Tätigkeit stellen).
* Ist die Anerkennung widerrufen, gibt es keine Verpflichtung nach § 17 (**Lesart**: Die Einrichtung ist kein Träger mehr).

## Nicht modelliert

* Das Ende des Dienstes (`dienstverhaeltnisBegonnen` sagt nur, dass er begonnen hat; ohne Stichtag).
* @nicht-modelliert 10005603/p11/abs1: Inhalt des Zuweisungsbescheids.
* @nicht-modelliert 10005603/p19/abs1: wer die Verfügung anstößt (Amts wegen, Antrag); kein Merkmal, das eine Folge ändert.
* @nicht-modelliert 10005603/p19/abs2: amtsärztliches Gutachten im Zweifel, Verfahren.
* @nicht-modelliert 10005603/p2a/abs1: Einrichtung der Zivildienstserviceagentur.
* @nicht-modelliert 10005603/p2a/abs2: Sitz.
* @nicht-modelliert 10005603/p2a/abs3: Leitung und Geschäftseinteilung.
* @nicht-modelliert 10005603/p19/abs3/satz2: Auftrag zur weiteren Zuweisung ‚sobald wie möglich‘, ohne Frist.
* @nicht-modelliert 10005603/p2a/abs4/satz1: Zuständigkeit des Bundesverwaltungsgerichts, ohne Merkmal, das eine Folge ändert.
* @nicht-modelliert 10005603/p2a/abs4/satz3: Erstreckung auf Vorlageanträge; `aufschiebendeWirkung` hat dafür keine eigene Eingabe.
* Wer beantragt (§ 19 Abs 1), das amtsärztliche Gutachten (§ 19 Abs 2), die Parteistellung (§ 20), die weitere Zuweisung für die
  Restdienstzeit (§ 19 Abs 3 Satz 2), die aufschiebende Wirkung anderer Bescheide (allgemeines Verfahrensrecht).
* Die Vorlageanträge der Beschwerdevorentscheidung (§ 2a Abs 4 Satz 3): dieselbe Regel, hier nicht als eigene Funktion.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2a, 11, 17 bis 19 ZDG (Änderung der Zuweisung, aufschiebende Wirkung, Beginn) | `andere_taetigkeit_schliesst_wechsel_aus`, `beginn_ist_monatserster_zdg`

namespace AustrianLawLean.ZDG.Aenderung

open Grundlagen
open Grundlagen.Datum
open Grundlagen.Wertung (Wertung)

/-- §§ 17 bis 19 in dieser Fassung seit 1. Oktober 2005. -/
def abNovelle2005 : Datum := ⟨2005, 10, 1⟩

/-! ## §§ 17 bis 19: andere Tätigkeit, andere Einrichtung, Unterbrechung -/

/-- Die Lage bei einer laufenden Zuweisung. Die Wertungen sind eigene Merkmale der §§ 17 und 18. -/
structure Lage where
  /-- § 17 Z 1, § 18 Z 3: Die Eignung für die bisherige Dienstleistung fehlt (nicht: Dienstunfähigkeit zu jedem Zivildienst, § 19a). -/
  eignungFehlt : Wertung
  /-- § 17 Z 2, § 18 Z 2: Die Einrichtung hat keinen Bedarf an den Dienstleistungen der bisherigen Art (Gegebenheiten der Einrichtung). -/
  keinBedarf : Wertung
  /-- Eine andere Dienstleistung in derselben Einrichtung ist möglich (dann kommt eine Verfügung nach § 17 in Betracht). -/
  andereTaetigkeitMoeglich : Wertung
  /-- § 17 Z 3: Den Interessen des Zivildienstes entspricht eine andere Art der Dienstleistung besser. -/
  interesseAndereArt : Wertung
  /-- § 18 Z 1: Die Anerkennung der Einrichtung wurde widerrufen (Bescheid). -/
  anerkennungWiderrufen : Bool
  /-- § 18 Z 4: Streik oder Aussperrung. -/
  streikOderAussperrung : Bool
  /-- § 18 Z 5: Den Interessen des Zivildienstes entspricht eine andere Einrichtung besser. -/
  interesseAndereEinrichtung : Wertung
  /-- § 19 Abs 3: Eine geeignete andere Einrichtung ist zu finden. -/
  andereEinrichtungZuFinden : Wertung

/-- § 17 Z 1 und 2: Eignung oder Bedarf für die bisherige Art fehlen. -/
def grundFuerAndereArbeit (l : Lage) : Wertung := l.eignungFehlt.oder l.keinBedarf

/-- § 17: Ist zu einer anderen Dienstleistung in derselben Einrichtung zu verpflichten? `none` vor Oktober 2005.
    @key 10005603/p17/z1
    @key 10005603/p17/z2
    @key 10005603/p17/z3
    @key 10005603/p17/t1 -/
def andereTaetigkeit (l : Lage) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abNovelle2005 then none
  else some ((Wertung.ofBool (!l.anerkennungWiderrufen)).und
    (((grundFuerAndereArbeit l).und l.andereTaetigkeitMoeglich).oder l.interesseAndereArt))

/-- § 18 Z 1 bis 3 (die in § 19 Abs 3 genannten Ziffern). -/
def paragraf18Z1bis3 (l : Lage) : Wertung :=
  (Wertung.ofBool l.anerkennungWiderrufen).oder ((grundFuerAndereArbeit l).und l.andereTaetigkeitMoeglich.nicht)

/-- § 18: Ist einer anderen Einrichtung zuzuweisen? (Die Frage, ob eine geeignete Einrichtung zu finden ist, stellt § 19 Abs 3.)
    @key 10005603/p18/z1
    @key 10005603/p18/z2
    @key 10005603/p18/z3
    @key 10005603/p18/z4
    @key 10005603/p18/z5
    @key 10005603/p18/t1 -/
def andereEinrichtung (l : Lage) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abNovelle2005 then none
  else some (((paragraf18Z1bis3 l).oder (Wertung.ofBool l.streikOderAussperrung)).oder l.interesseAndereEinrichtung)

/-- § 19 Abs 3 Satz 1: Ist der Dienst zu unterbrechen?
    @key 10005603/p19/abs3/satz1 -/
def unterbrechung (l : Lage) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abNovelle2005 then none
  else some ((paragraf18Z1bis3 l).und l.andereEinrichtungZuFinden.nicht)

/-- Befund: Ob ein Streik vorliegt, ändert an der Unterbrechung nichts. (Ausgewiesen: folgt unmittelbar aus der Definition.) -/
theorem streik_ohne_einfluss_auf_unterbrechung (l : Lage) (s : Bool) (t : Datum) :
    unterbrechung { l with streikOderAussperrung := s } t = unterbrechung l t := rfl

example : unterbrechung ⟨.nein, .nein, .nein, .nein, false, true, .nein, .nein⟩ ⟨2027, 1, 4⟩ =
    unterbrechung ⟨.nein, .nein, .nein, .nein, false, false, .nein, .nein⟩ ⟨2027, 1, 4⟩ :=
  streik_ohne_einfluss_auf_unterbrechung ⟨.nein, .nein, .nein, .nein, false, false, .nein, .nein⟩ true _

/-- Beispiel: Fehlt ein Grund der §§ 17, 18 Z 1 bis 3 und ist ein Streik, ist zuzuweisen, aber nicht zu unterbrechen. -/
example :
    let l : Lage := ⟨.nein, .nein, .nein, .nein, false, true, .nein, .nein⟩
    andereEinrichtung l ⟨2027, 1, 4⟩ = some .ja ∧ unterbrechung l ⟨2027, 1, 4⟩ = some .nein := by
  decide

/-- Befund: Ist eine andere Tätigkeit in derselben Einrichtung möglich und die Anerkennung aufrecht, verlangt fehlende Eignung oder
    fehlender Bedarf keinen Wechsel. -/
theorem andere_taetigkeit_schliesst_wechsel_aus (l : Lage) (hw : l.anerkennungWiderrufen = false) (hm : l.andereTaetigkeitMoeglich = .ja) :
    paragraf18Z1bis3 l = .nein := by
  simp only [paragraf18Z1bis3, hw, hm]
  cases grundFuerAndereArbeit l <;> rfl

example : paragraf18Z1bis3 ⟨.ja, .ja, .ja, .nein, false, false, .nein, .nein⟩ = .nein :=
  andere_taetigkeit_schliesst_wechsel_aus _ rfl rfl

/-- Beispiele: fehlende Eignung mit Alternative im Haus (Verpflichtung nach § 17, keine Versetzung); ohne Alternative und ohne andere
    Einrichtung Unterbrechung; widerrufene Anerkennung; bloßes Interesse an anderer Einrichtung versetzt, unterbricht aber nicht. -/
example :
    let l1 : Lage := ⟨.ja, .nein, .ja, .nein, false, false, .nein, .nein⟩
    let l2 : Lage := ⟨.ja, .nein, .nein, .nein, false, false, .nein, .nein⟩
    let l3 : Lage := ⟨.nein, .nein, .ja, .ja, true, false, .nein, .ja⟩
    let l4 : Lage := ⟨.nein, .nein, .ja, .nein, false, false, .ja, .nein⟩
    andereTaetigkeit l1 ⟨2027, 1, 4⟩ = some .ja ∧ andereEinrichtung l1 ⟨2027, 1, 4⟩ = some .nein ∧
    andereTaetigkeit l2 ⟨2027, 1, 4⟩ = some .nein ∧ andereEinrichtung l2 ⟨2027, 1, 4⟩ = some .ja ∧
    unterbrechung l2 ⟨2027, 1, 4⟩ = some .ja ∧ andereTaetigkeit l3 ⟨2027, 1, 4⟩ = some .nein ∧
    andereEinrichtung l3 ⟨2027, 1, 4⟩ = some .ja ∧ unterbrechung l3 ⟨2027, 1, 4⟩ = some .nein ∧
    andereEinrichtung l4 ⟨2027, 1, 4⟩ = some .ja ∧ unterbrechung l4 ⟨2027, 1, 4⟩ = some .nein ∧
    andereTaetigkeit l1 ⟨2005, 9, 30⟩ = none := by
  decide

/-! ## § 2a Abs 4: die Beschwerde -/

/-- § 2a Abs 4 in dieser Fassung seit 1. Jänner 2014. -/
def abNovelle2014 : Datum := ⟨2014, 1, 1⟩

/-- Gegen welchen Bescheid sich die Beschwerde richtet. -/
inductive Bescheid where
  | zuweisung
  | entlassung
  | anderer
  deriving DecidableEq, Repr

/-- § 2a Abs 4: Hat die Beschwerde aufschiebende Wirkung? `antrag`: auf Antrag bei Gericht; `zwingendeInteressen`: zwingende öffentliche
    Interessen stehen entgegen; `unverhaeltnismaessig`: Der Vollzug brächte nach Abwägung einen unverhältnismäßigen Nachteil.
    `ja`: Das Bundesverwaltungsgericht hat sie zuzuerkennen; `none`: andere Bescheide (hier nicht geregelt) oder vor 2014.
    @key 10005603/p2a/abs4/satz2
    @key 10005603/p2a/abs4/satz4 -/
def aufschiebendeWirkung (b : Bescheid) (antrag : Bool) (zwingendeInteressen unverhaeltnismaessig : Wertung) (stichtag : Datum) : Option Wertung :=
  if Datum.lt stichtag abNovelle2014 then none
  else match b with
    | .anderer => none
    | _ => some (if antrag then zwingendeInteressen.nicht.und unverhaeltnismaessig else .nein)

/-- Befund: Ohne Antrag gibt es keine aufschiebende Wirkung. -/
theorem ohne_antrag_keine_wirkung_zdg (b : Bescheid) (z u : Wertung) (t : Datum) (hb : b ≠ .anderer) (ht : Datum.lt t abNovelle2014 = false) :
    aufschiebendeWirkung b false z u t = some .nein := by
  cases b <;> simp_all [aufschiebendeWirkung]

example : aufschiebendeWirkung .zuweisung false .nein .ja ⟨2027, 1, 4⟩ = some .nein :=
  ohne_antrag_keine_wirkung_zdg _ _ _ _ (by decide) (by decide)

/-- Befund: Zwingende öffentliche Interessen verhindern die Wirkung, gleich wie groß der Nachteil ist. -/
theorem zwingende_interessen_nein (b : Bescheid) (a : Bool) (u : Wertung) (t : Datum) (hb : b ≠ .anderer)
    (ht : Datum.lt t abNovelle2014 = false) : aufschiebendeWirkung b a .ja u t = some .nein := by
  cases b <;> cases a <;> cases u <;> simp_all [aufschiebendeWirkung] <;> rfl

example : aufschiebendeWirkung .entlassung true .ja .ja ⟨2027, 1, 4⟩ = some .nein :=
  zwingende_interessen_nein _ _ _ _ (by decide) (by decide)

example :
    aufschiebendeWirkung .zuweisung true .nein .ja ⟨2027, 1, 4⟩ = some .ja ∧
    aufschiebendeWirkung .zuweisung true .nein .nein ⟨2027, 1, 4⟩ = some .nein ∧
    aufschiebendeWirkung .zuweisung true .offen .ja ⟨2027, 1, 4⟩ = some .offen ∧
    aufschiebendeWirkung .anderer true .nein .ja ⟨2027, 1, 4⟩ = none ∧
    aufschiebendeWirkung .zuweisung true .nein .ja ⟨2013, 12, 31⟩ = none := by decide

/-! ## § 11 Abs 2: Wann beginnt der Dienst zu zählen? -/

/-- § 11 Abs 2 Satz 2: Der Tag, ab dem die Ableistung zählt. `antritt`: der Tag, an dem der Dienst anzutreten ist (nicht der tatsächliche
    Antritt); `ordentlich`: ordentlicher Zivildienst. `none` vor Oktober 2005.
    @key 10005603/p11/abs2/satz2 -/
def beginnAbleistung (antritt : Datum) (ordentlich : Bool) : Option Datum :=
  if Datum.lt antritt abNovelle2005 then none
  else some (if ordentlich then ⟨antritt.jahr, antritt.monat, 1⟩ else antritt)

/-- § 11 Abs 2 Satz 1: Zivildienstleistender ist man ab dem Tag, an dem der Dienst anzutreten ist, nicht schon ab dem Monatsersten.
    `true` heißt nur, dass das Dienstverhältnis begonnen hat; sein Ende ist nicht modelliert.
    @key 10005603/p11/abs2/satz1 -/
def dienstverhaeltnisBegonnen (antritt heute : Datum) : Bool := Datum.le antritt heute

/-- Befund: Beim ordentlichen Zivildienst ist der Beginn der Monatserste des Antrittsmonats. -/
theorem beginn_ist_monatserster_zdg (a : Datum) (h : Datum.lt a abNovelle2005 = false) :
    beginnAbleistung a true = some ⟨a.jahr, a.monat, 1⟩ := by
  simp [beginnAbleistung, h]

example : beginnAbleistung ⟨2027, 3, 2⟩ true = some ⟨2027, 3, 1⟩ := beginn_ist_monatserster_zdg ⟨2027, 3, 2⟩ (by decide)

/-- Beispiele: Antritt vorgeschrieben für den 2. März: Ableistung zählt ab 1. März, Zivildienstleistender ist man erst ab 2. März. Beim außerordentlichen
    Zivildienst zählt der Antrittstag. -/
example :
    beginnAbleistung ⟨2027, 3, 1⟩ true = some ⟨2027, 3, 1⟩ ∧ beginnAbleistung ⟨2027, 3, 2⟩ false = some ⟨2027, 3, 2⟩ ∧
    beginnAbleistung ⟨2005, 9, 2⟩ true = none ∧
    dienstverhaeltnisBegonnen ⟨2027, 3, 2⟩ ⟨2027, 3, 1⟩ = false ∧ dienstverhaeltnisBegonnen ⟨2027, 3, 2⟩ ⟨2027, 3, 2⟩ = true := by decide

/-! ## Grenztage der Fassungen -/

/-- Beispiel: Die §§ 17 und 18 in dieser Fassung gelten ab 1. Oktober 2005, § 2a Abs 4 ab 1. Jänner 2014. -/
example :
    let l : Lage := ⟨.nein, .nein, .nein, .nein, false, true, .nein, .nein⟩
    andereTaetigkeit l ⟨2005, 10, 1⟩ = some .nein ∧ andereEinrichtung l ⟨2005, 10, 1⟩ = some .ja ∧
    andereEinrichtung l ⟨2005, 9, 30⟩ = none ∧ unterbrechung l ⟨2005, 10, 1⟩ = some .nein ∧
    beginnAbleistung ⟨2005, 10, 1⟩ true = some ⟨2005, 10, 1⟩ ∧
    aufschiebendeWirkung .zuweisung false .nein .nein ⟨2014, 1, 1⟩ = some .nein := by
  decide

end AustrianLawLean.ZDG.Aenderung
