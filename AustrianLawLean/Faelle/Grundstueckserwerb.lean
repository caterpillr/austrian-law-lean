import AustrianLawLean.TGVG.Erwerber
import AustrianLawLean.TGVG.Pflichten
import AustrianLawLean.TGVG.Fristen

/-!
# Fall 3.11: Das Baugrundstück in der Vorbehaltsgemeinde

## Sachverhalt

Person A (österreichische Staatsbürgerin) und Person B (Ehemann von A, Staatsbürger eines Landes außerhalb von EU und EWR, ohne Aufenthaltstitel „Artikel 50 EUV“) wollen
in einer Tiroler Gemeinde, die durch Verordnung zur Vorbehaltsgemeinde erklärt wurde, ein unbebautes Baugrundstück erwerben. Der Kaufvertrag wird am 2. März 2026
abgeschlossen. Die Anzeige geht am 20. April 2026 bei der Grundverkehrsbehörde ein. Das Grundstück liegt weder im Entwicklungsbereich noch dient es einem Gewerbebetrieb,
es erwirbt keine gemeinnützige Bauvereinigung; kein Fall einer Ausnahme (§ 5, § 10, § 12 Abs 2, § 14a Abs 2) liegt vor. Gefragt: Welche Pflichten hat B, wenn er allein
das Eigentum erwirbt, welche hätte A, wenn sie allein erwürbe, und wann endet die Anzeigefrist und die Bebauungsfrist?

## Was der Fall zeigt

Die vier Pflichten des Gesetzes sind unabhängig voneinander, und die Staatsangehörigkeit entscheidet nur über eine davon (`b_pflichten`, `a_pflichten`):

* **Die Bebauungserklärung trifft jeden Erwerber** eines unbebauten Baugrundstücks (§ 9, § 11; VwGH Ra 2024/11/0039): A und B.
* **Die Genehmigung für Ausländer trifft B** (§ 12 Abs 1 lit a Z 1), denn der drittstaatsangehörige Ehegatte einer Österreicherin ist nicht nach § 3 Abs 3 gleichgestellt
  (VwGH Ra 2024/11/0163; Anwendung, die Wertung ist im Modell `nein`). Für A gilt § 12 nicht.
* **Die Freizeitwohnsitz-Erklärung** (§ 14a Abs 1 lit b und c) brauchen beide, weil die Gemeinde Vorbehaltsgemeinde ist (A nach lit b, B nach lit b und c).
* **Fristen:** Die Anzeige ist bis zum 27. April 2026 möglich (56 Tage ab Abschluss, `anzeige_frist`), am Tag des Eingangs, 20. April 2026, war sie rechtzeitig; die Bebauungsfrist
  von zehn Jahren läuft ab dem Eingang der Anzeige und endet am 20. April 2036 (`bebauungsfrist_ende`).

## Verwendete Normen

RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Tiroler Grundverkehrsgesetz 1996: § 1 (`LTI40050722`), § 2 (`LTI40053273`), § 3 (`LTI40050724`), § 9 (`LTI40046998`), § 11 (`LTI40053274`),
§ 12 (`LTI40050731`), § 14a (`LTI40050733`), § 23 (`LTI40050736`). Der Wortlaut steht in den Modulen `TGVG/Erwerber.lean`, `TGVG/Pflichten.lean` und `TGVG/Fristen.lean`.

## Nicht modelliert

* Die Einordnung des Grundstücks als unbebautes Baugrundstück (§ 2 Abs 3, Bescheid nach § 24 Abs 2): Annahme.
* Die Genehmigungsvoraussetzungen des § 13 (öffentliches Interesse, staatspolitische Interessen) und der Ausgang des Verfahrens: das Modell sagt nur, **dass** eine Genehmigung nötig ist.
* Der Erwerb zu gleichen Teilen durch A und B (Miteigentum): jeder Anteil ist ein eigener Rechtserwerb, hier nicht gerechnet.
* Eine Verschiebung des Fristendes: Das Ende der Anzeigefrist (27. April 2026) fällt auf einen Montag, die der Bebauungsfrist (20. April 2036) auf einen Sonntag; ob sie verschoben wird, rechnet das Modell nicht (siehe `TGVG/Fristen.lean`, Annahme 1).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 3.11: Das Baugrundstück in der Vorbehaltsgemeinde | `b_pflichten`, `anzeige_frist`

