import AustrianLawLean.StVG.PflichtenGefangener
import AustrianLawLean.StVG.Geltung
import AustrianLawLean.StVG.Gesundheit
import AustrianLawLean.StVG.Arbeitspflicht
import AustrianLawLean.StVG.Arbeitsverguetung

/-!
# Unterbringung nach § 21 Abs 1 StGB in öffentlichen Krankenanstalten (§ 167a StVG)

Fassung: RIS, geltende Fassung vom 23. Dezember 2026, CC BY 4.0, StVG (Gesetzesnummer `10002135`): § 167a (`NOR40250233`). Frühere Fassung: `NOR40116525` (1. Juli 2010 bis 28. Februar 2023).

Zitate:
* **§ 167a StVG:**
  * § 167a Abs 1: „Die öffentlichen Krankenanstalten für Psychiatrie und die öffentlichen Krankenanstalten mit einer Abteilung für Psychiatrie sind verpflichtet, die nach den §§ 158 Abs. 4 und 161 eingewiesenen Personen aufzunehmen und anzuhalten.“
  * § 167a Abs 2 Satz 1: „Unterbrechungen, Ausgänge und Entlassungen sind nur nach Maßgabe der §§ 162 und 166 Z 2 dieses Bundesgesetzes sowie des § 47 des Strafgesetzbuches zulässig.“
  * § 167a Abs 2 Satz 2: „Im übrigen gelten für die Vollziehung der Anhaltung die §§ 33 bis 38 des Unterbringungsgesetzes, BGBl. Nr. 155/1990, in der jeweils geltenden Fassung mit folgenden Maßgaben sinngemäß:“
  * § 167a Abs 2 Z 1: „Anstelle des Unterbringungsgerichtes entscheidet das Vollzugsgericht.“
  * § 167a Abs 2 Z 2: „Beschränkungen der Bewegungsfreiheit, des Verkehrs mit der Außenwelt oder eines sonstigen Rechts sind auch zulässig, soweit sie zur Abwehr einer Gefahr im Sinne des § 21 Abs. 1 des Strafgesetzbuches notwendig sind.“
  * § 167a Abs 2 Z 3: „Auf § 164 ist nach Möglichkeit Bedacht zu nehmen.“
  * § 167a Abs 3 Satz 1: „§ 71 Abs. 2 letzter Satz gilt sinngemäß.“
  * § 167a Abs 3 Satz 2: „Soweit ein Bedarf danach besteht, daß hinsichtlich der zur Anhaltung von psychisch Kranken bestehenden Einrichtungen (§ 158 Abs. 4 Z 1) zur strafrechtlichen Unterbringung nach § 21 Abs. 1 StGB zusätzliche Aufwendungen vorgenommen werden, kann der Bund mit dem Rechtsträger der Krankenanstalt eine Vereinbarung über die Vergütung solcher Aufwendungen abschließen.“
  * § 167a Abs 4 Satz 1: „§ 48 Abs. 3 gilt dem Sinne nach, ebenso § 54 Abs. 3 mit der Maßgabe, daß der Bund die entsprechenden Beträge für die Untergebrachten zu überweisen hat.“
  * § 167a Abs 4 Satz 2: „Die Krankenanstalten haben die zur Beurteilung der Anspruchsvoraussetzungen erforderlichen Auskünfte zu erteilen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 23. Dezember 2026 (RIS, Justiz): § 167a 2 Treffer (beide unten); ein weiterer Rechtssatz zu § 167a Abs 2 steht unter § 164.
* **§ 167a, OGH RS0110008 (6Ob220/97i):** Wird ein nach § 21 Abs 2 StGB Verurteilter in eine psychiatrische Anstalt oder Abteilung überstellt, führt das Unterbringungsgericht das Unterbringungsverfahren mit den Einschränkungen des § 71 StVG. Nicht der Fall des § 167a, der die Unterbringung nach § 21 Abs 1 betrifft (so auch VwGH 2009/06/0256, nur auszugsweise gelesen).
* **§ 167a, OGH RS0111740 (6Ob55/99b):** Bei vorläufiger Anhaltung entscheidet über die Ersetzung der Zustimmung zu einer Heilbehandlung durch einen Sachwalter das Pflegschaftsgericht (nicht gerechnet).
* **§§ 164, 167a, OGH RS0084138 (10ObS180/89):** zum Hilflosenzuschuss (alte Fassung; nicht gerechnet).

