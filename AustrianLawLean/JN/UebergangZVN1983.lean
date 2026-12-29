import AustrianLawLean.JN.WahlgerichtsstandNetzUndReise

/-!
# Übergangsbestimmung der Zivilverfahrens-Novelle 1983 (Art. XVII § 2 ZVN 1983)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, JN (Gesetzesnummer `10001697`): Art. 17 § 2 (`NOR12160152`).
Zuletzt geändert durch BGBl. Nr. 70/1985.

Zitate:
* **Art. XVII § 2:**
  * Art. XVII § 2 Abs 1 Satz 1: „Es sind anzuwenden“
  * Art. XVII § 2 Abs 1 Z 1: „Art. II Z 7, wenn alle den Streitsachen zugrundeliegenden Klagen nach dem 30. April 1983 bei den Gerichten eingelangt sind;“
  * Art. XVII § 2 Abs 1 Z 2: „Art. II Z 8 bis 10, Art. III Z 2 und 3, Art. IV Z 3, 49, 52, 53, 56, 57, 59 bis 63 und 64 lit. a sowie Art. V Z 14 auf Vorgänge, die nach dem 30. April 1983 vorzunehmen sind beziehungsweise vorgenommen werden;“
  * Art. XVII § 2 Abs 1 Z 6: „Art. II Z 13 und 54 lit. a, Art. IV Z 38, 54, 58, 72 lit. b, 106 und 112 sowie Art. VIII Z 1, wenn der betreffende Beschluß nach dem 30. April 1983 gefaßt wird (§ 416 Abs. 2 ZPO);“
  * Art. XVII § 2 Abs 1 Z 12: „Art. II Z 21 lit. a bezüglich der im § 51 Abs. 1 Z 6 und 7 JN vorgesehenen Änderungen und Z 42 bezüglich der Einfügung eines § 92b JN auf Klagen, die nach dem 31. Dezember 1985 bei Gericht einlangen;“
  * Art. XVII § 2 Abs 1 Z 13: „Art. II Z 19, 20 und 46 sowie die durch diese Verschiebung der sachlichen Zuständigkeit bedingten Änderungen auf Eheverfahren, die nach dem 31. Dezember 1986 gerichtsanhängig werden; über Eheverfahren einschließlich der damit verbundenen vermögensrechtlichen Streitigkeiten aus dem Eheverhältnis, die vor diesem Zeitpunkt gerichtsanhängig werden, entscheidet ohne Rücksicht auf deren Wert der Einzelrichter des Gerichtshofs nach den hiefür geltenden Vorschriften.“
  * Art. XVII § 2 Abs 2 Satz 1: „Art. II Z 51 bis 53 und 54 lit. b sowie Art. IV Z 32 bis 35 sind nach dem 30. April 1983 auch auf Verfahren anzuwenden, die vorher anhängig geworden sind.“
  * Art. XVII § 2 Abs 2 Satz 2: „Verfügungen, mit denen vor dem 1. Mai 1983 Sachen zu Ferialsachen erklärt worden sind, verlieren mit dem 1. Mai 1983 ihre Wirksamkeit.“
  * Art. XVII § 2 Abs 2 Satz 3: „(Anm.: Abs. 3 bis Abs. 6 ÜR zu den sonstigen Novellen zu BGBl. Nr. 135/1983.)“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Seit wann.** Die Stichtage stehen im Text (30. April 1983, 31. Dezember 1985, 31. Dezember 1986). Die RIS-Fassung führt die Änderung durch BGBl.
Nr. 70/1985; die ursprüngliche Fassung wurde nicht gelesen.

## Rechtsprechung

Nicht abgefragt: keine Norm, unter der das RIS die Bestimmung führt. VwGH und VfGH: nicht abgefragt.

## Spannungen

Keine gefunden.

## Befunde

Art. XVII § 2 Abs 1 Z 12 setzt den damals eingefügten § 92b (heute § 92d) für Klagen nach dem 31. Dezember 1985 in Kraft, nicht schon mit
den übrigen Ziffern am 1. Mai 1983.

