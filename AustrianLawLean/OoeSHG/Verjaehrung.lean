import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.OoeSHG.Ersatz

/-!
# Oberösterreichisches Sozialhilfegesetz 1998: Verjährung der Ersatzansprüche (§ 51 Oö. SHG)

Fassung: RIS, Landesrecht Oberösterreich, Stand 25. Dezember 2026, CC BY 4.0. Gesetzesnummer 10000617. § 51 `LOO40018748`
(ab 1. Jänner 2018, LGBl. Nr. 39/2018).

Zitat (wörtlich): „Ersatzansprüche nach §§ 46 bis 48 verjähren, wenn seit dem Ablauf des Kalenderjahres, in dem die Hilfe geleistet
worden ist, mehr als drei Jahre verstrichen sind. Die Verjährung wird unterbrochen, wenn die Geltendmachung des Kostenersatzes
gemäß § 52 der oder dem Ersatzpflichtigen zugegangen ist.“

## Geltungsbeginn

Die Funktionen nehmen den Tag, an dem die Frage beurteilt wird, und antworten vor dem 1. Jänner 2018 mit `none`: Die Fassung bis 31. Dezember 2017
(`LOO12009184`) hatte zusätzlich eine Verjährung für Schenkungen auf den Todesfall und ließ sichergestellte Ansprüche nicht
verjähren.

## Lesarten

* ‚Mehr als drei Jahre seit dem Ablauf des Kalenderjahres‘: Für Hilfe des Jahres J reicht die Frist bis zum 31. Dezember J + 3.
* Ob ein 31. Dezember an einem freien Tag auf den nächsten Werktag rückt, ordnet das Oö. SHG nicht an (offen zwischen dem
  rechnerischen Tag und dem Werktag nach § 33 Abs 2 AVG).
* Nach einer Unterbrechung nennt das Gesetz keine neue Frist: Ging die Geltendmachung vor dem Fristende zu, ist die Antwort für
  spätere Tage `offen`.

* **COVID-19:** Nach § 2 Abs 1 Z 3 des Verwaltungsrechtlichen COVID-19-Begleitgesetzes (`NOR40222503`) wird die Zeit vom 22. März bis
  30. April 2020 in Verjährungsfristen nicht eingerechnet. Ob das auch für die Verjährung nach § 51 gilt, ist nicht entschieden; für Hilfe
  der Jahre 2017 bis 2019, deren Frist damals lief, ist bis zum um 40 Tage verlängerten Ende `offen`.

## Abgrenzung

Für die Sozialhilfe zum Lebensunterhalt und Wohnen gilt das Oö. Sozialhilfe-Ausführungsgesetz mit eigenen Regeln; sie sind hier nicht
gerechnet.

## Rechtsprechung

Abfrage `judikatur "SHG Oö 1998 §51"` beim VwGH (RIS, 25. Dezember 2026): 0 Treffer.

## Befunde

* **Erst nach drei vollen Jahren (`ooe_verjaehrung_jahresende`):** Ein Anspruch aus Hilfe des Jahres 2026 ist am 31. Dezember 2029 noch
  nicht verjährt, am 1. Jänner 2030 verjährt (der 31. Dezember 2029 ist ein Werktag). Fällt der 31. Dezember auf einen freien Tag
  (etwa 2033, ein Samstag), ist bis zum nächsten Werktag offen.

## Nicht modelliert

* Die Rückerstattung nach § 28 verjährt nach diesem Paragraphen nicht (er nennt nur die §§ 46 bis 48); ob das ABGB eingreift, ist
  nicht untersucht.
* Der Lauf der Frist nach einer Unterbrechung.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 51 Oö. SHG 1998 (Verjährung der Ersatzansprüche) | `ooe_verjaehrung_jahresende`, `unterbrechung_offen`

namespace AustrianLawLean.OoeSHG.Verjaehrung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- § 51 Satz 1: Rechnerisch letzter Tag, an dem die Hilfe des Jahres `jahr` noch nicht verjährt ist. -/
def ende (jahr : Nat) : Datum := ⟨jahr + 3, 12, 31⟩

/-- Das späteste mögliche Ende: für Fristen, die im Frühjahr 2020 liefen (Hilfe 2017 bis 2019), um 40 Tage später (COVID-19). -/
def spaetestesEnde (jahr : Nat) : Datum :=
  if 2017 ≤ jahr ∧ jahr ≤ 2019 then fristendeAvg33 ((ende jahr).plusTage 40) else fristendeAvg33 (ende jahr)