## Spannungen

Keine.

**Wortlautfrage zum Unterbringungsgesetz:** § 167a Abs 2 verweist auf die §§ 33 bis 38 des Unterbringungsgesetzes ‚in der jeweils geltenden Fassung‘. Verglichen wurden die heutige Fassung und jene vom 30. Juni 2023: dieselben Gegenstände (Bewegung, Kontakte, sonstige Rechte, Behandlung, Verfahren), mit Unterschieden im Wortlaut (etwa ‚Patient‘, die Zuständigkeit der Abteilungsleitung und ein neuer § 36a). Kein Verweisfehler; Neu sind seit 1. Juli 2023 auch § 36a und § 37a (Behandlung außerhalb der psychiatrischen Abteilung); beide liegen im Bereich. § 38a (nachträgliche Überprüfung) steht an der oberen Grenze: offen, ob ‚bis 38‘ ihn mitnimmt (dieselbe Lesart wie bei den §§ 15a bis 15d in § 163).

## Befunde

* **Auch ohne UbG-Grundlage (`stvgBeschraenkungZurGefahrenabwehr`):** Beschränkungen sind zusätzlich zulässig, soweit sie gegen die Gefahr nach § 21 Abs 1 StGB notwendig sind.
* **Hausgeld (`stvgHausgeldKrankenanstalt`):** acht vH bei arbeitstherapeutischer Beschäftigung, fünf vH ohne eigenes Verschulden ohne Vergütung; der Bund überweist.

**Annahmen:** ‚Eingewiesen nach den §§ 158 Abs 4 und 161‘ ist eine Eingabe. Die ‚niedrigste Arbeitsvergütung‘ ist Eingabe (Stunde oder Monat offen, siehe `StVG.Arbeitsverguetung`). Vor dem 1. Juli 2010 gibt das Modul keine Antwort.

## Nicht modelliert

* @nicht-modelliert p167a/abs2/z3: Bedachtnahme auf § 164 nach Möglichkeit (Programmsatz)
* @nicht-modelliert p167a/abs4/satz2: Auskunftspflicht der Krankenanstalten ohne eigene Voraussetzung
* Das Unterbringungsgesetz selbst (§§ 33 bis 38).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 167a StVG (Unterbringung in Krankenanstalten: Aufnahme, Beschränkungen, Hausgeld), OGH RS0110008 | `stvgBeschraenkungZurGefahrenabwehr`, `stvgHausgeldKrankenanstalt`

namespace AustrianLawLean.StVG.PsychiatrieAufnahme

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.StVG.PflichtenGefangener (Folge seit)
open AustrianLawLean.StVG.Geltung

/-- Frühester gelesener Stand des § 167a. -/
def standP167a : Datum := ⟨2010, 7, 1⟩

/-- Beginn des Wortlauts mit den Krankenanstalten mit psychiatrischer Abteilung (§ 181 Abs 32). -/
def mvag2023 : Datum := ⟨2023, 3, 1⟩

/-- § 167a Abs 1: Aufnahme- und Anhaltungspflicht. Seit 1. März 2023 für beide Arten öffentlicher Krankenanstalten, davor nur für jene für Psychiatrie.
@key p167a/abs1 -/
def aufnahmePflicht (tag : Datum) (oeffentlich anstaltFuerPsychiatrie mitAbteilungFuerPsychiatrie : Bool) (eingewiesen : Wertung) : Option Folge :=
  (fassungAb standP167a mvag2023 tag).map fun f =>
    let art := match f with
      | .alt => anstaltFuerPsychiatrie
      | .neu => anstaltFuerPsychiatrie || mitAbteilungFuerPsychiatrie
    Folge.angeordnet (Wertung.und (Wertung.ofBool (oeffentlich && art)) eingewiesen)

/-- Die Schritte nach draußen. -/
inductive Vorgang where
  | unterbrechung
  | ausgang
  | entlassung
  deriving DecidableEq, Repr

