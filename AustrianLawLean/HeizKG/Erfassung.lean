import AustrianLawLean.HeizKG.Uebergang
import AustrianLawLean.HeizKG.Aufteilung
import AustrianLawLean.HeizKG.Begriffe
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Heizkosten: Trennung, Preisanteile und Verbrauchsermittlung (§§ 9, 10, 11 HeizKG)

Fassung: RIS, geltende Fassung vom 22. Dezember 2026, CC BY 4.0, HeizKG (Gesetzesnummer `10007277`): § 9 (`NOR40234268`),
§ 10 (`NOR40234269`), § 11 (`NOR40234270`). Vorfassungen des § 11: `NOR12078883` (Stammfassung, in Geltung bis zur
COVID-19-Novelle), `NOR40222982` (mit Abs 4, BGBl. I Nr. 35/2020, kundgemacht am 5. Mai 2020), `NOR40223005` (nach Ablauf des Abs 4); die Vorfassung des § 9
(`NOR12078881`) nur zum Vergleich.

Zitate:
* **§ 9 HeizKG:**
  * § 9 Abs 1: „Wird von einer gemeinsamen Versorgungsanlage Wärme sowohl für die Heizung als auch für Warmwasser bereitgestellt, so hat der Abgeber die Versorgungskosten für Heizung und Warmwasser gemäß dem Wärmeverbrauch für die Heizung einerseits und für das Warmwasser andererseits zu trennen.“ „Diese Trennung hat nach den Ergebnissen der Messung des jeweiligen Wärmeverbrauchs durch dem Stand der Technik entsprechende Vorrichtungen zu erfolgen.“
  * § 9 Abs 2: „Eine Verpflichtung zur Messung besteht ausnahmsweise dann nicht, wenn die getrennte Messung nicht wirtschaftlich ist.“ „In einem solchen Fall hat die Trennung des Wärmeverbrauchs durch Ermittlung nach Verfahren zu erfolgen, die dem Stand der Technik entsprechen.“
  * § 9 Abs 3: „Ist weder eine Messung nach Abs. 1 noch eine Ermittlung nach Abs. 2 möglich, so sind von den gesamten Versorgungskosten für Heizung und Warmwasser mindestens 50 vH und höchstens 70 vH der Heizung und der jeweilige Rest dem Warmwasser zuzuordnen.“
* **§ 10 HeizKG:**
  * § 10 Abs 1: „Von den Kosten für Heizung und den nach § 9 ermittelten Kostenanteilen für Heizung und Warmwasser hat der Abgeber mindestens 55 vH und höchstens 85 vH der Energiekosten und von den Kosten für Kälte mindestens 80 vH der Energiekosten nach den Verbrauchsanteilen und den jeweiligen Rest nach der versorgbaren Nutzfläche aufzuteilen.“
  * § 10 Abs 2: „Sieht der Wärme- oder Kältelieferungsvertrag in den Fällen der Versorgung nach § 4 Abs. 2 eine Trennung des Preises in einen verbrauchsabhängigen Anteil (Arbeitspreis) und einen verbrauchsunabhängigen Anteil (Grundpreis, Messpreis) vor, so ist der verbrauchsabhängige Anteil für Heizung und Warmwasser zu mindestens 55 vH und der verbrauchsabhängige Anteil für Kälte zu mindestens 80 vH nach den Verbrauchsanteilen und ein allenfalls verbleibender Rest nach der versorgbaren Nutzfläche aufzuteilen.“
* **§ 11 HeizKG:**
  * § 11 Abs 1: „Der Abgeber hat die Verbrauchsanteile – auf der Grundlage des Ergebnisses der Erfassung (Messung) durch geeignete Vorrichtungen – nach einem dem Stand der Technik entsprechenden Verfahren zu ermitteln.“
  * § 11 Abs 2: „Jeder Abnehmer hat die Erfassung (Messung) der Verbrauchsanteile sowie die Feststellung der versorgbaren Nutzfläche in seinem Nutzungsobjekt zu dulden.“
  * § 11 Abs 2a: „Eine Selbstablesung durch den Abnehmer darf höchstens für eine Abrechnungsperiode erfolgen, danach ist die Ablesung wieder durch den Abgeber oder ein besonders darauf ausgerichtetes Unternehmen im Sinne des § 8 Abs. 2 durchzuführen.“ „Die Bekanntgabe der Ergebnisse der Selbstablesung hat in schriftlicher oder elektronischer Form zu erfolgen.“ „Wenn offenkundig unrichtige Selbstablesewerte mitgeteilt werden oder für die der Selbstablesung folgende Abrechnungsperiode keine Ablesung durch den Abgeber oder ein besonders darauf ausgerichtetes Unternehmen ermöglicht wird, ist nach Abs. 3 vorzugehen.“
  * § 11 Abs 3: „Konnten trotz zumutbarer Bemühungen Verbrauchsanteile nicht erfaßt werden, so sind sie durch eine Hochrechnung zu ermitteln, sofern dies nach einem dem Stand der Technik entsprechenden Verfahren möglich ist.“
  * § 11 Abs 3 Satz 2 der Vorfassung `NOR12078883`: „Die beheizbare Nutzfläche, für die auf diese Weise die Verbrauchsanteile ermittelt werden, darf 25 vH nicht übersteigen.“
  * § 11 Abs 4 der Vorfassung `NOR40222982`: „Der letzte Satz des Absatz 3 gilt nicht, soweit die Verbrauchsanteile als Folge der Covid-19-Pandemie auch im Wege einer Selbstablesung nicht erfasst werden konnten.“
