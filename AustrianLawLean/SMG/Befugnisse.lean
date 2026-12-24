import AustrianLawLean.SMG.Geltung
import AustrianLawLean.Grundlagen.Wertung

/-!
# Befugnisse an der Grenze und das Recht auf eine bildgebende Untersuchung (§ 43 SMG)

Fassung: RIS, geltende Fassung am 24. Dezember 2026, CC BY 4.0, SMG (Gesetzesnummer `10011040`): § 43 (`NOR40093203`), so
seit dem 1. Jänner 2008 (§ 47 Abs 9; frühere Fassung `NOR12141052`, nicht modelliert).

Zitate:
* **§ 43 SMG:**
  * § 43 Abs 1 Satz 1: „Die Organe des öffentlichen Sicherheitsdienstes sind ermächtigt, im Zuge der Durchführung einer Grenzkontrolle auch eine Durchsuchung der Bekleidung von Personen und der Gegenstände, die sie bei sich haben, vorzunehmen, wenn auf Grund bestimmter Tatsachen anzunehmen ist, daß am Ort der Grenzkontrolle den §§ 28a oder 31a zuwider Suchtmittel ein- oder ausgeführt werden.“
  * § 43 Abs 1 Satz 2: „§ 12 Abs. 4 des Grenzkontrollgesetzes, BGBl. Nr. 435/1996, ist anzuwenden.“
  * § 43 Abs 2 Satz 1: „Sofern eine Person festgenommen wird (§§ 170 bis 172 StPO), weil auf Grund bestimmter Tatsachen anzunehmen ist, daß sie Suchtgift im Körper verberge, kann sie zur Abwendung der weiteren Anhaltung von der Sicherheitsbehörde die körperliche Untersuchung mit geeigneten bildgebenden Verfahren verlangen.“
  * § 43 Abs 2 Satz 2: „Sie ist über dieses Recht bei der Festnahme oder unmittelbar danach mündlich und schriftlich zu belehren.“
  * § 43 Abs 2 Satz 3: „Ein solches Verlangen ist zu protokollieren.“
  * § 43 Abs 3 Satz 1: „Im Falle eines Verlangens nach Abs. 2 sind geeignete bildgebende Verfahren im geringstmöglichen für die Untersuchung notwendigen Maß anzuwenden.“
  * § 43 Abs 3 Satz 2: „Der Beschuldigte ist zu diesem Zweck unverzüglich einem Arzt vorzuführen.“
  * § 43 Abs 4: „Bei Durchsuchungen nach Abs. 1 und Untersuchungen nach Abs. 3 ist § 121 Abs. 3 StPO sinngemäß anzuwenden.“
  * § 43 Abs 5 Satz 1: „Wenn sich im Rahmen der Verpflichtungen der Zollorgane, an der Vollziehung von Verboten und Beschränkungen des Besitzes, der Verbringung oder der Verwendung von Waren im Verkehr über die Grenzen des Anwendungsgebietes (§ 3 des Zollrechts-Durchführungsgesetzes, BGBl. Nr. 659/1994) mitzuwirken, der Verdacht einer Straftat nach diesem Bundesgesetz ergibt, sind diese Organe ermächtigt, für Sicherheitsbehörden Personen festzunehmen (§§ 170 bis 172 StPO) und eine körperliche Untersuchung mit bildgebenden Verfahren zu veranlassen (Abs. 2 und 3) sowie Suchtmittel vorläufig sicherzustellen, sofern diese Maßnahmen keinen Aufschub dulden.“
  * § 43 Abs 5 Satz 2: „Die Zollorgane haben dabei die Befugnisse und Verpflichtungen von Organen des öffentlichen Sicherheitsdienstes.“
  * § 43 Abs 5 Satz 3: „Sie haben die zuständige Sicherheitsbehörde unverzüglich von den getroffenen Maßnahmen in Kenntnis zu setzen; festgenommene Personen sowie sichergestellte Sachen sind ohne Verzug der Sicherheitsbehörde oder dem Gericht zu übergeben.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026, Justiz: Rechtssätze zu § 43 (0 Treffer), Volltextsuche »"§ 43 SMG" Körper festgenommen Arzt
