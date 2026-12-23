import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.JN.InlaendischeGerichtsbarkeit

/-!
# Gerichtsstand in Ehe- und Partnerschaftssachen (§§ 76 und 76a JN)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): § 76 (`NOR40112805`), § 76a (`NOR40112806`).

Zitate:
* **§ 76 JN:**
  * § 76 Abs 1 Satz 1: „Für Streitigkeiten über die Scheidung, die Aufhebung, die Nichtigerklärung oder die Feststellung des Bestehens oder Nichtbestehens einer Ehe sowie über die Auflösung, die Nichtigerklärung oder die Feststellung des Bestehens oder Nichtbestehens einer eingetragenen Partnerschaft zwischen den Parteien ist das Gericht ausschließlich zuständig, in dessen Sprengel die Parteien ihren gemeinsamen gewöhnlichen Aufenthalt haben oder zuletzt gehabt haben.“
  * § 76 Abs 1 Satz 2: „Hat zur Zeit der Erhebung der Klage keine der Parteien ihren gewöhnlichen Aufenthalt in diesem Sprengel oder haben sie im Inland einen gemeinsamen gewöhnlichen Aufenthalt nicht gehabt, so ist das Gericht ausschließlich zuständig, in dessen Sprengel der gewöhnliche Aufenthalt der beklagten Partei oder, falls ein solcher gewöhnlicher Aufenthalt im Inland fehlt, der gewöhnliche Aufenthalt der klagenden Partei liegt, sonst das Bezirksgericht Innere Stadt Wien.“
  * § 76 Abs 2 Satz 1: „Die inländische Gerichtsbarkeit für die im Abs. 1 genannten Streitigkeiten ist gegeben, wenn“
  * § 76 Abs 2 Z 1: „eine der Parteien die österreichische Staatsbürgerschaft hat oder“
  * § 76 Abs 2 Z 2: „die beklagte Partei, im Fall der Nichtigkeitsklage gegen beide Ehegatten oder beide eingetragenen Partner zumindest eine beklagte Partei, ihren gewöhnlichen Aufenthalt im Inland hat oder“
  * § 76 Abs 2 Z 3: „die klagende Partei ihren gewöhnlichen Aufenthalt im Inland hat und entweder beide Ehegatten oder beide eingetragenen Partner ihren letzten gemeinsamen gewöhnlichen Aufenthalt im Inland gehabt haben oder die klagende Partei staatenlos ist oder zur Zeit der Schließung der Ehe oder der eingetragenen Partnerschaft die österreichische Staatsbürgerschaft gehabt hat.“
  * § 76 Abs 3: „Die inländische Gerichtsbarkeit für Streitigkeiten über die Auflösung oder Nichtigerklärung sowie die Feststellung des Bestehens oder Nichtbestehens einer eingetragenen Partnerschaft ist für in Österreich eingetragene Partnerschaften jedenfalls gegeben.“
* **§ 76a JN:**
  * § 76a Satz 1: „Das Gericht, bei dem eine im § 76 Abs. 1 genannte Streitigkeit anhängig ist oder gleichzeitig anhängig gemacht wird, ist für die aus dem gegenseitigen Verhältnis der Ehegatten oder eingetragenen Partner entspringenden sonstigen Streitigkeiten einschließlich jener über den gesetzlichen Unterhalt (§ 49 Abs. 2 Z 2, 2b und 2d sowie Abs. 3) ausschließlich zuständig.“
  * § 76a Satz 2: „Das gilt nicht, wenn die Verhandlung über die Scheidung, die Aufhebung, die Auflösung, die Nichtigerklärung oder das Bestehen oder Nichtbestehen in erster Instanz bereits geschlossen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** Beide Paragraphen lauten so seit dem 1. Jänner 2010 (EPG, BGBl I Nr. 135/2009; die eingetragene Partnerschaft gibt es ab
diesem Tag). Die Vorfassung des § 76 (`NOR12020855`, 1. Jänner 1987 bis 31. Dezember 2009) regelt dieselbe Reihenfolge und dieselben
drei Ziffern des Abs 2 für die Ehe, ohne Abs 3. § 76a hatte mehrere Vorfassungen (`NOR12020856`, `NOR40057869`, `NOR40105034`), die
sich in den genannten Ziffern des § 49 Abs 2 unterscheiden; nicht modelliert, welche Streitigkeiten darunter fallen.

