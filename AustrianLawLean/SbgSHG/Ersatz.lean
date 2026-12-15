/-!
# Salzburg: Ersatz von Sozialhilfeleistungen (§§ 43 bis 45 Salzburger Sozialhilfegesetz)

Fassung: RIS, Stand 15. Dezember 2026, CC BY 4.0. Salzburger Sozialhilfegesetz (S.SHG, LGBl. Nr. 19/1975, Gesetzesnummer 10000242).
Dokumentnummern: § 43 `LSB40028127` (Fassung ab 1. Juni 2024), § 44 `LSB40009622` (ab 1. Juli 2008), § 45
`LSB40024120` (ab 18. Juli 2020), § 17 `LSB40028717` (ab 1. Jänner 2025), jeweils laut RIS.

Zitate (wörtlich, Auszüge):
* **§ 43 Abs 1 Satz 1:** „Der Sozialhilfeempfänger ist zum Ersatz der für ihn aufgewendeten Kosten verpflichtet, wenn
  nachträglich bekannt wird, dass er zur Zeit der Hilfeleistung hinreichendes Einkommen hatte, auch wenn er über
  dieses zum Zeitpunkt der Entscheidung über den Kostenersatz nicht mehr verfügt.“
* **§ 43 Abs 1 Satz 3:** „Ein entsprechender Kostenersatz darf dabei nur verlangt werden, wenn das nachträglich
  hervorgekommene Einkommen einem Zeitraum zugerechnet werden kann, in dem Sozialhilfe gewährt wurde.“
* **§ 43 Abs 1 Satz 4:** „Der Ersatz darf insoweit nicht verlangt werden, als dadurch der Erfolg der Hilfeleistung
  gefährdet würde.“
* **§ 43 Abs 2 Satz 2:** „Die Erben haften jedoch stets nur bis zur Höhe des Wertes des Nachlasses.“
* **§ 44 Abs 2:** „Der Kostenersatz im Rahmen der Sozialhilfe entfällt: a) für Kinder gegenüber Eltern, b) für Eltern
  gegenüber großjährigen Kindern.“
* **§ 45 Abs 1 Satz 1:** „Die Ersatzansprüche nach den §§ 43 und 44 sind von der Behörde bei der Hilfegewährung nach
  § 17 längstens innerhalb von fünf Jahren nach Ablauf des Kalenderjahres, in dem die Hilfe gewährt worden ist,
  geltend zu machen.“
* **§ 45 Abs 2:** „Die Geltendmachung der Ersatzansprüche gegenüber unterhaltspflichtigen Personen darf die
  wirtschaftliche Existenz der Ersatzpflichtigen und den Unterhalt der Angehörigen sowie des Lebensgefährten nicht
  gefährden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (15. 12. 2026, RIS): `judikatur "Sozialhilfe Kostenersatz Verjährung" --gericht Vwgh` (0 Treffer), `judikatur "Sozialhilfe Ersatzanspruch Erben" --gericht Justiz` (0 Treffer), `judikatur "Sozialhilfe Kostenersatz Erben Nachlass" --gericht Lvwg` (0 Treffer), `judikatur "Sozialhilfe" --gericht Vwgh` (72 Treffer, davon 10 gezeigt). Unter den gezeigten Treffern ist ein Rechtssatz zum Kostenersatz, der die Ländervereinbarung über den Kostenersatz in Angelegenheiten der Sozialhilfe betrifft (VwGH Ra 2019/10/0085, ECLI:AT:VWGH:2021:RA2019100085.L01). Er betrifft den Kostenausgleich zwischen den Ländern und nicht die Fristen oder Ausnahmen dieses Gesetzes; er ist deshalb kein Rechtssatz zu den hier modellierten Regeln.
Die Regeln selbst sind Wortlaut; eine Auslegung ist hier nicht behauptet.

## Befunde

