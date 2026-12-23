import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Strafzeit

/-!
# Entwöhnungsbehandlung und zwangsweise Untersuchung, Heilbehandlung und Ernährung (§§ 68a, 69 StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 68a (`NOR12028228`), § 69 (`NOR40281207`). Die Änderung des § 69 zum 1. November 2026 (§ 181 Abs 34) betrifft im gelesenen Vergleich
mit `NOR40203098` nur die Bezeichnung des Ministeriums.

Zitate:
* **§ 68a StVG:**
  * § 68a Abs 1 Satz 1: „Ein Strafgefangener ist einer Entwöhnungsbehandlung zu unterziehen,“
  * § 68a Abs 1 lit a: „wenn nach der Erklärung des Anstaltsarztes der Strafgefangene dem Mißbrauch eines berauschenden Mittels oder Suchtmittels ergeben ist und die Behandlung im Hinblick auf die Dauer der Strafzeit zweckmäßig ist oder“
  * § 68a Abs 1 lit b: „wenn die Strafzeit mehr als zwei Jahre beträgt und nur aus diesem Grund von einer Einweisung in eine Anstalt für entwöhnungsbedürftige Rechtsbrecher (§ 22 des Strafgesetzbuches) abgesehen worden ist.“
  * § 68a Abs 2: „Von der Einleitung oder Fortsetzung einer Entwöhnungsbehandlung ist abzusehen, wenn der Versuch einer solchen Behandlung von vornherein aussichtslos erscheint oder ihre Fortsetzung keinen Erfolg verspräche.“
* **§ 69 StVG:**
  * § 69 Abs 1 Satz 1: „Verweigert ein Strafgefangener trotz Belehrung die Mitwirkung an einer nach den Umständen des Falles unbedingt erforderlichen ärztlichen Untersuchung oder Heilbehandlung, so ist er diesen Maßnahmen zwangsweise zu unterwerfen, soweit dies nicht mit Lebensgefahr verbunden und ihm auch sonst zumutbar ist.“
  * § 69 Abs 1 Satz 2: „Einer unzumutbaren Untersuchung oder Heilbehandlung steht jeder Eingriff gleich, der nach seinen äußeren Merkmalen als schwere Körperverletzung (§ 84 Abs. 1 des Strafgesetzbuches) zu beurteilen wäre.“
  * § 69 Abs 1 Satz 3: „Sofern nicht Gefahr im Verzug ist, muß vor jeder Anordnung einer zwangsweisen Untersuchung oder Heilbehandlung die Genehmigung des Bundesministeriums für Justiz eingeholt werden.“
  * § 69 Abs 2 Satz 1: „Verweigert ein Strafgefangener beharrlich die Aufnahme von Nahrung, so ist er ärztlich zu beobachten.“
  * § 69 Abs 2 Satz 2: „Sobald es erforderlich ist, ist er nach Anordnung und unter Aufsicht des Arztes zwangsweise zu ernähren.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz (höchstens 30 je Bestimmung: § 68a 1 Treffer, § 69 0), VwGH (nur Rechtssätze: je 0) und VfGH (§ 69 1, zurückgewiesen, ohne Entscheidung in der Sache).
* **§ 68a, OGH RS0088389:** Das unterbliebene Absehen von einer Anstaltsunterbringung (§ 22 Abs 2 StGB) kann dem Verurteilten auch wegen § 68a Abs 1 lit b zum Nachteil gereichen (im Rechtssatz als ‚§ 68 Abs 1 lit b‘ bezeichnet).

## Spannungen

**Wortlautfragen:**
* § 69 Abs 2: Die Genehmigung nach Abs 1 Satz 3 nennt Abs 2 nicht; ob sie auch vor einer Zwangsernährung nötig ist, sagt der Wortlaut nicht (das Modell rechnet dazu nichts).

## Befunde

* **Jede Schranke der Zwangsbehandlung einzeln (`stvgZwangsbehandlungSchranken`):** Belehrung, unbedingte Erforderlichkeit, keine Lebensgefahr, Zumutbarkeit und keine schwere Körperverletzung; fehlt eine, gibt § 69 Abs 1 keine Pflicht.
* **Genehmigung entfällt bei Gefahr im Verzug (`stvgGenehmigungGrenzen`).**

