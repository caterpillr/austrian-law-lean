import AustrianLawLean.ASchG.ArbeitsstoffeErsetzen

/-!
# Schutz vor gefährlichen Stoffen, Kennzeichnung und Lagerung (§§ 43, 44 ASchG)

Fassung: RIS, ArbeitnehmerInnenschutzgesetz (Gesetzesnummer `10008910`), geltende Fassung am 28. Dezember 2026. § 43 (`NOR40170194`), § 44 (`NOR40170195`).

Dazu aus der Grenzwerteverordnung 2025 (BGBl. II Nr. 253/2001): § 11 (`NOR40020037`). Aus der Verordnung biologische Arbeitsstoffe (BGBl. II Nr. 237/1998): § 5 (`NOR12115744`).

* **Reihenfolge:** zuerst wenig Stoff, wenige Leute und kurze Zeit. Dann Dämpfe dort absaugen, wo sie entstehen. Gelingt das nicht vollständig, kommt das Lüften dazu. Maske und Handschuhe kommen erst, wenn das nicht reicht.
* **Geschlossenes System:** Krebserzeugende und ähnlich gefährliche Stoffe dürfen nur darin verwendet werden, wenn das technisch möglich ist.
* **Kennzeichnung:** Behälter und sichtbare Rohre mit gefährlichen Stoffen müssen gut sichtbar beschriftet sein. Ohne Kennzeichnung darf der Stoff nicht verwendet werden.
* **Impfung:** Besteht ein Risiko durch Keime, gegen die es einen wirksamen Impfstoff gibt, muss der Arbeitgeber die Impfung anbieten.
* **Seit wann:** beide Paragrafen gelten in dieser Fassung seit 1. Juni 2015. Frühere Zeiten sind nicht geprüft.

## Rechtsprechung

Gesucht am 28. Dezember 2026 (nur Rechtssätze): VwGH, OGH und VfGH zu `ASchG §43` und `§44`. Der eine Treffer beim VwGH (96/04/0160) steht bei `ASchG.Arbeitsstoffe`.

## Zweifel

* **Kennzeichnung nicht möglich:** § 44 Abs 2 erlaubt dann Information und Unterweisung statt der Beschriftung. Abs 5 verbietet aber jeden Stoff, der „nicht gemäß Abs. 2 gekennzeichnet“ ist. Ob die Ausnahme auch für Abs 5 gilt, ist `offen`.
* **Krebsverdacht (Kategorie 2):** Geschlossenes System und Zutrittsverbot gelten dafür nicht (§ 11 der Grenzwerteverordnung).
* **Zutritt bei anderen Stoffen:** § 44 Abs 4 nennt nur krebserzeugende und ähnlich gefährliche Stoffe. Bei anderen, etwa Sprengstoff, können andere Vorschriften den Zutritt verbieten. Sie sind nicht geprüft, das Ergebnis ist `offen`.

## Nicht modelliert

* @nicht-modelliert 10008910/p43/abs2/z4: Verfahren so gestalten, dass niemand mit dem Stoff in Kontakt kommt, soweit technisch möglich.
* @nicht-modelliert 10008910/p43/abs4/satz1: Sicherheitsvorkehrungen bei biologischen Stoffen.
* @nicht-modelliert 10008910/p44/abs1: sichere Verpackung.
* @nicht-modelliert 10008910/p44/abs3/satz1: Schutzmaßnahmen bei der Lagerung.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 43, 44 ASchG: erst absaugen und lüften, dann Schutzmaske, Kennzeichnung von Behältern und Lagern | `maske_erst_zuletzt`, `teilweise_absaugen_und_lueften`, `ohne_kennzeichnung_nicht_verwenden`, `impfung_anbieten`

namespace AustrianLawLean.ASchG.ArbeitsstoffeSchutz

open Grundlagen.Wertung (Wertung)
open ArbeitsstoffeErsetzen (Stoffart streng)

/-- § 43 Abs 1 mit § 11 der Grenzwerteverordnung: Muss der Stoff in einem geschlossenen System verwendet werden? `moeglich`: nach Art der Arbeit und Stand der Technik möglich.
    * @key 10008910/p43/abs1 -/
def geschlossenesSystem (s : Stoffart) (moeglich : Wertung) : Wertung := Wertung.und (Wertung.ofBool (streng s)) moeglich