## Rechtsprechung

Abgefragt am 23. Dezember 2026, Justiz: § 76 (47 Treffer, die ersten 30 gelesen), § 76a (10). Nicht abgefragt: VwGH und VfGH.
* § 76: OGH RS0046577 und RS0046583 (gewöhnlicher Aufenthalt: tatsächlicher Lebensmittelpunkt, kein Bleibewille), RS0046586 (mehrere
  letzte gewöhnliche Aufenthalte sind möglich), RS0113165 und RS0113166 (für die Ehenichtigkeitsklage des Staatsanwalts gilt Abs 1
  nicht, zuständig ist das Gericht am allgemeinen Gerichtsstand des beklagten Ehegatten, für den anderen die Streitgenossenschaft
  nach § 93 Abs 1; RS0113165 geht damit ausdrücklich von RS0112136 ab, das das Bezirksgericht Innere Stadt Wien nannte),
  RS0119390 (die Wiederaufnahme wegen des Verschuldens ist keine Klage über die Scheidung). `gerichtsstand76` folgt RS0113165
  (`nichtNachParagraph76`).
* § 76a: OGH RS0046499 und RS0044093 (das ‚gegenseitige Verhältnis‘ bestimmt sich abstrakt nach den Rechtsbeziehungen der
  Ehegatten), RS0111895 (ist die neue Klage am Tag des Schlusses der Verhandlung eingelangt, gilt § 76a nicht), RS0046225 (§ 76a
  regelt nur die örtliche Zuständigkeit, nicht die internationale).

## Befunde

* Fehlt ein inländischer gewöhnlicher Aufenthalt beider Parteien, bleibt das Bezirksgericht Innere Stadt Wien
  (`jnInnereStadtAlsLetzter`), auch wenn die inländische Gerichtsbarkeit nur auf der Staatsbürgerschaft beruht.

**Annahmen:**
* ‚Gewöhnlicher Aufenthalt‘ und die Sprengel sind Eingaben.
* Gerichtsstand und inländische Gerichtsbarkeit sind getrennte Fragen; Unionsrecht und Staatsverträge zur internationalen
  Zuständigkeit (in Ehesachen insbesondere Verordnungen der EU) können vorgehen; ob das zutrifft, ist die Eingabe `vorrang` und
  wurde nicht geprüft.

## Nicht modelliert

* Die Brüssel-Verordnungen und Staatsverträge.
* § 76b und das Außerstreitverfahren (§ 114a JN, RS0124839).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 76 und 76a JN, OGH RS0046586, RS0113165, RS0111895 | `jnInnereStadtAlsLetzter`, `jnPartnerschaftInOesterreich`, `jnVerhandlungGeschlossen`

namespace AustrianLawLean.JN.Ehegerichtsstand

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.JN.InlaendischeGerichtsbarkeit (Gerichtsbarkeit)

/-- Die Lage bei Erhebung der Klage nach § 76 Abs 1. Alle Sprengel sind inländisch. -/
structure Ehelage where
  /-- Die Ehenichtigkeitsklage des Staatsanwalts (RS0113165). -/
  klageDesStaatsanwalts : Bool
  /-- Die (letzten) gemeinsamen gewöhnlichen Aufenthalte im Inland (RS0046586: mehrere möglich). -/
  gemeinsame : List Nat
  /-- Gewöhnliche Aufenthalte der beiden Parteien im Inland zur Zeit der Klage. -/
  beklagte : List Nat
  klagende : List Nat

/-- Das zuständige Gericht. -/
inductive Zustaendiges where
  /-- Die Gerichte in diesen Sprengeln, unter denen die klagende Partei wählen kann. -/
  | sprengel (s : List Nat)
  | innereStadtWien
  /-- § 76 Abs 1 gilt nicht; es zählt der allgemeine Gerichtsstand der beklagten Ehegatten. -/
  | nichtNachParagraph76
  deriving DecidableEq, Repr