**Annahmen:** Ob die Verweigerung ‚trotz Belehrung‘ erfolgt, die Maßnahme ‚unbedingt erforderlich‘ und zumutbar ist und die Behandlung aussichtslos erscheint, sind Wertungen. Die europäische Menschenrechtsrechtsprechung zur Zwangsernährung wurde hier nicht geprüft.

## Nicht modelliert

* Die Genehmigung selbst und die Frage, welche Eingriffe nach § 84 Abs 1 StGB schwere Körperverletzungen sind.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 68a, 69 StVG (Entwöhnungsbehandlung, Zwangsbehandlung und Zwangsernährung), OGH RS0088389 | `stvgEntwoehnungGrenzen`, `stvgZwangsbehandlungSchranken`, `stvgGenehmigungGrenzen`

namespace AustrianLawLean.StVG.Zwangsbehandlung

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge)
open AustrianLawLean.StVG.Strafzeit (Strafzeit)

/-! ## § 68a: Entwöhnungsbehandlung -/

/-- § 68a Abs 1 lit a oder b mit dem Absehen nach Abs 2. lit a: Erklärung des Anstaltsarztes über den Mißbrauch und Zweckmäßigkeit im Hinblick auf die Strafzeit. lit b: Strafzeit über zwei Jahre und nur aus diesem Grund keine Einweisung nach § 22 StGB.
@key p68a/abs1/satz1
@key p68a/abs1/lita
@key p68a/abs1/litb
@key p68a/abs2 -/
def entwoehnungsbehandlung (arztErklaertMissbrauch zweckmaessigImHinblickAufStrafzeit nurWegenStrafzeitKeineEinweisung aussichtslosOderOhneErfolg : Wertung) (strafzeit : Strafzeit) : Folge :=
  Folge.wenn (Wertung.und
    (Wertung.oder (Wertung.und arztErklaertMissbrauch zweckmaessigImHinblickAufStrafzeit)
      (Wertung.und (Wertung.ofBool (strafzeit.uebersteigt 24)) nurWegenStrafzeitKeineEinweisung))
    (Wertung.nicht aussichtslosOderOhneErfolg))

/-! ## § 69 Abs 1: Zwangsweise Untersuchung und Heilbehandlung -/

/-- § 69 Abs 1 Satz 1 und 2: Wer trotz Belehrung die Mitwirkung an einer unbedingt erforderlichen Untersuchung oder Heilbehandlung verweigert, ist ihr zwangsweise zu unterwerfen, soweit keine Lebensgefahr und auch sonst zumutbar. Ein Eingriff, der nach seinen äußeren Merkmalen eine schwere Körperverletzung wäre, gilt als unzumutbar.
@key p69/abs1/satz1
@key p69/abs1/satz2 -/
def zwangsweiseBehandlung (verweigert trotzBelehrung unbedingtErforderlich mitLebensgefahrVerbunden sonstZumutbar waereSchwereKoerperverletzung : Wertung) : Folge :=
  Folge.wenn (Wertung.und verweigert (Wertung.und trotzBelehrung (Wertung.und unbedingtErforderlich
    (Wertung.und (Wertung.nicht mitLebensgefahrVerbunden) (Wertung.und sonstZumutbar (Wertung.nicht waereSchwereKoerperverletzung))))))

/-- § 69 Abs 1 Satz 3: Außer bei Gefahr im Verzug ist vor jeder Anordnung die Genehmigung des Justizministeriums einzuholen.
@key p69/abs1/satz3 -/
def genehmigungVorher (gefahrImVerzug : Wertung) : Folge := Folge.wenn (Wertung.nicht gefahrImVerzug)

/-- § 69 Abs 1 Satz 3: Darf die Anordnung ergehen? Ohne Genehmigung nur bei Gefahr im Verzug. -/
def anordnungOhneGenehmigungZulaessig (genehmigt : Bool) (gefahrImVerzug : Wertung) : Folge :=
  Folge.nurWenn (Wertung.oder (Wertung.ofBool genehmigt) gefahrImVerzug)

/-! ## § 69 Abs 2: Nahrungsverweigerung -/