/-- Lage an einem Arbeitsplatz mit gefährlichen Stoffen. -/
structure Lage where
  /-- Menge, Zahl der Beschäftigten sowie Dauer und Stärke der Einwirkung sind auf das unbedingt Nötige beschränkt. -/
  aufDasNoetigsteBeschraenkt : Wertung
  /-- Trotz dieser Maßnahmen werden gefährliche Gase, Dämpfe oder Schwebstoffe frei. -/
  wirdFrei : Wertung
  /-- Sie lassen sich nach dem Stand der Technik an der Austrittsstelle erfassen (absaugen), wenigstens zum Teil. -/
  absaugenMoeglich : Wertung
  /-- Das Absaugen erfasst sie vollständig. -/
  vollstaendigErfasst : Wertung
  /-- Alle technischen Maßnahmen zusammen schützen ausreichend. -/
  technischAusreichend : Wertung
  deriving DecidableEq, Repr

/-- Maßnahmen nach der Rangordnung des § 43 Abs 2. -/
inductive Massnahme where
  | beschraenken
  | absaugen
  | lueften
  /-- Maske, Handschuhe, Schutzanzug. -/
  | schutzausruestung
  deriving DecidableEq, Repr

/-- § 43 Abs 2: Ist diese Maßnahme (noch) zu treffen? Lüften ersetzt das Absaugen nicht, sondern kommt dazu (Z 6).
    * @key 10008910/p43/abs2/satz1
    * @key 10008910/p43/abs2/z1
    * @key 10008910/p43/abs2/z2
    * @key 10008910/p43/abs2/z3
    * @key 10008910/p43/abs2/z5
    * @key 10008910/p43/abs2/z6
    * @key 10008910/p43/abs2/z7 -/
def zuTreffen (l : Lage) : Massnahme → Wertung
  | .beschraenken => l.aufDasNoetigsteBeschraenkt.nicht
  | .absaugen => Wertung.und l.wirdFrei l.absaugenMoeglich
  | .lueften => Wertung.und l.wirdFrei (Wertung.und l.absaugenMoeglich l.vollstaendigErfasst).nicht
  | .schutzausruestung => l.technischAusreichend.nicht

/-- § 43 Abs 3: Ist bei Wartung oder Reinigung mit stark erhöhter Belastung genug getan?
    * @key 10008910/p43/abs3 -/
def sonderarbeitOk (technikAusgeschoepft dauerKurz schutzausruestung nurNoetigeLeute : Bool) : Bool :=
  technikAusgeschoepft && dauerKurz && schutzausruestung && nurNoetigeLeute

/-- § 43 Abs 4 Satz 2 mit § 5 Abs 4 der Verordnung biologische Arbeitsstoffe: Muss der Arbeitgeber eine Impfung anbieten? `risiko`: Die Ermittlung ergibt ein Risiko durch einen Keim.
    * @key 10008910/p43/abs4/satz2 -/
def impfungAnbieten (risiko : Wertung) (wirksamerImpfstoff : Bool) : Wertung := Wertung.und (Wertung.ofBool wirksamerImpfstoff) risiko

/-- § 44 Abs 2 und 5: Ist die Verwendung eines gefährlichen Stoffs verboten, weil der Behälter nicht gekennzeichnet ist? `nein` heißt nur, dass dieses Verbot nicht greift. Der Stoff kann aus anderen Gründen verboten sein, etwa nach § 42. `kennzeichnungMoeglich`: Stoff und Arbeitsvorgang lassen eine Beschriftung zu. `andersInformiert`: Die Beschäftigten sind auf andere Weise ausreichend informiert und unterwiesen.
    * @key 10008910/p44/abs2
    * @key 10008910/p44/abs5 -/
def verbotOhneKennzeichnung (gekennzeichnet kennzeichnungMoeglich andersInformiert : Bool) : Wertung :=
  if gekennzeichnet then .nein else if !kennzeichnungMoeglich && andersInformiert then .offen else .ja

/-- § 44 Abs 3 Satz 2: Muss ein Lagerraum oder Schrank am Zugang gekennzeichnet sein?
    * @key 10008910/p44/abs3/satz2 -/
def lagerKennzeichnen (erheblicheMenge behaelterAusreichendGekennzeichnet : Wertung) : Wertung := Wertung.und erheblicheMenge behaelterAusreichendGekennzeichnet.nicht

/-- § 44 Abs 4 mit § 11 der Grenzwerteverordnung: Muss der Arbeitgeber diese Beschäftigten vom Bereich fernhalten? Bei Stoffen, die Abs 4 nicht nennt, ist das für Unbefugte `offen`. Für Befugte gilt dieses Verbot nicht.
    * @key 10008910/p44/abs4 -/
def zutrittsverbot (s : Stoffart) (befugt : Bool) : Wertung := if befugt then .nein else if streng s then .ja else .offen