* **Fünfjahresfrist nur bei Unterbringung (`frist_grenze_heim`):** Die Frist des § 45 Abs 1 gilt nach ihrem Wortlaut
  für die Hilfegewährung nach § 17 (Unterbringung in Anstalten oder Heimen). Für andere Hilfen nennt die Vorschrift
  keine Frist (`ausserhalb_heim_nicht_geregelt`); das Modell sagt dort „nicht geregelt“, nicht „verjährt“ oder „offen“.
* **Frist läuft rückwärts nicht aus (`frist_frueher_nie_spaeter`):** Ist die Frist im Jahr `k` noch offen, war sie
  es in jedem früheren Jahr ebenfalls.
* **Kinder und Eltern (`kostenersatz_entfaellt_eltern_kind`):** Kinder müssen ihren Eltern gegenüber nie Ersatz
  leisten. Eltern müssen nicht zahlen, wenn das Kind großjährig ist (`kostenersatz_entfaellt_eltern_grenze`).
* **Zeitraum der Hilfe (`zurechenbar_grenze`):** Einkommen, das nach dem Zeitraum der Hilfe zufließt, begründet keinen
  Ersatz (monatsgenau gezählt).
* **Erbenhaftung nach dem Nachlass (`erbenhaftung_min`):** Die Erben haften höchstens bis zum Nachlasswert und
  höchstens bis zur Höhe der Kosten.

**Annahmen:** Die Frist wird jahresgenau gezählt (Lesart wie in den Nachbarländern: Im fünften Jahr nach dem Hilfejahr
ist die Geltendmachung noch zulässig). Die Monatszählung des § 43 ist Lesart: Ein Einkommensmonat zählt zum Zeitraum,
wenn er zwischen dem ersten und dem letzten Monat der Hilfe liegt. „Insoweit“ in § 43 Abs 1 Satz 4 wird hier als
Ganz-oder-nichts gelesen, siehe „Nicht modelliert“.

## Nicht modelliert

* Die Hemmung und Unterbrechung der Frist (§ 45 Abs 1 Satz 2 verweist auf die §§ 1494 bis 1497 ABGB und auf das
  Parteiengehör nach § 45 Abs 3 AVG), nicht ausgeführt.
* Der Begriff „hinreichendes Einkommen“ (§ 43 Abs 1) und der Begriff der „Unterhaltspflicht“ (§ 44 Abs 1); beides geht
  als Tatsache ein, die Schwelle selbst ist nicht im Modell.
* Der Teil „insoweit“ des § 43 Abs 1 Satz 4 (teilweiser Verzicht auf den Ersatz) und die Schutzregel des § 43 Abs 2
  Satz 3 für Eltern, Kinder und Ehegatten als Erben (Abwägung, keine Rechenregel).
* Die Existenzschutzregel des § 45 Abs 2 (Geltendmachung darf die wirtschaftliche Existenz der Ersatzpflichtigen
  nicht gefährden) ist nicht modelliert; die Funktion `voraussetzungenErfuellt` prüft sie nicht.
* Die Ersatzansprüche Dritter gegenüber dem Sozialhilfeträger (§ 47, durch LGBl. Nr. 64/2010 entfallen) und
  § 17 im Einzelnen (Zustimmung, Anstalten); die Frist ist an die Hilfe nach § 17 gebunden, deren Voraussetzungen nicht
  geprüft werden.
* Die Entscheidung im Verwaltungsweg (§ 46) und die Schadenersatzansprüche wegen unrechtmäßigen Bezuges (§ 43 Abs 3).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.SbgSHG.Ersatz

/-- Ergebnis der Fristprüfung nach § 45 Abs 1. `nichtGeregelt` heißt: Diese Vorschrift setzt für die Hilfe keine
    Frist, andere Vorschriften (etwa zur Verjährung) sind hier nicht modelliert. Kein Wert bedeutet „verjährt“. -/
inductive Fristlage where
  /-- Die Frist läuft noch. -/
  | laeuft
  /-- Die Frist ist abgelaufen. -/
  | abgelaufen
  /-- § 45 Abs 1 setzt für diese Hilfe keine Frist. -/
  | nichtGeregelt
  deriving DecidableEq, Repr