/-- § 167a Abs 2 Satz 1: Unterbrechungen, Ausgänge und Entlassungen sind nur nach Maßgabe der §§ 162 und 166 Z 2 StVG und des § 47 StGB zulässig. Die Entlassung richtet sich nach § 47 StGB, die Unterbrechung nach § 166 Z 2.
@key p167a/abs2/satz1 -/
def vorgangZulaessig (tag : Datum) (v : Vorgang) (nachParagraph162 nachParagraph166Z2 nachParagraph47StGB : Wertung) : Option Folge :=
  if !seit standP167a tag then none
  else some (Folge.nurWenn (Wertung.und nachParagraph162 (match v with
    | .unterbrechung | .ausgang => nachParagraph166Z2
    | .entlassung => nachParagraph47StGB)))

/-- Seit diesem Tag gibt es die §§ 36a und 37a UbG. -/
def ubg2023 : Datum := ⟨2023, 7, 1⟩

/-- § 167a Abs 2 Satz 2 und Z 1: Die §§ 33 bis 38 UbG gelten sinngemäß. `paragraph`: die Nummer mit Buchstaben (`34a`). Die §§ 36a und 37a gibt es erst seit 1. Juli 2023; § 38a an der oberen Grenze ist offen.
@key p167a/abs2/satz2 -/
def ubgGilt (tag : Datum) (paragraph : String) : Option Folge :=
  if !seit standP167a tag then none
  else some (if ["33", "34", "34a", "35", "36", "37", "38"].contains paragraph then .besteht
    else if ["36a", "37a"].contains paragraph then (if seit ubg2023 tag then .besteht else .nichtGeregelt)
    else if paragraph == "38a" then .offen else .nichtGeregelt)

/-- § 167a Abs 2 Z 1: An die Stelle des Unterbringungsgerichts tritt das Vollzugsgericht (§ 162 Abs 2 Z 3, Einzelrichter nach Abs 3). `true`: eine Entscheidung, die nach dem UbG das Unterbringungsgericht trifft.
@key p167a/abs2/z1 -/
def vollzugsgerichtAnstelleUnterbringungsgericht (tag : Datum) (nachUbGBeimUnterbringungsgericht : Bool) : Option Folge :=
  if !seit standP167a tag then none
  else some (Folge.angeordnet (Wertung.ofBool nachUbGBeimUnterbringungsgericht))

/-- § 167a Abs 2 Z 2: Beschränkungen sind auch zulässig, soweit sie zur Abwehr einer Gefahr im Sinne des § 21 Abs 1 StGB notwendig sind. `nachUbG`: das Ergebnis nach den §§ 33 bis 38 UbG.
@key p167a/abs2/z2 -/
def beschraenkungZulaessig (tag : Datum) (nachUbG : Folge) (notwendigGegenGefahr : Wertung) : Option Folge :=
  if !seit standP167a tag then none
  else some (match notwendigGegenGefahr, nachUbG with
    | .ja, _ => .nichtAusgeschlossen
    | .nein, x => x
    | .offen, .besteht => .besteht
    | .offen, .nichtAusgeschlossen => .nichtAusgeschlossen
    | .offen, _ => .offen)

/-- § 167a Abs 3 Satz 1 mit § 71 Abs 2 letzter Satz: Der Bund trägt die Kosten der Unterbringung bis zum nachträglichen Aufschub oder Ende des Vollzugs.
@key p167a/abs3/satz1 -/
def kostenTraegtBund (tag : Datum) (aufschubOderEnde : Option Datum) : Option Folge :=
  if !seit standP167a tag then none
  else some (AustrianLawLean.StVG.Gesundheit.kostenTraegtBund tag aufschubOderEnde)

/-- § 167a Abs 3 Satz 2: Für zusätzliche Aufwendungen kann der Bund mit dem Rechtsträger eine Vergütung vereinbaren, soweit ein Bedarf besteht.
@key p167a/abs3/satz2 -/
def verguetungVereinbarung (tag : Datum) (bedarf zusaetzlicheAufwendungen : Wertung) : Option Folge :=
  if !seit standP167a tag then none
  else some (Folge.angeordnet (Wertung.und bedarf zusaetzlicheAufwendungen))