/-- § 76 Abs 1: Zuerst die gemeinsamen Aufenthaltssprengel, in denen noch eine Partei ihren gewöhnlichen Aufenthalt hat (Satz 1);
sonst der Aufenthalt der beklagten, dann der klagenden Partei, sonst das Bezirksgericht Innere Stadt Wien (Satz 2).
@key p76/abs1/satz1
@key p76/abs1/satz2 -/
def gerichtsstand76 (l : Ehelage) : Zustaendiges :=
  if l.klageDesStaatsanwalts then .nichtNachParagraph76
  else
    let erste := l.gemeinsame.filter fun s => l.beklagte.contains s || l.klagende.contains s
    if erste ≠ [] then .sprengel erste
    else if l.beklagte ≠ [] then .sprengel l.beklagte
    else if l.klagende ≠ [] then .sprengel l.klagende
    else .innereStadtWien

theorem jnInnereStadtAlsLetzter (g : List Nat) : gerichtsstand76 ⟨false, g, [], []⟩ = .innereStadtWien := by
  simp [gerichtsstand76]

/-- Die Umstände für die inländische Gerichtsbarkeit (§ 76 Abs 2 und 3). -/
structure Inlandsbezug where
  parteiOesterreicher : Bool
  /-- Die beklagte Partei (bei der Nichtigkeitsklage gegen beide zumindest eine) hat ihren gewöhnlichen Aufenthalt im Inland. -/
  beklagteImInland : Bool
  klaegerImInland : Bool
  /-- Beide haben ihren letzten gemeinsamen gewöhnlichen Aufenthalt im Inland gehabt. -/
  letzterGemeinsamerImInland : Bool
  klaegerStaatenlos : Bool
  klaegerOesterreicherBeiSchliessung : Bool
  /-- Eine in Österreich eingetragene Partnerschaft: Streit über Auflösung, Nichtigerklärung oder Bestehen (Abs 3). -/
  inOesterreichEingetragenePartnerschaft : Bool

/-- § 76 Abs 2 und 3: Besteht die inländische Gerichtsbarkeit für die Streitigkeiten des Abs 1? `vorrang`: Unionsrecht (in Ehesachen
etwa die Verordnung Brüssel IIb) oder ein Übereinkommen regelt die Frage; dann `nachVorrangigemRecht` (wie in
`JN.InlaendischeGerichtsbarkeit.gerichtsbarkeit`). Sonst `besteht` in einem der Fälle der Ziffern 1 bis 3 oder des Abs 3, sonst
`nichtNachDiesemAbsatz` (§ 76 begründet sie nicht; andere Quellen können eine Gerichtsbarkeit geben).
@key p76/abs2/satz1
@key p76/abs2/z1
@key p76/abs2/z2
@key p76/abs2/z3
@key p76/abs3 -/
def inlandsgerichtsbarkeit76 (i : Inlandsbezug) (vorrang : Bool) : Gerichtsbarkeit :=
  if vorrang then .nachVorrangigemRecht
  else if i.inOesterreichEingetragenePartnerschaft || i.parteiOesterreicher || i.beklagteImInland
      || (i.klaegerImInland && (i.letzterGemeinsamerImInland || i.klaegerStaatenlos || i.klaegerOesterreicherBeiSchliessung))
  then .besteht else .nichtNachDiesemAbsatz

theorem jnPartnerschaftInOesterreich (i : Inlandsbezug) (h : i.inOesterreichEingetragenePartnerschaft = true) :
    inlandsgerichtsbarkeit76 i false = .besteht := by simp [inlandsgerichtsbarkeit76, h]

/-- Regelt Unionsrecht oder ein Übereinkommen die Frage, gibt § 76 Abs 2 keine Antwort, auch bei österreichischer Staatsbürgerschaft. -/
theorem jnEheVorrangigesRecht (i : Inlandsbezug) : inlandsgerichtsbarkeit76 i true = .nachVorrangigemRecht := by
  simp [inlandsgerichtsbarkeit76]