/-- Verhältnis zwischen der Person, die Hilfe erhält, und der Person, die Ersatz leisten soll (§ 44 Abs 2). -/
inductive Verhaeltnis where
  /-- Kind gegenüber seinen Eltern (§ 44 Abs 2 lit a). -/
  | kindGegenueberEltern
  /-- Eltern gegenüber ihrem Kind (§ 44 Abs 2 lit b, wenn das Kind großjährig ist). -/
  | elternGegenueberKind
  /-- Alle anderen Verhältnisse. -/
  | sonstige
  deriving DecidableEq, Repr

/-- § 45 Abs 1 Satz 1: Fünfjahresfrist für Ersatzansprüche nach den §§ 43 und 44, bei der Hilfegewährung nach § 17.
    `heim` ist die Tatsache, dass die Hilfe nach § 17 gewährt wurde. Jahresgenau: `jahrHilfe` ist das Jahr der Hilfe,
    `jahrGeltend` das Jahr der Geltendmachung. Lesart: Im fünften Jahr nach dem Hilfejahr ist noch rechtzeitig. -/
def geltendmachungsfrist (heim : Bool) (jahrHilfe jahrGeltend : Nat) : Fristlage :=
  if heim then
    if jahrGeltend ≤ jahrHilfe + 5 then .laeuft else .abgelaufen
  else
    .nichtGeregelt

/-- § 44 Abs 2: Der Kostenersatz entfällt für Kinder gegenüber Eltern und für Eltern gegenüber großjährigen Kindern.
    `kindGrossjaehrig` ist eine Tatsache und hat keine Voreinstellung. -/
def kostenersatzEntfaellt (v : Verhaeltnis) (kindGrossjaehrig : Bool) : Bool :=
  match v with
  | .kindGegenueberEltern => true
  | .elternGegenueberKind => kindGrossjaehrig
  | .sonstige => false

/-- § 43 Abs 1 Satz 3: Das nachträglich bekannt gewordene Einkommen des Monats `monat` lässt sich dem Zeitraum
    zurechnen, in dem Sozialhilfe gewährt wurde (Monate `hilfeVon` bis `hilfeBis`, fortlaufende Nummern). -/
def einkommenZurechenbar (monat hilfeVon hilfeBis : Nat) : Bool :=
  decide (hilfeVon ≤ monat ∧ monat ≤ hilfeBis)

/-- § 43 Abs 2 Satz 2: Die Erben haften nur bis zum Wert des Nachlasses, höchstens bis zur Höhe der Kosten. -/
def erbenhaftung (nachlass kosten : Nat) : Nat :=
  min nachlass kosten

/-- § 43 Abs 1 Satz 1, 3 und 4: Die Tatsachen für den Ersatz (hinreichendes Einkommen, Zurechenbarkeit zum Hilfezeitraum,
    kein Gefährden des Erfolgs der Hilfe) sind alle erfüllt. Die Schwelle „hinreichend“ und die Wertung „insoweit“
    sind nicht modelliert. -/
def voraussetzungenErfuellt (einkommenHinreichend zurechenbar erfolgNichtGefaehrdet : Bool) : Bool :=
  einkommenHinreichend && zurechenbar && erfolgNichtGefaehrdet

/-! ## Beispiele und Sätze -/

/-- § 45 Abs 1 Satz 1: Die Fünfjahresfrist bei Unterbringung, Grenze beidseitig. Hilfe 2020: im Jahr 2025 noch
    rechtzeitig, im Jahr 2026 nicht mehr. -/
theorem frist_grenze_heim :
    geltendmachungsfrist true 2020 2025 = .laeuft ∧
    geltendmachungsfrist true 2020 2026 = .abgelaufen := by
  decide

/-- § 45 Abs 1 setzt für andere Hilfe als § 17 keine Frist. Das Modell sagt deshalb „nicht geregelt“. -/
theorem ausserhalb_heim_nicht_geregelt (j k : Nat) :
    geltendmachungsfrist false j k = .nichtGeregelt := by
  simp [geltendmachungsfrist]

