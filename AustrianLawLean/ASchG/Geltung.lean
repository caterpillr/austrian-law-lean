import AustrianLawLean.Grundlagen.Wertung

/-!
# Für wen und wo der Arbeitnehmerschutz gilt (§§ 1, 2, 19 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 1 (`NOR12117159`), § 2 (`NOR40144389`), § 19 (`NOR12108916`).

* **Für wen:** für alle, die in einem Arbeits- oder Ausbildungsverhältnis tätig sind, auch für Lehrlinge und Ferialpraktikanten.
* **Für wen nicht:** Bundesdienststellen, Verwaltung von Ländern und Gemeinden, Land- und Forstwirtschaft, private Haushalte und Heimarbeit. Für sie gelten meist eigene Gesetze.
* **Wo:** in der Arbeitsstätte, auf der Baustelle und an jedem anderen Ort, an dem gearbeitet wird.
* **Baustelle:** nur dort, wo Hoch- oder Tiefbauarbeiten laufen. Bloßes Putzen macht keinen Ort zur Baustelle.
* **Seit wann:** § 2 gilt in dieser Fassung seit 1. Jänner 2013, § 1 seit 1. Juni 1999. Für frühere Zeiten ist das Modell nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §1`, `§2` und `§19`.

* **VwGH Ro 2021/02/0012, 18. 1. 2024** (`ECLI:AT:VWGH:2024:RO2021020012.J01` bis `J04`): Ob Bedienstete eines Landes in einem „Betrieb“ arbeiten, richtet sich nach Art 21 B-VG. Es kommt darauf an, ob die Tätigkeit auch Private ausüben könnten. Für die Gesundheitsagentur des Landes Niederösterreich gilt das ASchG daher.
* **VwGH 98/02/0180, 28. 6. 2002** (`ECLI:AT:VWGH:2002:1998020180.X03`): Der Schutz gilt auch für Jugendliche, die nur vorübergehend im Betrieb arbeiten, »wie Ferialpraktikanten, Volontäre«.
* **VwGH Ra 2020/02/0015, 25. 6. 2020** (`ECLI:AT:VWGH:2020:RA2020020015.L01`) und 98/02/0234 (22. 10. 1999): Reinigung und Instandhaltung machen einen Ort nur dann zur Baustelle, wenn sie mit Hoch- und Tiefbauarbeiten zusammenhängen.
* **VwGH 96/08/0400, 4. 10. 2001** (`ECLI:AT:VWGH:2001:1996080400.X03`): Eine Baustelle bleibt es, bis auch die abschließende Reinigung fertig ist.
* **VwGH 2012/02/0108, 24. 5. 2013** (`ECLI:AT:VWGH:2013:2012020108.X01`): Zur auswärtigen Arbeitsstelle gehören auch die Bereiche, zu denen jemand bei seiner Arbeit Zugang hat.

## Zweifel

* **Betrieb oder Verwaltung:** Ob Bedienstete von Ländern und Gemeinden in einem Betrieb arbeiten, ist Eingabe des Modells und darf `offen` sein.
* **Landarbeitsgesetz:** § 1 Abs 2 Z 3 nennt noch das Gesetz von 1984. Verweise gelten nach § 128 für die jeweils geltende Fassung. Ob das Landarbeitsgesetz 2021 als solche gilt, ist hier nicht geprüft; in seinem Bereich hat es eigene Schutzregeln.

## Nicht modelliert

* @nicht-modelliert 10008910/p2/abs1/satz3: wer Arbeitgeber ist, hängt vom Vertrag und von der Verantwortung für den Betrieb ab.
* @nicht-modelliert 10008910/p2/abs2: Begriff der Belegschaftsorgane.
* @nicht-modelliert 10008910/p2/abs3/satz2: Zusammenrechnen mehrerer Gebäude.
* @nicht-modelliert 10008910/p2/abs4: Begriff des Arbeitsplatzes.
* @nicht-modelliert 10008910/p2/abs5: Begriff der Arbeitsmittel, kommt mit den §§ 33 bis 39.
* @nicht-modelliert 10008910/p2/abs6: Begriff der Arbeitsstoffe, kommt mit den §§ 40 bis 48.
* @nicht-modelliert 10008910/p2/abs7: Begriff der Gefahrenverhütung und der Gefahren.
* @nicht-modelliert 10008910/p2/abs7a: Gesundheit umfasst auch die psychische Gesundheit.
* @nicht-modelliert 10008910/p2/abs8: Begriff des Standes der Technik.
* @nicht-modelliert 10008910/p2/abs9: sprachliche Gleichstellung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 1, 2, 19 ASchG: für wen der Arbeitnehmerschutz gilt, Arbeitsstätte, Baustelle, auswärtige Arbeitsstelle | `aschg_gilt_fuer`, `putzen_ist_keine_baustelle`, `wohnwagen_als_arbeitsstaette`

namespace AustrianLawLean.ASchG.Geltung

open Grundlagen.Wertung (Wertung)

/-- Wo jemand beschäftigt ist, soweit § 1 unterscheidet. -/
inductive Bereich where
  /-- Private Unternehmen und alles, was unten nicht genannt ist. -/
  | allgemein
  /-- Land, Gemeinde oder Gemeindeverband. `imBetrieb`: Die Arbeit könnten auch Private leisten (Rechtsprechung). -/
  | landOderGemeinde (imBetrieb : Wertung)
  /-- Bund. `dienststelle`: Dienststelle, für die das Bundes-Bedienstetenschutzgesetz gilt. -/
  | bund (dienststelle : Bool)
  | landUndForstwirtschaft
  /-- Hausgehilfen und Hausangestellte in privaten Haushalten. -/
  | privathaushalt
  | heimarbeit
  deriving DecidableEq, Repr

/-- § 1: Gilt das ASchG für die Beschäftigung in diesem Bereich?
    * @key 10008910/p1/abs1
    * @key 10008910/p1/abs2/satz1
    * @key 10008910/p1/abs2/z1
    * @key 10008910/p1/abs2/z2
    * @key 10008910/p1/abs2/z3
    * @key 10008910/p1/abs2/z4
    * @key 10008910/p1/abs2/z5 -/
def gilt : Bereich → Wertung
  | .allgemein => .ja
  | .landOderGemeinde imBetrieb => imBetrieb
  | .bund dienststelle => Wertung.ofBool (!dienststelle)
  | .landUndForstwirtschaft | .privathaushalt | .heimarbeit => .nein

/-- § 2 Abs 1 Satz 1 und 2: Ist jemand Arbeitnehmer im Sinn des ASchG? `arbeitOderAusbildung`: im Rahmen eines Beschäftigungs- oder Ausbildungsverhältnisses tätig. `geistlicherAmtstraeger`: einer gesetzlich anerkannten Kirche oder Religionsgesellschaft.
    * @key 10008910/p2/abs1/satz1
    * @key 10008910/p2/abs1/satz2 -/
def istArbeitnehmer (arbeitOderAusbildung geistlicherAmtstraeger : Bool) : Bool := arbeitOderAusbildung && !geistlicherAmtstraeger

/-- Was an dem Ort gearbeitet wird. -/
inductive Arbeit where
  /-- Hoch- oder Tiefbau: Aushub, Umbau, Abbruch, Sanierung und so weiter. -/
  | bau
  /-- Reinigung, Wartung oder Instandhaltung. `gehoertZuBau`: Sie hängt mit Hoch- oder Tiefbauarbeiten zusammen. -/
  | reinigungOderWartung (gehoertZuBau : Bool)
  | andere
  deriving DecidableEq, Repr

/-- Ort, an dem gearbeitet wird. -/
inductive Ort where
  /-- Gebäude oder Teil davon mit Arbeitsplätzen, oder zu dem man bei der Arbeit Zugang hat. -/
  | gebaeude
  /-- Wohnwagen, Container, Traglufthalle, für Arbeitsplätze vorgesehen. -/
  | wohnwagenOderContainer
  /-- Freifläche auf dem Betriebsgelände, zu der man bei der Arbeit Zugang hat. -/
  | betriebsgelaende
  /-- Jeder andere Ort, etwa beim Kunden oder in einem Verkehrsmittel. -/
  | ausserhalb
  deriving DecidableEq, Repr

inductive Ortsart where
  | arbeitsstaette
  | baustelle
  | auswaertigeArbeitsstelle
  deriving DecidableEq, Repr

/-- § 2 Abs 3, § 19 Abs 1 und 2: Welche Regeln für den Ort gelten. Entschieden wird aus der Sicht dessen, der diese Arbeit macht: Der Umbau eines Büros ist für die Bauarbeiter eine Baustelle.
    * @key 10008910/p2/abs3/satz1
    * @key 10008910/p2/abs3/satz3
    * @key 10008910/p2/abs3/satz4
    * @key 10008910/p2/abs3/satz5
    * @key 10008910/p19/abs1/satz1
    * @key 10008910/p19/abs1/z1
    * @key 10008910/p19/abs1/z2
    * @key 10008910/p19/abs2 -/
def ortsart : Arbeit → Ort → Ortsart
  | .bau, _ | .reinigungOderWartung true, _ => .baustelle
  | _, .ausserhalb => .auswaertigeArbeitsstelle
  | _, _ => .arbeitsstaette

/-- § 19 Abs 3: Gelten die Regeln für Arbeitsstätten (§§ 20 bis 28)? `gottesdienst`: Gebäude, das dem Gottesdienst einer anerkannten Kirche oder Religionsgesellschaft gewidmet ist. `feldOderWald`: Fläche eines land- und forstwirtschaftlichen Betriebs außerhalb der verbauten Fläche.
    * @key 10008910/p19/abs3/satz1
    * @key 10008910/p19/abs3/z1
    * @key 10008910/p19/abs3/z2 -/
def arbeitsstaettenregeln (gottesdienst feldOderWald : Bool) : Bool := !gottesdienst && !feldOderWald

/-- **Für wen:** Für Beschäftigte in privaten Unternehmen gilt das Gesetz. Nicht für Hausangestellte im privaten Haushalt, für Heimarbeit und für die Land- und Forstwirtschaft. Bei Ländern und Gemeinden kommt es darauf an, ob es ein Betrieb ist. -/
theorem aschg_gilt_fuer :
    gilt .allgemein = .ja ∧ gilt .privathaushalt = .nein ∧ gilt .heimarbeit = .nein ∧ gilt .landUndForstwirtschaft = .nein ∧
    gilt (.landOderGemeinde .ja) = .ja ∧ gilt (.landOderGemeinde .nein) = .nein ∧ gilt (.landOderGemeinde .offen) = .offen ∧
    gilt (.bund true) = .nein ∧ gilt (.bund false) = .ja := by decide

/-- **Praktikum und Lehre:** Auch wer in Ausbildung ist, ist geschützt. Ein Pfarrer einer anerkannten Kirche gilt nicht als Arbeitnehmer. -/
theorem praktikanten_sind_geschuetzt : istArbeitnehmer true false = true ∧ istArbeitnehmer true true = false ∧ istArbeitnehmer false false = false := by decide

/-- **Putzen:** Wer ein fertiges Haus putzt, arbeitet nicht auf einer Baustelle. Gehört das Putzen zum Bau, schon. -/
theorem putzen_ist_keine_baustelle :
    ortsart (.reinigungOderWartung false) .ausserhalb = .auswaertigeArbeitsstelle ∧ ortsart (.reinigungOderWartung true) .ausserhalb = .baustelle ∧
    ortsart (.reinigungOderWartung false) .gebaeude = .arbeitsstaette ∧ ortsart .bau .gebaeude = .baustelle := by decide

/-- **Container:** Auch ein Wohnwagen, ein Container oder der Hof des Betriebs ist eine Arbeitsstätte. Beim Kunden ist es eine auswärtige Arbeitsstelle. -/
theorem wohnwagen_als_arbeitsstaette :
    ortsart .andere .wohnwagenOderContainer = .arbeitsstaette ∧ ortsart .andere .betriebsgelaende = .arbeitsstaette ∧ ortsart .andere .ausserhalb = .auswaertigeArbeitsstelle := by decide

/-- **Kirchen und Felder:** Für sie gelten die Regeln über Räume, Fluchtwege und Toiletten in Arbeitsstätten nicht. -/
theorem kirche_ohne_arbeitsstaettenregeln : arbeitsstaettenregeln true false = false ∧ arbeitsstaettenregeln false true = false ∧ arbeitsstaettenregeln false false = true := by decide

end AustrianLawLean.ASchG.Geltung