/-- § 51: Ist der Ersatzanspruch für Hilfe des Jahres `jahr` am `tag` verjährt? `zugang`: Tag, an dem die Geltendmachung des Kostenersatzes
    zuging. `none` vor 2018 und wenn der Zugang vor dem Jahr der Hilfe läge. -/
def verjaehrt (jahr : Nat) (tag : Datum) (zugang : Option Datum) : Option Wertung :=
  if Datum.lt tag Ersatz.giltAb || (match zugang with | some z => decide (z.jahr < jahr) | none => false) then none
  else some
    (if Datum.le tag (ende jahr) then .nein
    else match zugang with
      | some z => if Datum.le z (spaetestesEnde jahr) then .offen else if Datum.le tag (spaetestesEnde jahr) then .offen else .ja
      | none => if Datum.le tag (spaetestesEnde jahr) then .offen else .ja)

/-- **Jahresende:** Hilfe aus 2026: am 31. Dezember 2029 nicht verjährt; das Fristende ist ein Montag, also ohne Verschiebung ab
    1. Jänner 2030 verjährt. Hilfe aus 2030: Der 31. Dezember 2033 ist ein Samstag; der 2. Jänner 2034 ist offen, der 3. Jänner
    verjährt. -/
theorem ooe_verjaehrung_jahresende :
    verjaehrt 2026 ⟨2029, 12, 31⟩ none = some .nein ∧ verjaehrt 2026 ⟨2030, 1, 1⟩ none = some .ja ∧
      verjaehrt 2030 ⟨2033, 12, 31⟩ none = some .nein ∧ verjaehrt 2030 ⟨2034, 1, 2⟩ none = some .offen ∧
      verjaehrt 2030 ⟨2034, 1, 3⟩ none = some .ja := by decide +kernel

/-- **Nach dem Zugang innerhalb der Frist ist offen,** was gilt: Das Gesetz sagt, die Verjährung sei unterbrochen, aber nicht, wie
    lange die Frist danach läuft. Ein Zugang nach Fristende ändert nichts. -/
theorem unterbrechung_offen :
    verjaehrt 2026 ⟨2031, 1, 1⟩ (some ⟨2029, 6, 1⟩) = some .offen ∧
      verjaehrt 2026 ⟨2031, 1, 1⟩ (some ⟨2030, 2, 1⟩) = some .ja ∧
      verjaehrt 2026 ⟨2031, 1, 1⟩ none = some .ja := by decide +kernel

/-- **COVID-19:** Hilfe aus 2017: Die Frist endet rechnerisch am 31. Dezember 2020; bis 9. Februar 2021 ist offen, danach verjährt. -/
example : verjaehrt 2017 ⟨2021, 1, 15⟩ none = some .offen ∧ verjaehrt 2017 ⟨2021, 2, 9⟩ none = some .offen ∧
    verjaehrt 2017 ⟨2021, 2, 10⟩ none = some .ja ∧ verjaehrt 2020 ⟨2024, 1, 3⟩ none = some .ja := by decide +kernel

example : verjaehrt 2014 ⟨2017, 12, 31⟩ none = none ∧ verjaehrt 2015 ⟨2018, 1, 1⟩ none = some .nein := by decide +kernel

/-- Ein Zugang vor dem Jahr der Hilfe ist unmöglich; einer im Jahr der Hilfe nicht. -/
example : verjaehrt 2026 ⟨2031, 1, 1⟩ (some ⟨2025, 12, 31⟩) = none ∧
    verjaehrt 2026 ⟨2031, 1, 1⟩ (some ⟨2026, 1, 1⟩) = some .offen := by decide +kernel

/-- **Zugang im verlängerten Zeitraum:** Hilfe aus 2017: Ein Zugang bis zum 9. Februar 2021 macht auch spätere Tage offen, ein Zugang
    am 10. Februar nicht. Am 9. Februar selbst ist offen, auch wenn der Zugang erst später liegt. -/
example : verjaehrt 2017 ⟨2022, 1, 3⟩ (some ⟨2021, 2, 1⟩) = some .offen ∧
    verjaehrt 2017 ⟨2022, 1, 3⟩ (some ⟨2021, 2, 9⟩) = some .offen ∧
    verjaehrt 2017 ⟨2022, 1, 3⟩ (some ⟨2021, 2, 10⟩) = some .ja ∧
    verjaehrt 2017 ⟨2021, 2, 9⟩ (some ⟨2021, 3, 1⟩) = some .offen := by decide +kernel

end AustrianLawLean.OoeSHG.Verjaehrung