/-- Die sonstige Streitigkeit aus dem gegenseitigen Verhältnis (§ 76a). -/
structure Annex where
  /-- Aus dem gegenseitigen Verhältnis der Ehegatten oder Partner, einschließlich des gesetzlichen Unterhalts. -/
  ausDemGegenseitigenVerhaeltnis : Bool
  /-- Eine Streitigkeit nach § 76 Abs 1 ist anhängig oder wird gleichzeitig anhängig gemacht. -/
  hauptstreitAnhaengigOderGleichzeitig : Bool
  /-- Sprengel des Gerichts des Hauptstreits. -/
  gerichtDesHauptstreits : Nat
  /-- Tag, an dem die Verhandlung des Hauptstreits in erster Instanz geschlossen wurde. -/
  verhandlungSchluss : Option Datum
  /-- Tag des Einlangens der neuen Klage. -/
  eingang : Datum

/-- § 76a: `some`: das Gericht des Hauptstreits ist ausschließlich zuständig. `none`: nicht nach § 76a, auch wenn die Verhandlung
schon geschlossen ist (Satz 2; am selben Tag genügt, RS0111895).
@key p76a/t1/satz1
@key p76a/t1/satz2 -/
def ausschliesslich76a (a : Annex) : Option Nat :=
  if !(a.ausDemGegenseitigenVerhaeltnis && a.hauptstreitAnhaengigOderGleichzeitig) then none
  else match a.verhandlungSchluss with
    | some s => if Datum.le s a.eingang then none else some a.gerichtDesHauptstreits
    | none => some a.gerichtDesHauptstreits

theorem jnVerhandlungGeschlossen (s : Datum) (a : Annex) (h : a.verhandlungSchluss = some s) (hl : Datum.le s a.eingang = true) :
    ausschliesslich76a a = none := by
  unfold ausschliesslich76a
  rw [h]
  split <;> simp [hl]

theorem jnEhegerichtsstandBeispiele :
    gerichtsstand76 ⟨false, [1, 2], [2], [3]⟩ = .sprengel [2] ∧ gerichtsstand76 ⟨false, [1], [2], [3]⟩ = .sprengel [2] ∧
      gerichtsstand76 ⟨false, [1], [2], [1]⟩ = .sprengel [1] ∧
      gerichtsstand76 ⟨false, [1], [], [3]⟩ = .sprengel [3] ∧ gerichtsstand76 ⟨false, [], [2], [3]⟩ = .sprengel [2] ∧
      gerichtsstand76 ⟨false, [1], [], [1]⟩ = .sprengel [1] ∧ gerichtsstand76 ⟨true, [1], [1], [1]⟩ = .nichtNachParagraph76 ∧
      inlandsgerichtsbarkeit76 ⟨true, false, false, false, false, false, false⟩ false = .besteht ∧
      inlandsgerichtsbarkeit76 ⟨false, true, false, false, false, false, false⟩ false = .besteht ∧
      inlandsgerichtsbarkeit76 ⟨false, false, true, true, false, false, false⟩ false = .besteht ∧
      inlandsgerichtsbarkeit76 ⟨false, false, true, false, true, false, false⟩ false = .besteht ∧
      inlandsgerichtsbarkeit76 ⟨false, false, true, false, false, true, false⟩ false = .besteht ∧
      inlandsgerichtsbarkeit76 ⟨false, false, true, false, false, false, false⟩ false = .nichtNachDiesemAbsatz ∧
      inlandsgerichtsbarkeit76 ⟨false, false, false, true, true, true, false⟩ false = .nichtNachDiesemAbsatz ∧
      inlandsgerichtsbarkeit76 ⟨true, true, true, true, true, true, true⟩ true = .nachVorrangigemRecht ∧
      ausschliesslich76a ⟨true, true, 4, some ⟨2026, 5, 2⟩, ⟨2026, 5, 1⟩⟩ = some 4 ∧
      ausschliesslich76a ⟨true, true, 4, some ⟨2026, 5, 2⟩, ⟨2026, 5, 2⟩⟩ = none ∧
      ausschliesslich76a ⟨true, true, 4, none, ⟨2026, 5, 2⟩⟩ = some 4 ∧
      ausschliesslich76a ⟨false, true, 4, none, ⟨2026, 5, 2⟩⟩ = none ∧
      ausschliesslich76a ⟨true, false, 4, none, ⟨2026, 5, 2⟩⟩ = none := by decide

end AustrianLawLean.JN.Ehegerichtsstand
