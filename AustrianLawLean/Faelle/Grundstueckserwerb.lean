import AustrianLawLean.TGVG.Erwerber
import AustrianLawLean.TGVG.Pflichten
import AustrianLawLean.TGVG.Fristen

/-!
# Fall: Das Baugrundstück in der Vorbehaltsgemeinde

## Sachverhalt

Person A (österreichische Staatsbürgerin) und Person B (Ehemann von A, Staatsbürger eines Landes außerhalb von EU und EWR, ohne Aufenthaltstitel „Artikel 50 EUV“) wollen
in einer Tiroler Gemeinde, die durch Verordnung zur Vorbehaltsgemeinde erklärt wurde, ein unbebautes Baugrundstück erwerben. Der Kaufvertrag wird am 2. März 2026
abgeschlossen. Die Anzeige geht am 20. April 2026 bei der Grundverkehrsbehörde ein. Das Grundstück liegt weder im Entwicklungsbereich noch dient es einem Gewerbebetrieb,
es erwirbt keine gemeinnützige Bauvereinigung; kein Fall einer Ausnahme (§ 5, § 10, § 12 Abs 2, § 14a Abs 2) liegt vor. Gefragt: Welche Pflichten hat B, wenn er allein
das Eigentum erwirbt, welche hätte A, wenn sie allein erwürbe, und wann endet die Anzeigefrist und die Bebauungsfrist?

## Was der Fall zeigt

Mehrere Pflichten des Gesetzes treffen nebeneinander zu; A und B unterscheiden sich nur bei der Genehmigung für Ausländer (`b_pflichten`,
`a_pflichten`):

* **Die Bebauungserklärung trifft jeden Erwerber** eines unbebauten Baugrundstücks (§ 9, § 11; VwGH Ra 2024/11/0039): A und B.
* **Ob B eine Genehmigung für Ausländer braucht (§ 12 Abs 1 lit a Z 1), bleibt offen:** Aus der Richtlinie 2004/38/EG folgt für den
  drittstaatsangehörigen Ehegatten einer Österreicherin keine Gleichstellung (VwGH Ra 2024/11/0163); ob sie sich aus einer anderen
  Quelle ergibt (§ 3 Abs 3), sagt der Sachverhalt nicht. Ohne eine solche braucht B die Genehmigung. Für A gilt § 12 nicht.
* **Die Freizeitwohnsitz-Erklärung** (§ 14a Abs 1) brauchen beide, weil die Gemeinde schon beim Vertragsabschluss Vorbehaltsgemeinde ist
  (§ 40 Abs 4) und beide der Erklärungspflicht unterliegen (lit b).
* **Fristen:** Die Anzeige ist bis Montag, 27. April 2026, möglich (56 Tage ab Abschluss, `anzeige_frist`); am 20. April 2026 war sie
  rechtzeitig. Die Bebauungsfrist von zehn Jahren läuft ab dem Eingang der Anzeige und endet rechnerisch am 20. April 2036, einem
  Sonntag; ob der 21. April noch genügt, ist offen (`bebauungsfrist_ende`).

## Verwendete Normen

RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Tiroler Grundverkehrsgesetz 1996: § 1 (`LTI40050722`), § 2 (`LTI40053273`), § 3 (`LTI40050724`), § 9 (`LTI40046998`), § 11 (`LTI40053274`),
§ 12 (`LTI40050731`), § 14a (`LTI40050733`), § 23 (`LTI40050736`), § 40 (`LTI40050742`). Die Regeln stehen in den Modulen `TGVG/Erwerber.lean`, `TGVG/Pflichten.lean` und `TGVG/Fristen.lean`.

## Nicht modelliert