* **Anwendungszeitpunkte (§ 29 HeizKG, Daten und Regime aus `HeizKG.Uebergang`):** Abs 1d: § 11 Abs 4 galt ab dem Tag nach der
  Kundmachung von BGBl. I Nr. 35/2020 bis 31. Dezember 2020. Abs 1e: Die §§ 9 bis 11 in der Fassung BGBl. I
  Nr. 101/2021 sind seit dem 5. Juni 2021 in Kraft. Abs 10: Auf die Versorgungskosten einer Periode, die vor dem
  31. Dezember 2021 begonnen hat, findet das Gesetz insoweit Anwendung, als die letzten angewendeten
  Aufteilungsgrundsätze als vereinbart gelten.

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 22. Dezember 2026, Justiz, mit Text, je erste zehn Treffer: § 9 (1 Treffer), § 10 (0 Treffer), § 11 (1 Treffer). Nicht abgefragt: VwGH und VfGH. Beide Rechtssätze sind zu früheren Fassungen ergangen.
* OGH **RS0134298** (`ECLI:AT:OGH0002:2023:RS0134298`, 5Ob203/22x; 2023-02-16): »Nur ein Wärmeabnehmer, dessen Räumlichkeiten mit beiden Arten der Wärme (also sowohl Heizungswärme als auch Warmwasser) versorgt sind, ist für beide Bereiche zur umfassenden Antragstellung im Sinne des § 6 HeizKG berechtigt. Fehlt hingegen eine Versorgung mit Warmwasser, so können diese Wärmeabnehmer nicht verlangen, dass das Gebäude nachträglich mit entsprechenden Vorrichtungen zur Erfassung des Warmwasserverbrauchs ausgestattet wird.« Zum Antragsumfang, siehe `HeizKG.Ausstattung.antragsUmfang`; zur Trennung sagt er nichts.
* OGH **RS0131738** (`ECLI:AT:OGH0002:2017:RS0131738`, 5Ob6/17v; 5Ob83/18v; 2018-06-12): »Jedenfalls kann keine Hochrechnung für einen während des gesamten Abrechnungszeitraums demontiert gewesenen Heizkörper angestellt werden, wenn die anderen vorhandenen Heizkörper keinen Verbrauch aufgewiesen haben.« Zur Vorfassung; die Hochrechnung bleibt an den Stand der Technik gebunden, der Fall ist nicht als eigene Regel modelliert.

## Spannungen

* **Messung unmöglich:** § 9 Abs 2 nimmt nur die unwirtschaftliche Messung von der Messpflicht aus. Ist die Messung nicht möglich, aber eine Ermittlung möglich, sagt der Wortlaut nicht, ob ermittelt werden muss; Abs 3 verlangt, dass auch keine Ermittlung nach Abs 2 möglich ist. Das Modell sagt ‚nicht geregelt‘.
* **Inkrafttreten und Übergang:** Nach § 29 Abs 1e sind die neuen §§ 9 und 10 seit dem 5. Juni 2021 in Kraft, Abs 10 sagt für Perioden mit Beginn vor dem 31. Dezember 2021 aber nur, dass die letzten angewendeten Aufteilungsgrundsätze als vereinbart gelten. Ob für eine solche Periode, die nicht vor dem 5. Juni 2021 endet, die neue oder die alte Trennungs- und Preisregel gilt, ist nicht gesagt: Die Funktionen liefern ‚Übergang offen‘.
* **Hochrechnung ohne Schwelle:** Die geltende Fassung kennt keine Flächengrenze mehr, die Vorfassungen 25 vH. Welche für Perioden gilt, die vor dem 31. Dezember 2021 beginnen und erst nach dem 4. Juni 2021 enden, sagt das Gesetz nicht ausdrücklich (§ 29 Abs 10).

## Befunde

* **Trennung (`trennverfahren_beispiele`):** Messen vor Ermitteln, Ermitteln vor der Quote des Abs 3.
* **Preisanteile (`arbeitspreis_teilung_summe`):** Nach § 10 Abs 2 gibt es nur eine Untergrenze (55 bzw. 80 vH), keine Obergrenze außer 100; die Teile verlieren keinen Cent.
* **Grund- und Messpreis nach Fläche (`arbeitspreis_toepfe_summe`, `arbeitspreis_aufteilung_beispiele`):** Der Satz
  gilt nur dem Arbeitspreis.