## Annahmen

‚Nach dem 30. April 1983‘ heißt ab dem 1. Mai 1983, entsprechend bei den anderen Tagen. Welchen Paragraphen die einzelnen Novellierungsziffern
ändern, ist außer für § 51 Abs 1 Z 6, 7 und § 92b nicht gelesen. Z 13 spricht von Eheverfahren ‚nach dem 31. Dezember 1986‘ und von solchen ‚vor
diesem Zeitpunkt‘; ein am 31. Dezember 1986 anhängig gewordenes Verfahren wird zum alten Recht gezählt.

## Nicht modelliert

* @nicht-modelliert 10001697/art17p2/abs1/satz1: Einleitungssatz; die Regeln stehen in den Ziffern.
* @nicht-modelliert 10001697/art17p2/abs2/satz3: Anmerkung des RIS zu Übergangsbestimmungen anderer Novellen.
* Die Ziffern 3 bis 5 und 7 bis 11 (RIS-Anmerkung, Übergangsrecht anderer Novellen).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art. XVII § 2 ZVN 1983 (JN) | `jnArt17_stichtage_1983`, `jnArt17_92d_ab_1986`, `jnArt17_eheverfahren`

namespace AustrianLawLean.JN.UebergangZVN1983

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.JN.WahlgerichtsstandNetzUndReise (par92dKlage)

/-- Die Gruppen der Ziffern, je mit dem Ereignis, an das die Stichtagsregel knüpft. -/
inductive Teil where
  /-- Z 2: Vorgänge, die vorzunehmen sind oder vorgenommen werden. -/
  | vorgaenge
  /-- Z 6: Fassung des Beschlusses. -/
  | beschluss
  /-- Z 12: Klagen (§ 51 Abs 1 Z 6 und 7, § 92b). -/
  | klagen51Und92b
  deriving DecidableEq, Repr

/-- Art. XVII § 2 Abs 1 Z 2, 6 und 12: Ist die neue Fassung bei diesem Ereignistag anzuwenden? Z 2 und Z 6 ab 1. Mai 1983, Z 12 ab
1. Jänner 1986 (`par92dKlage`).
@key 10001697/art17p2/abs1/z2
@key 10001697/art17p2/abs1/z6
@key 10001697/art17p2/abs1/z12 -/
def neuesRecht (teil : Teil) (ereignisAm : Datum) : Bool :=
  match teil with
  | .vorgaenge | .beschluss => Datum.lt ⟨1983, 4, 30⟩ ereignisAm
  | .klagen51Und92b => Datum.le par92dKlage ereignisAm

/-- Art. XVII § 2 Abs 1 Z 1: Art. II Z 7 verlangt, dass alle zugrundeliegenden Klagen nach dem 30. April 1983 eingelangt sind; ohne Klage keine
Antwort.
@key 10001697/art17p2/abs1/z1 -/
def alleKlagenNachStichtag (klagen : List Datum) : Option Bool :=
  if klagen.isEmpty then none else some (klagen.all (Datum.lt ⟨1983, 4, 30⟩ ·))

/-- Die Zuständigkeit in Eheverfahren. -/
inductive Eheverfahren where
  | neueZustaendigkeit
  /-- Ohne Rücksicht auf den Wert der Einzelrichter des Gerichtshofs, nach den früheren Vorschriften. -/
  | einzelrichterDesGerichtshofs
  deriving DecidableEq, Repr

/-- Art. XVII § 2 Abs 1 Z 13: Gerichtsanhängig nach dem 31. Dezember 1986 gilt die neue Zuständigkeit, davor entscheidet der Einzelrichter des
Gerichtshofs, auch über die verbundenen vermögensrechtlichen Streitigkeiten.
@key 10001697/art17p2/abs1/z13 -/
def eheverfahren (anhaengigSeit : Datum) : Eheverfahren :=
  if Datum.lt ⟨1986, 12, 31⟩ anhaengigSeit then .neueZustaendigkeit else .einzelrichterDesGerichtshofs