/-- § 69 Abs 2 Satz 1: Bei beharrlicher Verweigerung der Nahrung ist ärztlich zu beobachten.
@key p69/abs2/satz1 -/
def aerztlicheBeobachtung (verweigertBeharrlich : Wertung) : Folge := Folge.wenn verweigertBeharrlich

/-- § 69 Abs 2 Satz 2: Sobald es erforderlich ist, ist zwangsweise zu ernähren, aber nur nach Anordnung und unter Aufsicht des Arztes.
@key p69/abs2/satz2 -/
def zwangsernaehrung (verweigertBeharrlich erforderlich : Wertung) (anordnungDesArztes unterAufsichtDesArztes : Bool) : Folge :=
  Folge.wenn (Wertung.und (Wertung.und verweigertBeharrlich erforderlich) (Wertung.ofBool (anordnungDesArztes && unterAufsichtDesArztes)))

/-! ## Grenzfälle -/

/-- § 68a: lit a und lit b je für sich; bei genau zwei Jahren genügt lit b nicht; Aussichtslosigkeit geht vor. -/
theorem stvgEntwoehnungGrenzen :
    entwoehnungsbehandlung .ja .ja .nein .nein ⟨12, 0⟩ = .besteht ∧ entwoehnungsbehandlung .ja .nein .nein .nein ⟨12, 0⟩ = .ausgeschlossen
      ∧ entwoehnungsbehandlung .nein .nein .ja .nein ⟨24, 0⟩ = .ausgeschlossen ∧ entwoehnungsbehandlung .nein .nein .ja .nein ⟨24, 1⟩ = .besteht
      ∧ entwoehnungsbehandlung .nein .nein .nein .nein ⟨36, 0⟩ = .ausgeschlossen ∧ entwoehnungsbehandlung .ja .ja .ja .ja ⟨36, 0⟩ = .ausgeschlossen
      ∧ entwoehnungsbehandlung .ja .ja .nein .offen ⟨36, 0⟩ = .offen := by decide

/-- § 69 Abs 1: Jede Schranke einzeln schließt die Pflicht aus. -/
theorem stvgZwangsbehandlungSchranken :
    zwangsweiseBehandlung .ja .ja .ja .nein .ja .nein = .besteht
      ∧ zwangsweiseBehandlung .nein .ja .ja .nein .ja .nein = .ausgeschlossen ∧ zwangsweiseBehandlung .ja .nein .ja .nein .ja .nein = .ausgeschlossen
      ∧ zwangsweiseBehandlung .ja .ja .nein .nein .ja .nein = .ausgeschlossen ∧ zwangsweiseBehandlung .ja .ja .ja .ja .ja .nein = .ausgeschlossen
      ∧ zwangsweiseBehandlung .ja .ja .ja .nein .nein .nein = .ausgeschlossen ∧ zwangsweiseBehandlung .ja .ja .ja .nein .ja .ja = .ausgeschlossen
      ∧ zwangsweiseBehandlung .ja .ja .ja .offen .ja .nein = .offen := by decide

/-- § 69 Abs 1 Satz 3 und Abs 2: Genehmigung, Gefahr im Verzug, Stufen. -/
theorem stvgGenehmigungGrenzen :
    genehmigungVorher .nein = .besteht ∧ genehmigungVorher .ja = .ausgeschlossen
      ∧ anordnungOhneGenehmigungZulaessig false .nein = .ausgeschlossen ∧ anordnungOhneGenehmigungZulaessig false .ja = .nichtAusgeschlossen
      ∧ anordnungOhneGenehmigungZulaessig true .nein = .nichtAusgeschlossen
      ∧ aerztlicheBeobachtung .ja = .besteht ∧ aerztlicheBeobachtung .nein = .ausgeschlossen
      ∧ zwangsernaehrung .ja .ja true true = .besteht ∧ zwangsernaehrung .ja .nein true true = .ausgeschlossen
      ∧ zwangsernaehrung .ja .ja false true = .ausgeschlossen ∧ zwangsernaehrung .ja .ja true false = .ausgeschlossen
      ∧ zwangsernaehrung .nein .ja true true = .ausgeschlossen := by decide

end AustrianLawLean.StVG.Zwangsbehandlung