* **Selbstablesung (`selbstablesung_nur_einmal`, `folge_selbstablesung_beispiele`).**
* **Flächengrenze der Vorfassung (`flaechengrenze_beispiele`):** 25 vH genau sind zulässig, mehr nicht; der pandemiebedingt nicht erfasste Teil zählt nicht („soweit“).

**Annahmen:**
1. Die geltende Trennungs- und Preisregel der §§ 9 und 10 gilt für Perioden, die am oder nach dem 31. Dezember 2021 beginnen (§ 29 Abs 10). Für frühere Perioden, die vor dem 5. Juni 2021 enden, sagt das Modell ‚altes Recht‘ (die geltende Fassung war noch nicht in Kraft), für die anderen ‚Übergang offen‘.
2. Eine Selbstablesung für ‚höchstens eine Abrechnungsperiode‘ wird als Zahl der unmittelbar aufeinander folgenden selbst abgelesenen Perioden gelesen, weil danach ‚wieder‘ durch den Abgeber abzulesen ist.
3. Die Flächengrenze wird als Anteil an der gesamten beheizbaren Nutzfläche des Gebäudes verstanden.
4. § 11 Abs 4 (Pandemie) wird nur für Perioden angewendet, deren Ende in seine Geltungszeit fällt (6. Mai bis 31. Dezember 2020). § 29 Abs 1d regelt nur In- und Außerkrafttreten und nennt kein Periodenende; außerhalb bleibt es ‚Übergang offen‘.

**Grenze:** Für Perioden vor dem 5. Juni 2021 sagt ‚altes Recht‘ nur, dass nicht die geltende Fassung gerechnet wird. Ob und wie das HeizKG für ältere Perioden gilt (§ 29 Abs 2 bis 9, etwa die schriftliche Vereinbarung nach Abs 7), beantwortet nicht dieses Modul, sondern `HeizKG.Uebergang`.

**Mutation** (`tools/mutiere.py`, 22. Dezember 2026, Stand nach dem Review): die geänderten Definitionen 86 gültige Mutanten, alle getötet; nach der Behebung der Review-Befunde `arbeitspreisToepfe` und
`aufteilungArbeitspreis` 6 gültige Mutanten, alle getötet.

## Nicht modelliert

* @nicht-modelliert p9/abs3: Die Quote des Abs 3 ist in `HeizKG.Aufteilung.trennungsprozent` modelliert.
* @nicht-modelliert p10/abs1: Der Rahmen des Abs 1 ist in `HeizKG.Aufteilung.verbrauchsprozent` und `HeizKG.Aufteilung.aufteilung` modelliert.
* @nicht-modelliert p11/abs3/satz2: RIS-Anmerkung, § 11 Abs 4 ist außer Kraft.
* Die Hochrechnung selbst (Stand der Technik) und die Wahl des Verfahrens; die Wirksamkeit von Vereinbarungen nach § 13.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 9 bis 11 HeizKG, OGH RS0131738 | `trennverfahren_beispiele`, `arbeitspreis_teilung_summe`, `arbeitspreis_toepfe_summe`, `selbstablesung_nur_einmal`, `flaechengrenze_beispiele`

namespace AustrianLawLean.HeizKG.Erfassung

open AustrianLawLean.HeizKG.Uebergang (periodenlage aufteilungsrecht pandemiezeit)

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.HeizKG.Aufteilung
open AustrianLawLean.HeizKG.Begriffe

/-! ## Trennung von Heizung und Warmwasser (§ 9 Abs 1 und 2) -/

/-- Wie die Trennung zu erfolgen hat. -/
inductive Trennverfahren where
  | messung
  | ermittlung
  /-- § 9 Abs 3: Zuordnung innerhalb von 50 bis 70 vH (`HeizKG.Aufteilung.trennungsprozent`). -/
  | zuordnungNachAbsatz3
  /-- Die Anlage stellt nicht Wärme für Heizung und Warmwasser bereit: keine Trennung. -/
  | keineTrennung
  | nichtGeregelt
  | offen
  /-- Beginn vor dem 31. Dezember 2021 und Ende vor dem 5. Juni 2021 (Annahme 1). -/
  | altesRecht
  /-- Beginn vor dem 31. Dezember 2021, Ende nicht vor dem 5. Juni 2021 (Spannung). -/
  | uebergangOffen
  deriving DecidableEq, Repr