Untersuchung Suchtmittel« (0 Treffer). VwGH und VfGH nicht abgefragt.

## Spannungen

Keine.

## Befunde

* **Die Untersuchung ist ein Recht der festgenommenen Person, kein Zwang (`smg43Recht`):** Ohne Verlangen ordnet § 43 keine
  Untersuchung an; § 50 Abs 2 Z 10 nennt „§ 43 Abs. 6 und 7“, die es nicht gibt.
* **Abs 2 spricht vom Suchtgift, nicht vom Suchtmittel:** Für psychotrope Stoffe im Körper gibt Abs 2 kein Recht.
* **Abs 1 verlangt Tatsachen für Ein- oder Ausfuhr entgegen §§ 28a oder 31a am Ort der Grenzkontrolle
  (`smg43Grenzdurchsuchung`).**

**Annahmen:** (1) „Auf Grund bestimmter Tatsachen anzunehmen“ und ‚unverzüglich‘ sind Wertungen. (2) Die Verweise auf §§ 170 bis 172 und
§ 121 Abs 3 StPO und § 12 Abs 4 GrekoG sind nach § 45 in der jeweils geltenden Fassung zu lesen.

## Nicht modelliert

* Die Vorführung zum Arzt und der Umfang der Untersuchung; die Pflichten der Zollorgane nach den Maßnahmen.
* @nicht-modelliert p43/abs1/satz2: Verweis auf § 12 Abs 4 Grenzkontrollgesetz
* @nicht-modelliert p43/abs3/satz1: Verhältnismäßigkeit der Durchführung (geringstmögliches Maß), keine prüfbare Schwelle
* @nicht-modelliert p43/abs4: Verweis auf § 121 Abs 3 StPO
* @nicht-modelliert p43/abs5/satz2: Verweis auf die Befugnisse der Organe des öffentlichen Sicherheitsdienstes
* @nicht-modelliert p43/abs5/satz3: Verständigungs- und Übergabepflicht (Verfahrensschritt)

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 43 SMG | `smg43Grenzdurchsuchung`, `smg43Recht`, `smg43Zoll`

namespace AustrianLawLean.SMG.Befugnisse

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung

/-- § 43 Abs 1: Sind die Organe des öffentlichen Sicherheitsdienstes zur Durchsuchung von Bekleidung und mitgeführten
    Gegenständen ermächtigt? `nein` heißt: nicht nach § 43.

    * @key p43/abs1/satz1 -/
def grenzdurchsuchung (grenzkontrolle : Bool) (tatsachenFuerSchmuggel : Wertung) : Wertung :=
  if grenzkontrolle then tatsachenFuerSchmuggel else .nein

/-- § 43 Abs 2: Hat die Person das Recht, die Untersuchung mit bildgebenden Verfahren zu verlangen? Voraussetzung ist die
    Festnahme wegen des Verdachts von Suchtgift im Körper.

    * @key p43/abs2/satz1 -/
def rechtAufUntersuchung (festgenommenWegenVerdachtImKoerper suchtgift : Bool) : Bool :=
  festgenommenWegenVerdachtImKoerper && suchtgift

/-- § 43 Abs 2: Pflichten der Behörde gegenüber der Person, die das Recht hat.

    * @key p43/abs2/satz2 -/
def belehrungsPflicht (rechtBesteht : Bool) (muendlich schriftlich : Bool) (unverzueglich : Wertung) : Wertung :=
  if !rechtBesteht then .ja else if muendlich && schriftlich then unverzueglich else .nein

/-- § 43 Abs 2 dritter Satz und Abs 3: Folgen nach dem Verlangen: Protokoll, unverzügliche Vorführung zum Arzt.

    * @key p43/abs2/satz3
    * @key p43/abs3/satz2 -/