/-- Beispiel: Eine Hilfe nach § 17 aus dem Jahr 2025 kann 2030 noch, 2031 nicht mehr geltend gemacht werden. -/
example : geltendmachungsfrist true 2025 2030 = .laeuft ∧
    geltendmachungsfrist true 2025 2031 = .abgelaufen := by
  decide

/-- Befund `frist_frueher_nie_spaeter`: Eine im Jahr `k` noch laufende Frist lief in jedem Jahr `k'` ab dem Hilfejahr
    `j` bis `k` ebenfalls. -/
theorem frist_frueher_nie_spaeter (j k k' : Nat) (_hj : j ≤ k') (h : k' ≤ k)
    (hl : geltendmachungsfrist true j k = .laeuft) :
    geltendmachungsfrist true j k' = .laeuft := by
  unfold geltendmachungsfrist at hl ⊢
  simp only [ite_true] at hl ⊢
  by_cases hk : k ≤ j + 5
  · have hk' : k' ≤ j + 5 := by omega
    simp [hk']
  · simp [hk] at hl

/-- § 44 Abs 2 lit a: Kinder sind gegenüber ihren Eltern nicht zum Ersatz heranzuziehen, unabhängig von der
    Volljährigkeit des Kindes (der Parameter `kindGrossjaehrig` gilt nur für lit b). -/
theorem kostenersatz_entfaellt_eltern_kind (g : Bool) :
    kostenersatzEntfaellt .kindGegenueberEltern g = true := by
  rfl

/-- § 44 Abs 2 lit b: Eltern müssen nur bei großjährigen Kindern nicht zahlen. Beide Seiten der Grenze: bei einem
    minderjährigen Kind bleibt der Ersatz; bei einem großjährigen entfällt er. -/
theorem kostenersatz_entfaellt_eltern_grenze :
    kostenersatzEntfaellt .elternGegenueberKind false = false ∧
    kostenersatzEntfaellt .elternGegenueberKind true = true := by
  decide

/-- Beispiel: Ein sonstiger Unterhaltspflichtiger bleibt ersatzpflichtig. -/
example : kostenersatzEntfaellt .sonstige true = false := by decide

/-- § 43 Abs 1 Satz 3: Zurechenbarkeit mit beiden Grenzen. Hilfe von Monat 200 bis 211: Monat 200 und 211 gehören
    noch dazu, Monat 199 und 212 nicht. -/
theorem zurechenbar_grenze :
    einkommenZurechenbar 200 200 211 = true ∧ einkommenZurechenbar 211 200 211 = true ∧
    einkommenZurechenbar 199 200 211 = false ∧ einkommenZurechenbar 212 200 211 = false := by
  decide

/-- § 43 Abs 2 Satz 2: Die Erben haften höchstens bis zum Nachlasswert und höchstens bis zur Höhe der Kosten. -/
theorem erbenhaftung_min (nachlass kosten : Nat) :
    erbenhaftung nachlass kosten ≤ nachlass ∧ erbenhaftung nachlass kosten ≤ kosten := by
  unfold erbenhaftung
  exact ⟨Nat.min_le_left _ _, Nat.min_le_right _ _⟩

/-- Beispiel: Nachlass 2 000 €, Kosten 7 000 €: die Erben haften bis 2 000 € (200 000 Cent). -/
example : erbenhaftung 200000 700000 = 200000 := by decide

/-- Beispiel: Nachlass 7 000 €, Kosten 2 000 €: die Erben haften bis zu den Kosten, 2 000 €. -/
example : erbenhaftung 700000 200000 = 200000 := by decide

/-- § 43 Abs 1: Alle drei Tatsachen müssen erfüllt sein. Beispiel: Ist der Erfolg der Hilfe gefährdet, scheidet
    der Ersatz aus, auch wenn das Einkommen hinreichend und zurechenbar war. -/
example : voraussetzungenErfuellt true true true = true ∧
    voraussetzungenErfuellt true true false = false := by
  decide

end AustrianLawLean.SbgSHG.Ersatz