/-- § 9 Abs 1 und 2 (Abs 3 für die Quote): das Verfahren. Messung nach dem Stand der Technik, wenn möglich und
    wirtschaftlich; bei unwirtschaftlicher Messung die Ermittlung; ist weder Messung noch Ermittlung möglich, die
    Zuordnung nach Abs 3. Ist die Messung unmöglich, aber nicht als unwirtschaftlich gesehen, und eine
    Ermittlung möglich, sagt der Wortlaut nichts (Spannung).

    @key p9/abs1/satz1-2, p9/abs2/satz1-2 -/
def trennverfahren (periodenBeginn periodenEnde : Datum) (heizungUndWarmwasser : Bool)
    (messungMoeglich messungWirtschaftlich ermittlungMoeglich : Wertung) : Trennverfahren :=
  if aufteilungsrecht periodenBeginn periodenEnde = .vorfassung then .altesRecht
  else if aufteilungsrecht periodenBeginn periodenEnde = .offen then .uebergangOffen
  else if heizungUndWarmwasser = false then .keineTrennung
  else match messungMoeglich, messungWirtschaftlich, ermittlungMoeglich with
    | .ja, .ja, _ => .messung
    | _, .nein, .ja => .ermittlung
    | .nein, _, .nein => .zuordnungNachAbsatz3
    | .ja, .nein, .nein => .nichtGeregelt
    | .nein, _, .ja => .nichtGeregelt
    | _, _, _ => .offen

/-- Ein Fall je Ausgang; bei Beginn vor dem 31. Dezember 2021 entscheidet das Periodenende: vor dem 5. Juni 2021
    altes Recht, sonst offen. -/
theorem trennverfahren_beispiele :
    trennverfahren ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true .ja .ja .offen = .messung ∧
    trennverfahren ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true .ja .nein .ja = .ermittlung ∧
    trennverfahren ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true .nein .offen .nein = .zuordnungNachAbsatz3 ∧
    trennverfahren ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true .nein .nein .ja = .ermittlung ∧
    trennverfahren ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true .ja .nein .nein = .nichtGeregelt ∧
    trennverfahren ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true .nein .ja .ja = .nichtGeregelt ∧
    trennverfahren ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true .offen .ja .ja = .offen ∧
    trennverfahren ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ true .offen .nein .ja = .ermittlung ∧
    trennverfahren ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ false .ja .ja .ja = .keineTrennung ∧
    trennverfahren ⟨2021, 12, 30⟩ ⟨2022, 12, 29⟩ true .ja .ja .ja = .uebergangOffen ∧
    trennverfahren ⟨2020, 6, 6⟩ ⟨2021, 6, 5⟩ true .ja .ja .ja = .uebergangOffen ∧
    trennverfahren ⟨2020, 6, 5⟩ ⟨2021, 6, 4⟩ true .ja .ja .ja = .altesRecht ∧
    trennverfahren ⟨2021, 12, 31⟩ ⟨2022, 12, 30⟩ true .ja .ja .ja = .messung := by decide

/-! ## Verbrauchsabhängiger Preisanteil (§ 10 Abs 2) -/

/-- Prüfung eines Anteils nach § 10 Abs 2. -/
inductive Anteilspruefung where
  | zulaessig
  /-- Unter dem Mindestsatz. -/
  | unterMindestsatz
  /-- Mehr als der gesamte Arbeitspreis. -/
  | ueberHundert
  /-- Keine Versorgung nach § 4 Abs 2 oder der Vertrag trennt nicht: § 10 Abs 2 gilt nicht. -/
  | nichtGeregelt
  /-- Beginn vor dem 31. Dezember 2021 und Ende vor dem 5. Juni 2021 (Annahme 1). -/
  | altesRecht
  /-- Beginn vor dem 31. Dezember 2021, Ende nicht vor dem 5. Juni 2021 (Spannung). -/
  | uebergangOffen
  deriving DecidableEq, Repr

/-- § 10 Abs 2: der Mindestsatz des verbrauchsabhängigen Anteils (Arbeitspreis) nach Verbrauch. -/
def mindestsatzArbeitspreis : Energieart → Nat
  | .heizungWarmwasser => 55
  | .kaelte => 80

/-- § 10 Abs 2: Zulässigkeit eines Prozentsatzes für den Arbeitspreis in den Fällen der Versorgung nach § 4 Abs 2,
    wenn der Liefervertrag in Arbeitspreis und Grundpreis trennt. Anders als Abs 1 nennt Abs 2 keine Obergrenze.

    @key p10/abs2 -/
def anteilPruefen (periodenBeginn periodenEnde : Datum) (art : Energieart)
    (versorgungNach4Abs2 liefervertragTrennt : Bool) (prozent : Nat) : Anteilspruefung :=
  if aufteilungsrecht periodenBeginn periodenEnde = .vorfassung then .altesRecht
  else if aufteilungsrecht periodenBeginn periodenEnde = .offen then .uebergangOffen
  else if versorgungNach4Abs2 = false then .nichtGeregelt
  else if liefervertragTrennt = false then .nichtGeregelt
  else if prozent < mindestsatzArbeitspreis art then .unterMindestsatz
  else if 100 < prozent then .ueberHundert
  else .zulaessig