/-- § 167a Abs 4 Satz 1 mit §§ 48 Abs 3 und 54 Abs 3: Monatliches Hausgeld in Cent, das der Bund überweist. `keineVerguetungOhneVerschulden`: ohne vorsätzliches oder grob fahrlässiges Verschulden keine Arbeitsvergütung möglich.
    `none`: vor dem 1. Juli 2010 oder wenn keiner der beiden Fälle vorliegt (dann regelt § 167a Abs 4 nichts).
@key p167a/abs4/satz1 -/
def hausgeldCent (tag : Datum) (arbeitstherapeutisch keineVerguetungOhneVerschulden : Bool) (niedrigsteArbeitsverguetungCent : Nat) : Option Nat :=
  if !seit standP167a tag then none
  else if arbeitstherapeutisch then AustrianLawLean.StVG.Arbeitspflicht.arbeitstherapieHausgeldCent tag niedrigsteArbeitsverguetungCent
  else if keineVerguetungOhneVerschulden then some (AustrianLawLean.StVG.Arbeitsverguetung.hausgeldOhneArbeitCent niedrigsteArbeitsverguetungCent)
  else none

/-! ## Grenzfälle -/

/-- § 167a Abs 1: beide Anstaltsarten seit 1. März 2023. -/
theorem stvgAufnahmePflichtKrankenanstalt :
    aufnahmePflicht ⟨2023, 3, 1⟩ true false true .ja = some .besteht ∧ aufnahmePflicht ⟨2023, 2, 28⟩ true false true .ja = some .nichtGeregelt
      ∧ aufnahmePflicht ⟨2023, 2, 28⟩ true true false .ja = some .besteht ∧ aufnahmePflicht ⟨2023, 3, 1⟩ false true true .ja = some .nichtGeregelt
      ∧ aufnahmePflicht ⟨2023, 3, 1⟩ true false false .ja = some .nichtGeregelt ∧ aufnahmePflicht ⟨2023, 3, 1⟩ true true false .offen = some .offen
      ∧ aufnahmePflicht ⟨2023, 3, 1⟩ true true false .nein = some .nichtGeregelt ∧ aufnahmePflicht ⟨2010, 6, 30⟩ true true false .ja = none := by decide

/-- § 167a Abs 2 Satz 1. -/
theorem stvgVorgangNurNachMassgabe :
    vorgangZulaessig ⟨2026, 12, 1⟩ .unterbrechung .ja .ja .nein = some .nichtAusgeschlossen
      ∧ vorgangZulaessig ⟨2026, 12, 1⟩ .ausgang .ja .nein .ja = some .ausgeschlossen
      ∧ vorgangZulaessig ⟨2026, 12, 1⟩ .entlassung .ja .nein .ja = some .nichtAusgeschlossen
      ∧ vorgangZulaessig ⟨2026, 12, 1⟩ .entlassung .ja .ja .nein = some .ausgeschlossen
      ∧ vorgangZulaessig ⟨2026, 12, 1⟩ .entlassung .nein .ja .ja = some .ausgeschlossen
      ∧ vorgangZulaessig ⟨2026, 12, 1⟩ .entlassung .offen .ja .ja = some .offen
      ∧ vorgangZulaessig ⟨2010, 6, 30⟩ .entlassung .ja .ja .ja = none := by decide

/-- §§ 33 bis 38 UbG. -/
theorem stvgUbGVerweis :
    ubgGilt ⟨2026, 12, 1⟩ "33" = some .besteht ∧ ubgGilt ⟨2026, 12, 1⟩ "34a" = some .besteht ∧ ubgGilt ⟨2026, 12, 1⟩ "38" = some .besteht
      ∧ ubgGilt ⟨2026, 12, 1⟩ "38a" = some .offen ∧ ubgGilt ⟨2026, 12, 1⟩ "37a" = some .besteht ∧ ubgGilt ⟨2023, 7, 1⟩ "36a" = some .besteht
      ∧ ubgGilt ⟨2023, 6, 30⟩ "37a" = some .nichtGeregelt ∧ ubgGilt ⟨2026, 12, 1⟩ "32" = some .nichtGeregelt ∧ ubgGilt ⟨2010, 6, 30⟩ "33" = none
      ∧ vollzugsgerichtAnstelleUnterbringungsgericht ⟨2026, 12, 1⟩ true = some .besteht
      ∧ vollzugsgerichtAnstelleUnterbringungsgericht ⟨2026, 12, 1⟩ false = some .nichtGeregelt
      ∧ vollzugsgerichtAnstelleUnterbringungsgericht ⟨2010, 6, 30⟩ true = none := by decide