* Die Einordnung des Grundstücks als unbebautes Baugrundstück (§ 2 Abs 3, Bescheid nach § 24 Abs 2): Annahme.
* Die Genehmigungsvoraussetzungen des § 13 (öffentliches Interesse, staatspolitische Interessen) und der Ausgang des Verfahrens: das Modell sagt nur, **dass** eine Genehmigung nötig ist.
* Der Erwerb zu gleichen Teilen durch A und B (Miteigentum): jeder Anteil ist ein eigener Rechtserwerb, hier nicht gerechnet.
* Die Feiertage nach dem Jahr 2036 kommen aus dem ARG in seiner heutigen Fassung (`Grundlagen/Fristende.lean`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall: Das Baugrundstück in der Vorbehaltsgemeinde | `b_pflichten`, `anzeige_frist`

namespace AustrianLawLean.Faelle.Grundstueckserwerb

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TGVG.Erwerber
open AustrianLawLean.TGVG.Pflichten
open AustrianLawLean.TGVG.Fristen

/-- Person A: österreichische Staatsbürgerin. -/
def personA : Erwerber := .natuerlichePerson .oesterreich

/-- Person B: Drittstaatsangehöriger, Ehegatte einer Österreicherin, ohne Titel „Artikel 50 EUV“; ob er nach § 3 Abs 3 gleichgestellt ist,
    bleibt offen (die Richtlinie 2004/38/EG trägt es nicht, andere Quellen nennt der Sachverhalt nicht). -/
def personB : Erwerber := .natuerlichePerson (.sonstige false .offen)

/-- Der Abschluss des Kaufvertrags. -/
def kaufvertrag : Datum := ⟨2026, 3, 2⟩

/-- Der Eingang der Anzeige bei der Grundverkehrsbehörde. -/
def anzeigeEingang : Datum := ⟨2026, 4, 20⟩

/-- B erwirbt allein das Eigentum: Bebauungserklärung (§ 9) und Freizeitwohnsitz-Erklärung (§ 14a) `ja`, Genehmigung (§ 12) `offen`. -/
theorem b_pflichten :
    erklaerungspflicht9 kaufvertrag .unbebautesBaugrundstueck .eigentum .keine = .ja ∧
    pflicht12 kaufvertrag (unterliegtAuslaenderrecht personB) .unbebautesBaugrundstueck .eigentum .keine = .offen ∧
    erklaerung14a kaufvertrag true false .unbebautesBaugrundstueck .eigentum .keine .keine (unterliegtAuslaenderrecht personB) .keine = .ja := by
  decide

/-- A erwirbt allein das Eigentum: Bebauungserklärung und Freizeitwohnsitz-Erklärung `ja`, Genehmigung für Ausländer `nein`. -/
theorem a_pflichten :
    erklaerungspflicht9 kaufvertrag .unbebautesBaugrundstueck .eigentum .keine = .ja ∧
    pflicht12 kaufvertrag (unterliegtAuslaenderrecht personA) .unbebautesBaugrundstueck .eigentum .keine = .nein ∧
    erklaerung14a kaufvertrag true false .unbebautesBaugrundstueck .eigentum .keine .keine (unterliegtAuslaenderrecht personA) .keine = .ja := by
  decide

/-- Die Anzeige ist bis Montag, 27. April 2026, rechtzeitig (56 Tage nach dem 2. März 2026), so auch am 20. April; am 28. April nicht
    mehr. -/
theorem anzeige_frist :
    anzeigeEnde kaufvertrag = ⟨2026, 4, 27⟩ ∧ anzeigeRechtzeitig kaufvertrag anzeigeEingang = .ja ∧
    anzeigeRechtzeitig kaufvertrag ⟨2026, 4, 28⟩ = .nein := by
  decide +kernel

/-- Die Bebauungsfrist beginnt mit dem Eingang der Anzeige (20. April 2026) und endet nach zehn Jahren rechnerisch am Sonntag, dem
    20. April 2036 (lit c); der 21. April ist offen. -/
theorem bebauungsfrist_ende :
    fristBeginn anzeigeEingang false none = some anzeigeEingang ∧
    bebauungsfristEnde 10 anzeigeEingang 0 = ⟨2036, 4, 20⟩ ∧
    rechtzeitigBebaut anzeigeEingang .sonstige anzeigeEingang 0 ⟨2036, 4, 20⟩ = .ja ∧
    rechtzeitigBebaut anzeigeEingang .sonstige anzeigeEingang 0 ⟨2036, 4, 21⟩ = .offen := by
  decide +kernel

end AustrianLawLean.Faelle.Grundstueckserwerb