/-- Die Grenzwerte beidseitig: 54 und 55 vH Wärme, 79 und 80 vH Kälte, 100 und 101; beide Voraussetzungen; die
    Stichtage. -/
theorem arbeitspreis_grenzen :
    anteilPruefen ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .heizungWarmwasser true true 54 = .unterMindestsatz ∧
    anteilPruefen ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .heizungWarmwasser true true 55 = .zulaessig ∧
    anteilPruefen ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .kaelte true true 79 = .unterMindestsatz ∧
    anteilPruefen ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .kaelte true true 80 = .zulaessig ∧
    anteilPruefen ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .heizungWarmwasser true true 100 = .zulaessig ∧
    anteilPruefen ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .heizungWarmwasser true true 101 = .ueberHundert ∧
    anteilPruefen ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .heizungWarmwasser true false 55 = .nichtGeregelt ∧
    anteilPruefen ⟨2025, 1, 1⟩ ⟨2025, 12, 31⟩ .heizungWarmwasser false true 55 = .nichtGeregelt ∧
    anteilPruefen ⟨2020, 6, 5⟩ ⟨2021, 6, 4⟩ .kaelte true true 80 = .altesRecht ∧
    anteilPruefen ⟨2020, 6, 6⟩ ⟨2021, 6, 5⟩ .kaelte true true 80 = .uebergangOffen ∧
    anteilPruefen ⟨2021, 12, 30⟩ ⟨2022, 12, 29⟩ .kaelte true true 80 = .uebergangOffen := by decide

/-- § 10 Abs 2: Teilung des Arbeitspreises (Cent) in den Verbrauchsteil (abgerundet) und den Rest nach Fläche. -/
def arbeitspreisTeilung (arbeitspreis prozent : Nat) : Nat × Nat :=
  (teilProzent arbeitspreis prozent, arbeitspreis - teilProzent arbeitspreis prozent)

/-- Kein Cent geht verloren, wenn der Anteil höchstens 100 ist. -/
theorem arbeitspreis_teilung_summe (a p : Nat) (h : p ≤ 100) :
    (arbeitspreisTeilung a p).1 + (arbeitspreisTeilung a p).2 = a := by
  have h1 : teilProzent a p ≤ a :=
    Nat.div_le_of_le_mul (by
      have := Nat.mul_le_mul_left a h
      omega)
  simp only [arbeitspreisTeilung]
  omega

/-- Rechnung: 1 000 Euro Arbeitspreis bei 55 vH: 550 Euro nach Verbrauch, 450 Euro nach Fläche; Abrunden bei
    krummen Beträgen. -/
theorem arbeitspreis_beispiele :
    arbeitspreisTeilung 100000 55 = (55000, 45000) ∧ arbeitspreisTeilung 99 55 = (54, 45) := by decide

/-! ## Aufteilung bei Arbeits-, Grund- und Messpreis (§ 10 Abs 2, § 12) -/

/-- Die beiden Töpfe bei getrennten Preisen: (nach Verbrauch, nach Fläche). Der Satz gilt nur dem Arbeitspreis;
    Grundpreis, Messpreis und sonstige Kosten des Betriebes gehen mit dem Rest nach der Fläche (§ 12). -/
def arbeitspreisToepfe (arbeitspreis grundUndMesspreis sonstige prozent : Nat) : Nat × Nat :=
  ((arbeitspreisTeilung arbeitspreis prozent).1,
    (arbeitspreisTeilung arbeitspreis prozent).2 + grundUndMesspreis + sonstige)

/-- Kein Cent geht zwischen den Töpfen verloren. -/
theorem arbeitspreis_toepfe_summe (a g s p : Nat) (h : p ≤ 100) :
    (arbeitspreisToepfe a g s p).1 + (arbeitspreisToepfe a g s p).2 = a + g + s := by
  have := arbeitspreis_teilung_summe a p h
  simp only [arbeitspreisToepfe]
  omega

/-- § 10 Abs 2 und § 12: Aufteilung auf die Nutzungsobjekte bei getrennten Preisen. `none`: Arbeitspreis oder Grund-
    und Messpreis sind nicht getrennt bekannt.

    @key p12 -/
def aufteilungArbeitspreis (arbeitspreis grundUndMesspreis : Option Nat) (sonstige prozent : Nat)
    (verbrauch flaechen : List Nat) : Option (List Nat) :=
  match arbeitspreis, grundUndMesspreis with
  | some a, some g =>
    let t := arbeitspreisToepfe a g sonstige prozent
    some (List.zipWith (· + ·) (ABGB.Miteigentum.verteile t.1 verbrauch) (ABGB.Miteigentum.verteile t.2 flaechen))
  | _, _ => none