def nachVerlangenErfuellt (rechtBesteht verlangt protokolliert : Bool) (unverzueglichZumArzt : Wertung) : Wertung :=
  if !(rechtBesteht && verlangt) then .ja else if protokolliert then unverzueglichZumArzt else .nein

/-- § 43 Abs 5: Sind die Zollorgane zu Festnahme, Veranlassung der Untersuchung und Sicherstellung ermächtigt?

    * @key p43/abs5/satz1 -/
def zollErmaechtigt (imRahmenDerMitwirkung : Bool) (verdachtSmgStraftat : Wertung) (keinAufschub : Wertung) : Wertung :=
  if imRahmenDerMitwirkung then verdachtSmgStraftat.und keinAufschub else .nein

/-- § 43 Abs 1 am Tag der Kontrolle; vor dem 1. Jänner 2008 keine Antwort. -/
def ergebnisGrenze (tag : Datum) (grenzkontrolle : Bool) (t : Wertung) : Option Wertung :=
  Geltung.ab Geltung.abStraf2008 tag (grenzdurchsuchung grenzkontrolle t)

/-! ## Sätze -/

/-- Ohne Grenzkontrolle keine Ermächtigung nach Abs 1. -/
theorem smg43Grenzdurchsuchung :
    grenzdurchsuchung true .ja = .ja ∧ grenzdurchsuchung false .ja = .nein ∧ grenzdurchsuchung true .offen = .offen ∧
    ergebnisGrenze ⟨2007, 12, 31⟩ true .ja = none ∧ ergebnisGrenze ⟨2008, 1, 1⟩ true .ja = some .ja := by decide

/-- Recht, Belehrung und die Folgen eines Verlangens. -/
theorem smg43Recht :
    rechtAufUntersuchung true true = true ∧ rechtAufUntersuchung true false = false ∧
    rechtAufUntersuchung false true = false ∧
    belehrungsPflicht true true true .ja = .ja ∧ belehrungsPflicht true true false .ja = .nein ∧
    belehrungsPflicht true false true .ja = .nein ∧ belehrungsPflicht true true true .nein = .nein ∧
    belehrungsPflicht true true true .offen = .offen ∧ belehrungsPflicht false false false .nein = .ja ∧
    nachVerlangenErfuellt true true true .ja = .ja ∧ nachVerlangenErfuellt true true false .ja = .nein ∧
    nachVerlangenErfuellt true true true .nein = .nein ∧ nachVerlangenErfuellt true true true .offen = .offen ∧
    nachVerlangenErfuellt true false false .nein = .ja ∧ nachVerlangenErfuellt false true false .nein = .ja := by decide

/-- Die Zollorgane: nur bei Mitwirkung, Verdacht und wenn die Maßnahme keinen Aufschub duldet. -/
theorem smg43Zoll :
    zollErmaechtigt true .ja .ja = .ja ∧ zollErmaechtigt false .ja .ja = .nein ∧
    zollErmaechtigt true .nein .ja = .nein ∧ zollErmaechtigt true .ja .nein = .nein ∧
    zollErmaechtigt true .offen .ja = .offen := by decide

/-- § 43 Abs 2 am Tag der Festnahme; vor dem 1. Jänner 2008 keine Antwort. -/
def ergebnisRecht (tag : Datum) (festgenommenWegenVerdachtImKoerper suchtgift : Bool) : Option Bool :=
  Geltung.ab Geltung.abStraf2008 tag (rechtAufUntersuchung festgenommenWegenVerdachtImKoerper suchtgift)

/-- Stichtag des Rechts auf die Untersuchung. -/
theorem smg43RechtStichtag :
    ergebnisRecht ⟨2007, 12, 31⟩ true true = none ∧ ergebnisRecht ⟨2008, 1, 1⟩ true true = some true := by decide

end AustrianLawLean.SMG.Befugnisse