/-- Art. XVII § 2 Abs 2 Satz 1: Die genannten Ziffern gelten ab 1. Mai 1983 auch für vorher anhängige Verfahren. Darum zählt nur der Tag der Handlung,
nicht der Tag der Anhängigkeit.
@key 10001697/art17p2/abs2/satz1 -/
def aufAnhaengigeAnzuwenden (handlungAm : Datum) : Bool := Datum.lt ⟨1983, 4, 30⟩ handlungAm

/-- Art. XVII § 2 Abs 2 Satz 2: Wirkt eine Erklärung zur Ferialsache an diesem Tag noch? Eine vor dem 1. Mai 1983 erlassene nicht mehr ab dem
1. Mai; über spätere Verfügungen sagt der Satz nichts.
@key 10001697/art17p2/abs2/satz2 -/
def ferialsachenverfuegungWirkt (verfuegtAm stichtag : Datum) : Option Bool :=
  if !Datum.lt verfuegtAm ⟨1983, 5, 1⟩ then none else some (Datum.lt stichtag ⟨1983, 5, 1⟩)

/-- Vorgänge und Beschlüsse ab 1. Mai 1983; die Stichtagsregeln an beiden Grenzen. -/
theorem jnArt17_stichtage_1983 :
    neuesRecht .vorgaenge ⟨1983, 4, 30⟩ = false ∧ neuesRecht .vorgaenge ⟨1983, 5, 1⟩ = true ∧ neuesRecht .beschluss ⟨1983, 4, 30⟩ = false ∧
      neuesRecht .beschluss ⟨1983, 5, 1⟩ = true ∧
      alleKlagenNachStichtag [⟨1983, 5, 1⟩, ⟨1983, 6, 1⟩] = some true ∧ alleKlagenNachStichtag [⟨1983, 4, 30⟩, ⟨1983, 6, 1⟩] = some false ∧
      alleKlagenNachStichtag [] = none := by decide

/-- Die Klagen zu § 51 Abs 1 Z 6 und 7 und § 92b erst ab 1. Jänner 1986, derselbe Tag wie beim Gerichtsstand des heutigen § 92d. -/
theorem jnArt17_92d_ab_1986 :
    neuesRecht .klagen51Und92b ⟨1985, 12, 31⟩ = false ∧ neuesRecht .klagen51Und92b ⟨1986, 1, 1⟩ = true ∧
      neuesRecht .klagen51Und92b ⟨1983, 5, 1⟩ = false := by decide

/-- Eheverfahren: anhängig bis 31. Dezember 1986 Einzelrichter des Gerichtshofs, ab 1. Jänner 1987 die neue Zuständigkeit. -/
theorem jnArt17_eheverfahren :
    eheverfahren ⟨1986, 12, 31⟩ = .einzelrichterDesGerichtshofs ∧ eheverfahren ⟨1987, 1, 1⟩ = .neueZustaendigkeit := by decide

/-- Die neuen Ziffern gelten für Handlungen ab 1. Mai 1983, und die alten Ferialsachenerklärungen erlöschen am 1. Mai 1983. -/
theorem jnArt17_anhaengige_und_ferialsachen :
    aufAnhaengigeAnzuwenden ⟨1983, 5, 1⟩ = true ∧ aufAnhaengigeAnzuwenden ⟨1983, 4, 30⟩ = false ∧
      ferialsachenverfuegungWirkt ⟨1983, 4, 30⟩ ⟨1983, 4, 30⟩ = some true ∧ ferialsachenverfuegungWirkt ⟨1983, 4, 30⟩ ⟨1983, 5, 1⟩ = some false ∧
      ferialsachenverfuegungWirkt ⟨1983, 5, 1⟩ ⟨1983, 6, 1⟩ = none := by decide

end AustrianLawLean.JN.UebergangZVN1983