/-- 6 000 Euro Arbeitspreis, 4 000 Euro Grund- und Messpreis, 1 000 Euro sonstige Kosten, 90 vH: nach Verbrauch nur
    5 400 Euro. Der Satz auf die gesamten Energiekosten (`aufteilung`) ergäbe ein anderes Ergebnis. Ohne getrennte
    Beträge gibt es keines. -/
theorem arbeitspreis_aufteilung_beispiele :
    arbeitspreisToepfe 600000 400000 100000 90 = (540000, 560000) ∧
    aufteilungArbeitspreis (some 600000) (some 400000) 100000 90 [1, 3] [1, 1] = some [415000, 685000] ∧
    aufteilung ⟨1000000, 100000⟩ 90 [1, 3] [1, 1] = [325000, 775000] ∧
    aufteilungArbeitspreis none (some 400000) 100000 90 [1, 3] [1, 1] = none ∧
    aufteilungArbeitspreis (some 600000) none 100000 90 [1, 3] [1, 1] = none := by decide

/-! ## Ermittlung der Verbrauchsanteile (§ 11 Abs 1, 2) -/

/-- § 11 Abs 1: Die Ermittlung genügt, wenn sie auf der Erfassung durch geeignete Vorrichtungen beruht und ein
    Verfahren nach dem Stand der Technik verwendet; beides sind Wertungen.

    @key p11/abs1 -/
def ermittlungOrdnungsgemaess (erfassungGeeignet verfahrenStandDerTechnik : Wertung) : Wertung :=
  Wertung.und erfassungGeeignet verfahrenStandDerTechnik

/-- Ein verneintes Erfordernis genügt für nein. -/
theorem verbrauchsermittlung_beispiele :
    ermittlungOrdnungsgemaess .ja .ja = .ja ∧ ermittlungOrdnungsgemaess .ja .nein = .nein ∧
    ermittlungOrdnungsgemaess .offen .ja = .offen := by decide

/-- Was in einem Nutzungsobjekt geschehen soll. -/
inductive Massnahme where
  | erfassungVerbrauch
  | feststellungNutzflaeche
  | sonstigeMassnahme
  deriving DecidableEq, Repr

/-- § 11 Abs 2: Der Abnehmer hat die Erfassung der Verbrauchsanteile und die Feststellung der Nutzfläche in seinem
    Nutzungsobjekt zu dulden. Zu anderen Maßnahmen oder fremden Objekten sagt Abs 2 nichts (`none`).

    @key p11/abs2 -/
def hatZuDulden (massnahme : Massnahme) (imEigenenNutzungsobjekt : Bool) : Option Bool :=
  if imEigenenNutzungsobjekt = false then none
  else match massnahme with
    | .erfassungVerbrauch => some true
    | .feststellungNutzflaeche => some true
    | .sonstigeMassnahme => none

/-- Beide Maßnahmen im eigenen Objekt, sonst keine Aussage. -/
theorem dulden_beispiele :
    hatZuDulden .erfassungVerbrauch true = some true ∧ hatZuDulden .feststellungNutzflaeche true = some true ∧
    hatZuDulden .erfassungVerbrauch false = none ∧ hatZuDulden .sonstigeMassnahme true = none := by decide

/-! ## Selbstablesung (§ 11 Abs 2a) -/

/-- § 11 Abs 2a Satz 1: zulässig ist eine Selbstablesung für höchstens eine Periode in Folge (Annahme 2);
    `perioden` zählt die unmittelbar aufeinander folgenden selbst abgelesenen Perioden einschließlich der
    betrachteten. `none`: Stichtag vor dem 5. Juni 2021, die Vorfassungen kannten Abs 2a nicht.

    @key p11/abs2a/satz1 -/
def selbstablesungZulaessig (stichtag : Datum) (perioden : Nat) : Option Bool :=
  if Datum.lt stichtag inkrafttreten2021 then none else some (perioden ≤ 1)

/-- Eine Periode ja, zwei nicht; am Tag vor dem 5. Juni 2021 nichts. -/
theorem selbstablesung_nur_einmal :
    selbstablesungZulaessig ⟨2025, 1, 1⟩ 1 = some true ∧ selbstablesungZulaessig ⟨2025, 1, 1⟩ 2 = some false ∧
    selbstablesungZulaessig ⟨2021, 6, 4⟩ 1 = none ∧ selbstablesungZulaessig ⟨2021, 6, 5⟩ 1 = some true := by
  decide

/-- Form der Bekanntgabe. -/
inductive Form where
  | schriftlich
  | elektronisch
  | muendlich
  deriving DecidableEq, Repr

/-- § 11 Abs 2a Satz 2: in schriftlicher oder elektronischer Form. `none`: Stichtag vor dem 5. Juni 2021.

    @key p11/abs2a/satz2 -/
def bekanntgabeFormErfuellt (stichtag : Datum) (form : Form) : Option Bool :=
  if Datum.lt stichtag inkrafttreten2021 then none
  else some (match form with
    | .schriftlich => true
    | .elektronisch => true
    | .muendlich => false)