/-- § 167a Abs 2 Z 2. -/
theorem stvgBeschraenkungZurGefahrenabwehr :
    beschraenkungZulaessig ⟨2026, 12, 1⟩ .ausgeschlossen .ja = some .nichtAusgeschlossen
      ∧ beschraenkungZulaessig ⟨2026, 12, 1⟩ .ausgeschlossen .nein = some .ausgeschlossen
      ∧ beschraenkungZulaessig ⟨2026, 12, 1⟩ .ausgeschlossen .offen = some .offen
      ∧ beschraenkungZulaessig ⟨2026, 12, 1⟩ .besteht .offen = some .besteht
      ∧ beschraenkungZulaessig ⟨2026, 12, 1⟩ .nichtAusgeschlossen .offen = some .nichtAusgeschlossen
      ∧ beschraenkungZulaessig ⟨2010, 6, 30⟩ .besteht .ja = none := by decide

/-- § 167a Abs 3: Kosten und Vereinbarung. -/
theorem stvgKostenKrankenanstalt :
    kostenTraegtBund ⟨2026, 12, 1⟩ none = some .besteht ∧ kostenTraegtBund ⟨2026, 12, 1⟩ (some ⟨2026, 11, 1⟩) = some .ausgeschlossen
      ∧ kostenTraegtBund ⟨2010, 6, 30⟩ none = none
      ∧ verguetungVereinbarung ⟨2026, 12, 1⟩ .ja .ja = some .besteht ∧ verguetungVereinbarung ⟨2026, 12, 1⟩ .ja .nein = some .nichtGeregelt
      ∧ verguetungVereinbarung ⟨2026, 12, 1⟩ .nein .ja = some .nichtGeregelt ∧ verguetungVereinbarung ⟨2026, 12, 1⟩ .offen .ja = some .offen
      ∧ verguetungVereinbarung ⟨2010, 6, 30⟩ .ja .ja = none := by decide

/-- § 167a Abs 4: Hausgeld aus einem Bezugsbetrag von 1.000,00 Euro. -/
theorem stvgHausgeldKrankenanstalt :
    hausgeldCent ⟨2026, 12, 1⟩ true false 100000 = some 8000 ∧ hausgeldCent ⟨2026, 12, 1⟩ false true 100000 = some 5000
      ∧ hausgeldCent ⟨2026, 12, 1⟩ false false 100000 = none ∧ hausgeldCent ⟨2010, 6, 30⟩ true false 100000 = none := by decide

/-- Am ersten Tag des ältesten gelesenen Stands gibt es eine Antwort. -/
theorem stvgPsychiatrieStand :
    vorgangZulaessig ⟨2010, 7, 1⟩ .entlassung .ja .ja .ja = some .nichtAusgeschlossen
      ∧ ubgGilt ⟨2010, 7, 1⟩ "33" = some .besteht
      ∧ vollzugsgerichtAnstelleUnterbringungsgericht ⟨2010, 7, 1⟩ true = some .besteht
      ∧ beschraenkungZulaessig ⟨2010, 7, 1⟩ .besteht .ja = some .nichtAusgeschlossen
      ∧ kostenTraegtBund ⟨2010, 7, 1⟩ none = some .besteht
      ∧ verguetungVereinbarung ⟨2010, 7, 1⟩ .ja .ja = some .besteht
      ∧ hausgeldCent ⟨2010, 7, 1⟩ true false 100000 = some 8000 := by decide

end AustrianLawLean.StVG.PsychiatrieAufnahme