namespace AustrianLawLean.Faelle.Grundstueckserwerb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TGVG.Erwerber
open AustrianLawLean.TGVG.Pflichten
open AustrianLawLean.TGVG.Fristen

/-- Person A: österreichische Staatsbürgerin. -/
def personA : Erwerber := .natuerlichePerson .oesterreich

/-- Person B: Drittstaatsangehöriger, Ehegatte einer Österreicherin, ohne Titel „Artikel 50 EUV“; die Gleichstellung nach § 3 Abs 3 ist mit Blick auf VwGH Ra 2024/11/0163 `nein` gesetzt
    (Annahme des Falls, siehe dort). -/
def personB : Erwerber := .natuerlichePerson (.sonstige false .nein)

/-- Der Abschluss des Kaufvertrags. -/
def kaufvertrag : Datum := ⟨2026, 3, 2⟩

/-- Der Eingang der Anzeige bei der Grundverkehrsbehörde. -/
def anzeigeEingang : Datum := ⟨2026, 4, 20⟩

/-- B erwirbt allein das Eigentum: Bebauungserklärung (§ 9), Genehmigung (§ 12) und Freizeitwohnsitz-Erklärung (§ 14a), alle `ja`. -/
theorem b_pflichten :
    erklaerungspflicht9 .unbebautesBaugrundstueck .eigentum .keine = .ja ∧
    pflicht12 (unterliegtAuslaenderrecht personB) .unbebautesBaugrundstueck .eigentum .keine = .ja ∧
    erklaerung14a true false .unbebautesBaugrundstueck .eigentum .keine .keine (unterliegtAuslaenderrecht personB) .keine = .ja := by
  decide

/-- A erwirbt allein das Eigentum: Bebauungserklärung und Freizeitwohnsitz-Erklärung `ja`, Genehmigung für Ausländer `nein`. -/
theorem a_pflichten :
    erklaerungspflicht9 .unbebautesBaugrundstueck .eigentum .keine = .ja ∧
    pflicht12 (unterliegtAuslaenderrecht personA) .unbebautesBaugrundstueck .eigentum .keine = .nein ∧
    erklaerung14a true false .unbebautesBaugrundstueck .eigentum .keine .keine (unterliegtAuslaenderrecht personA) .keine = .ja := by
  decide

/-- Die Anzeige ist spätestens am 27. April 2026 möglich (56 Tage nach dem 2. März 2026); am 20. April 2026 war sie rechtzeitig, am 28. April nicht mehr. -/
theorem anzeige_frist :
    anzeigeEnde kaufvertrag = ⟨2026, 4, 27⟩ ∧ anzeigeRechtzeitig kaufvertrag anzeigeEingang = true ∧
    anzeigeRechtzeitig kaufvertrag ⟨2026, 4, 28⟩ = false := by
  decide +kernel

/-- Die Bebauungsfrist beginnt mit dem Eingang der Anzeige (20. April 2026) und endet nach zehn Jahren am 20. April 2036 (lit c); am 20. April 2036 ist die Bebauung noch rechtzeitig, am
    21. April 2036 nicht mehr. -/
theorem bebauungsfrist_ende :
    fristBeginn anzeigeEingang false none = some anzeigeEingang ∧
    bebauungsfristEnde .sonstige anzeigeEingang 0 = ⟨2036, 4, 20⟩ ∧
    rechtzeitigBebaut .sonstige anzeigeEingang 0 ⟨2036, 4, 20⟩ = true ∧
    rechtzeitigBebaut .sonstige anzeigeEingang 0 ⟨2036, 4, 21⟩ = false := by
  decide +kernel

end AustrianLawLean.Faelle.Grundstueckserwerb