/-- **Maske zuletzt:** Reichen Absaugung und Lüftung, braucht es keine Schutzausrüstung. -/
theorem maske_erst_zuletzt :
    zuTreffen ⟨.ja, .ja, .ja, .ja, .ja⟩ .absaugen = .ja ∧ zuTreffen ⟨.ja, .ja, .ja, .ja, .ja⟩ .lueften = .nein ∧ zuTreffen ⟨.ja, .ja, .ja, .ja, .ja⟩ .schutzausruestung = .nein ∧
    zuTreffen ⟨.ja, .ja, .nein, .nein, .nein⟩ .absaugen = .nein ∧ zuTreffen ⟨.ja, .ja, .nein, .nein, .nein⟩ .lueften = .ja ∧ zuTreffen ⟨.ja, .ja, .nein, .nein, .nein⟩ .schutzausruestung = .ja ∧
    zuTreffen ⟨.ja, .nein, .ja, .ja, .ja⟩ .absaugen = .nein ∧ zuTreffen ⟨.ja, .nein, .nein, .nein, .ja⟩ .lueften = .nein ∧
    zuTreffen ⟨.nein, .nein, .ja, .ja, .ja⟩ .beschraenken = .ja ∧ zuTreffen ⟨.ja, .nein, .ja, .ja, .ja⟩ .beschraenken = .nein := by decide

/-- **Nur teilweise absaugbar:** Dann ist trotzdem abzusaugen, was geht, und zusätzlich zu lüften. -/
theorem teilweise_absaugen_und_lueften :
    zuTreffen ⟨.ja, .ja, .ja, .nein, .ja⟩ .absaugen = .ja ∧ zuTreffen ⟨.ja, .ja, .ja, .nein, .ja⟩ .lueften = .ja ∧ zuTreffen ⟨.ja, .ja, .ja, .offen, .ja⟩ .lueften = .offen := by decide

/-- **Geschlossenes System:** Pflicht für krebserzeugende Stoffe, wenn es technisch geht. Nicht für Stoffe unter bloßem Krebsverdacht. -/
theorem krebserzeugend_nur_geschlossen :
    geschlossenesSystem .krebserzeugend .ja = .ja ∧ geschlossenesSystem .krebserzeugend .nein = .nein ∧ geschlossenesSystem (.biologisch .drei) .offen = .offen ∧ geschlossenesSystem .krebsverdacht .ja = .nein := by decide

/-- **Putzen im Tank:** Bei besonders belastenden Arbeiten müssen alle vier Bedingungen erfüllt sein. -/
theorem sonderarbeit_vier_bedingungen :
    sonderarbeitOk true true true true = true ∧ sonderarbeitOk false true true true = false ∧ sonderarbeitOk true false true true = false ∧ sonderarbeitOk true true false true = false ∧ sonderarbeitOk true true true false = false := by decide

/-- **Impfung:** Anzubieten ist sie, wenn ein Risiko besteht und es einen wirksamen Impfstoff gibt. -/
theorem impfung_anbieten : impfungAnbieten .ja true = .ja ∧ impfungAnbieten .ja false = .nein ∧ impfungAnbieten .nein true = .nein ∧ impfungAnbieten .offen true = .offen := by decide

/-- **Ohne Kennzeichnung nicht verwenden:** Säure in einer unbeschrifteten Flasche ist tabu. Lässt sich ein Behälter nicht beschriften, ist die Rechtslage offen. -/
theorem ohne_kennzeichnung_nicht_verwenden :
    verbotOhneKennzeichnung true true false = .nein ∧ verbotOhneKennzeichnung false true true = .ja ∧ verbotOhneKennzeichnung false false false = .ja ∧ verbotOhneKennzeichnung false false true = .offen := by decide

/-- **Lager:** Bei größeren Mengen muss die Tür beschriftet sein, außer die Behälter sind es schon. -/
theorem lager_kennzeichnen : lagerKennzeichnen .ja .nein = .ja ∧ lagerKennzeichnen .ja .ja = .nein ∧ lagerKennzeichnen .nein .nein = .nein := by decide

/-- **Zutritt:** Wo krebserzeugende Stoffe verwendet werden, dürfen nur Befugte hinein. Bei anderen gefährlichen Stoffen ist das offen. -/
theorem zutritt_nur_befugte :
    zutrittsverbot .krebserzeugend false = .ja ∧ zutrittsverbot .krebserzeugend true = .nein ∧ zutrittsverbot .andererGefaehrlicher false = .offen ∧ zutrittsverbot .krebsverdacht false = .offen := by decide

end AustrianLawLean.ASchG.ArbeitsstoffeSchutz