/-- Mündlich genügt nicht; vor dem 5. Juni 2021 nichts. -/
theorem selbstablese_form_beispiele :
    bekanntgabeFormErfuellt ⟨2025, 1, 1⟩ .schriftlich = some true ∧
    bekanntgabeFormErfuellt ⟨2025, 1, 1⟩ .elektronisch = some true ∧
    bekanntgabeFormErfuellt ⟨2025, 1, 1⟩ .muendlich = some false ∧
    bekanntgabeFormErfuellt ⟨2021, 6, 4⟩ .schriftlich = none ∧
    bekanntgabeFormErfuellt ⟨2021, 6, 5⟩ .schriftlich = some true := by decide

/-- Folge einer Selbstablesung. -/
inductive Ablesefolge where
  /-- § 11 Abs 2a Satz 3: nach Abs 3 (Hochrechnung) vorzugehen. -/
  | nachAbsatz3
  | nichtGeregelt
  | offen
  /-- Stichtag vor dem 5. Juni 2021: die Vorfassungen kannten Abs 2a nicht. -/
  | altesRecht
  deriving DecidableEq, Repr

/-- § 11 Abs 2a Satz 3: nach Abs 3 ist vorzugehen, wenn offenkundig unrichtige Werte mitgeteilt wurden oder für
    die folgende Periode keine Ablesung durch Abgeber oder Unternehmen ermöglicht wird. `folgeAblesungErmoeglicht`
    ist `none`, solange das nicht feststeht.

    @key p11/abs2a/satz3 -/
def folgeSelbstablesung (stichtag : Datum) (offenkundigUnrichtig : Wertung)
    (folgeAblesungErmoeglicht : Option Bool) : Ablesefolge :=
  if Datum.lt stichtag inkrafttreten2021 then .altesRecht
  else match offenkundigUnrichtig, folgeAblesungErmoeglicht with
    | .ja, _ => .nachAbsatz3
    | _, some false => .nachAbsatz3
    | .nein, some true => .nichtGeregelt
    | _, _ => .offen

/-- Jeder der beiden Gründe genügt; vor dem 5. Juni 2021 altes Recht. -/
theorem folge_selbstablesung_beispiele :
    folgeSelbstablesung ⟨2025, 1, 1⟩ .ja (some true) = .nachAbsatz3 ∧
    folgeSelbstablesung ⟨2025, 1, 1⟩ .nein (some false) = .nachAbsatz3 ∧
    folgeSelbstablesung ⟨2025, 1, 1⟩ .ja none = .nachAbsatz3 ∧
    folgeSelbstablesung ⟨2025, 1, 1⟩ .offen (some false) = .nachAbsatz3 ∧
    folgeSelbstablesung ⟨2025, 1, 1⟩ .nein (some true) = .nichtGeregelt ∧
    folgeSelbstablesung ⟨2025, 1, 1⟩ .offen (some true) = .offen ∧
    folgeSelbstablesung ⟨2025, 1, 1⟩ .nein none = .offen ∧
    folgeSelbstablesung ⟨2021, 6, 4⟩ .ja none = .altesRecht ∧
    folgeSelbstablesung ⟨2021, 6, 5⟩ .ja none = .nachAbsatz3 := by decide

/-! ## Fehlende Erfassung (§ 11 Abs 3) -/

/-- Folge, wenn Anteile nicht erfasst werden konnten. -/
inductive Erfassungsfolge where
  | hochrechnung
  /-- Alle Anteile wurden erfasst, oder die Bedingungen der Hochrechnung fehlen: Abs 3 sagt nichts. -/
  | nichtGeregelt
  | offen
  deriving DecidableEq, Repr

/-- § 11 Abs 3 Satz 1: Konnten trotz zumutbarer Bemühungen Verbrauchsanteile nicht erfasst werden, ist
    hochzurechnen, sofern ein Verfahren nach dem Stand der Technik das ermöglicht.

    @key p11/abs3/satz1 -/
def hochrechnung (nichtErfasst : Bool) (zumutbareBemuehungen verfahrenMoeglich : Wertung) : Erfassungsfolge :=
  if nichtErfasst = false then .nichtGeregelt
  else match Wertung.und zumutbareBemuehungen verfahrenMoeglich with
    | .ja => .hochrechnung
    | .nein => .nichtGeregelt
    | .offen => .offen

/-- Die drei Ausgänge. -/
theorem hochrechnung_beispiele :
    hochrechnung true .ja .ja = .hochrechnung ∧ hochrechnung true .ja .nein = .nichtGeregelt ∧
    hochrechnung true .offen .ja = .offen ∧ hochrechnung false .ja .ja = .nichtGeregelt := by decide

/-! ## Flächengrenze der Vorfassung -/

/-- Ergebnis der Flächengrenze. -/
inductive Flaechengrenze where
  | eingehalten
  | ueberschritten
  /-- Geltende Fassung: keine Flächengrenze mehr. -/
  | keineGrenze
  /-- Welche Fassung gilt, sagt das Gesetz nicht (§ 29 Abs 10). -/
  | uebergangOffen
  deriving DecidableEq, Repr

/-- § 11 Abs 3 Satz 2 der Vorfassung, Abs 4 (COVID) und § 29 Abs 10: die Grenze von 25 vH der beheizbaren
    Nutzfläche (Flächen in Hundertstel Quadratmetern). `pandemieFlaeche` ist der Teil, dessen Anteile wegen
    der Pandemie auch durch Selbstablesung nicht erfasst werden konnten („soweit“); er zählt nur bei Perioden,
    die zwischen 6. Mai und 31. Dezember 2020 enden (Annahme 4), sonst ist offen, ob Abs 4 wirkt.

    Für Perioden, die vor dem 1. Oktober 1992 begonnen haben (§ 29 Abs 2), sagt die Funktion nichts.
    Perioden mit Ende vor dem 5. Juni 2021 unterliegen der Vorfassung, Perioden mit Beginn ab dem
    31. Dezember 2021 keiner Grenze, dazwischen sagt das Gesetz nichts Sicheres.

    Als historisch gekennzeichnet (§ 11 `NOR12078883`, `NOR40222982`, `NOR40223005`). -/
def flaechengrenzeAltesRecht (periodenBeginn periodenEnde : Datum) (hochgerechnet pandemieFlaeche gesamt : Nat) :
    Flaechengrenze :=
  if periodenlage periodenBeginn periodenEnde = .neu then .keineGrenze
  else if periodenlage periodenBeginn periodenEnde ≠ .vorher then .uebergangOffen
  else if hochgerechnet * 4 ≤ gesamt then .eingehalten
  else if (hochgerechnet - pandemieFlaeche) * 4 ≤ gesamt then
    if pandemiezeit periodenEnde then .eingehalten
    else .uebergangOffen
  else .ueberschritten

/-- 25 vH genau sind zulässig, 26 vH nicht; der pandemiebedingt nicht erfasste Teil wird abgezogen; neue
    Perioden haben keine Grenze. -/
theorem flaechengrenze_beispiele :
    flaechengrenzeAltesRecht ⟨2019, 1, 1⟩ ⟨2019, 12, 31⟩ 2500 0 10000 = .eingehalten ∧
    flaechengrenzeAltesRecht ⟨1992, 9, 30⟩ ⟨1993, 9, 29⟩ 0 0 10000 = .uebergangOffen ∧
    flaechengrenzeAltesRecht ⟨1992, 10, 1⟩ ⟨1993, 9, 30⟩ 0 0 10000 = .eingehalten ∧
    flaechengrenzeAltesRecht ⟨2019, 1, 1⟩ ⟨2019, 12, 31⟩ 2501 0 10000 = .ueberschritten ∧
    flaechengrenzeAltesRecht ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ 3000 500 10000 = .eingehalten ∧
    flaechengrenzeAltesRecht ⟨2020, 1, 1⟩ ⟨2020, 12, 31⟩ 3001 500 10000 = .ueberschritten ∧
    flaechengrenzeAltesRecht ⟨2020, 6, 1⟩ ⟨2021, 5, 31⟩ 3000 500 10000 = .uebergangOffen ∧
    flaechengrenzeAltesRecht ⟨2015, 1, 1⟩ ⟨2015, 12, 31⟩ 3000 500 10000 = .uebergangOffen ∧
    flaechengrenzeAltesRecht ⟨2019, 5, 6⟩ ⟨2020, 5, 5⟩ 3000 500 10000 = .uebergangOffen ∧
    flaechengrenzeAltesRecht ⟨2019, 5, 7⟩ ⟨2020, 5, 6⟩ 3000 500 10000 = .eingehalten ∧
    flaechengrenzeAltesRecht ⟨2020, 1, 2⟩ ⟨2021, 1, 1⟩ 3000 500 10000 = .uebergangOffen ∧
    flaechengrenzeAltesRecht ⟨2020, 6, 5⟩ ⟨2021, 6, 4⟩ 2500 0 10000 = .eingehalten ∧
    flaechengrenzeAltesRecht ⟨2020, 6, 6⟩ ⟨2021, 6, 5⟩ 2500 0 10000 = .uebergangOffen ∧
    flaechengrenzeAltesRecht ⟨2021, 12, 30⟩ ⟨2022, 12, 29⟩ 9000 0 10000 = .uebergangOffen ∧
    flaechengrenzeAltesRecht ⟨2021, 12, 31⟩ ⟨2022, 12, 30⟩ 9000 0 10000 = .keineGrenze := by decide

end AustrianLawLean.HeizKG.Erfassung
