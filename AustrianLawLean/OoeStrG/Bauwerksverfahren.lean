import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Fristende

/-!
# Oö. Straßengesetz 1991: Behörde, Beseitigung und Bestandsschutz bei Bauwerken neben der Straße (§ 18)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich (CC BY 4.0), Gesetzesnummer 10000313, abgerufen am 28. Dezember 2026. § 18 `LOO40024696`
(seit 1. 2. 2024). § 21 steht in `OoeStrG.Pflichten`.

Zitate (RIS):
* **§ 18 Abs 1 Satz 5:** „Wird die Zustimmung nicht oder nicht binnen einer Frist von sechs Wochen ab schriftlicher Antragstellung erteilt, entscheidet über die Zulässigkeit die Behörde mit Bescheid, erforderlichenfalls unter Vorschreibung von Auflagen, Bedingungen sowie Befristungen, wobei in diesem Verfahren der Straßenverwaltung Parteistellung zukommt.“
* **§ 18 Abs 2:** „Die Beseitigung von entgegen des Abs. 1 errichteten Bauwerken oder Anlagen ist dem Eigentümer über Antrag der Straßenverwaltung von der Behörde mit Bescheid aufzutragen.“
* **§ 18 Abs 3:** „Der Bestand von Bauwerken und Anlagen, die nach früheren straßenrechtlichen Bestimmungen rechtmäßig errichtet wurden, wird durch die vorstehenden Bestimmungen nicht berührt.“

## Rechtsprechung

Zu § 18 Abs 1 siehe den Kopf von `OoeStrG.Bauabstand`. VwGH-Normsuche vom 28. 12. 2026 zu § 18:

* VwGH 23. 6. 2008, 2006/05/0060, ECLI:AT:VWGH:2008:2006050060.X01: Ein Zaun, der auf dem alten Betonsockel neu hergestellt und
  oberhalb des Sockels zur Gänze geändert wird, ist eine Neuerrichtung (Eingabe `neuErrichtet`).

## Geltungsbeginn

Vor dem 1. 2. 2024 `none`. Frühere Fassungen des § 18 sind nicht ausgewertet.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* **Ende der sechs Wochen:** Ob das Fristende an einem Samstag, Sonntag oder Feiertag auf den nächsten Werktag rückt, sagt § 18 nicht.
  Das Modell gibt zwischen beiden Enden `offen`.

## Befunde

* **Nach einer Neuerrichtung schützt der alte Bestand nicht mehr (`neuerrichtung_ohne_bestandsschutz`).**

## Nicht modelliert

* § 18 Abs 1 Satz 5: Inhalt des Bescheides (Auflagen, Bedingungen, Befristungen) und Parteistellung.
* @nicht-modelliert 10000313/p18/abs1/satz1: Zustimmungspflicht in der Zone, steht in `OoeStrG.Bauabstand`
* @nicht-modelliert 10000313/p18/abs1/satz2: Bauführungen über oder unter öffentlichen Straßen, nicht gerechnet (siehe `OoeStrG.Bauabstand`)
* @nicht-modelliert 10000313/p18/abs1/satz3: wann die Zustimmung zu erteilen ist, steht in `OoeStrG.Bauabstand`
* @nicht-modelliert 10000313/p18/abs1/satz4: vertragliche Rahmenbedingungen, nicht gerechnet
-/

-- Modultabelle: § 18 Oö. Straßengesetz 1991 (Behörde nach sechs Wochen, Beseitigung, Bestandsschutz) | `neuerrichtung_ohne_bestandsschutz`, `bestand_schuetzt`

namespace AustrianLawLean.OoeStrG.Bauwerksverfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## § 18 Abs 1 Satz 5: Wann die Behörde entscheidet -/

/-- Ab diesem Tag gilt die modellierte Fassung des § 18. -/
def giltAb18 : Datum := ⟨2024, 2, 1⟩

/-- **§ 18 Abs 1 Satz 5**: Entscheidet am `tag` die Behörde über die Zulässigkeit? `antrag`: Tag des schriftlichen Antrags an die
    Straßenverwaltung; `verweigert` und `erteilt`: Tag der Antwort, `none`: keine. Wird nach Ablauf der sechs Wochen erteilt, bleibt
    `offen`, ob die Behörde zuständig bleibt. `none`: vor der Fassung.
    @key 10000313/p18/abs1/satz5 -/
def behoerdeEntscheidet (antrag : Datum) (verweigert erteilt : Option Datum) (tag : Datum) : Option Wertung :=
  if Datum.lt antrag giltAb18 then none
  else some <|
    let fristEnde := antrag.plusTage 42
    let nachFrist := nicht (AustrianLawLean.Grundlagen.Fristende.rechtzeitigMitOderOhneVerschiebung fristEnde tag)
    let beiVerweigerung := match verweigert with | some v => Datum.le v tag | none => false
    let beiErteilung := match erteilt with | some e => Datum.le e tag | none => false
    if beiErteilung then
      if (match erteilt with | some e => Datum.le e fristEnde | none => false) then nein
      else offen
    else if beiVerweigerung then ja
    else nachFrist

/-- Am 42. Tag noch nicht, am Tag danach schon. -/
example : behoerdeEntscheidet ⟨2026, 3, 2⟩ none none ⟨2026, 4, 13⟩ = some nein
    ∧ behoerdeEntscheidet ⟨2026, 3, 2⟩ none none ⟨2026, 4, 14⟩ = some ja
    ∧ behoerdeEntscheidet ⟨2026, 3, 2⟩ (some ⟨2026, 3, 10⟩) none ⟨2026, 3, 10⟩ = some ja
    ∧ behoerdeEntscheidet ⟨2026, 3, 2⟩ none (some ⟨2026, 3, 10⟩) ⟨2026, 6, 1⟩ = some nein
    ∧ behoerdeEntscheidet ⟨2026, 3, 2⟩ none (some ⟨2026, 5, 4⟩) ⟨2026, 6, 1⟩ = some offen
    ∧ behoerdeEntscheidet ⟨2024, 1, 31⟩ none none ⟨2026, 1, 1⟩ = none := by decide +kernel

/-! ## § 18 Abs 2 und 3: Beseitigung und Bestandsschutz -/

/-- **§ 18 Abs 2 und 3**: Ist die Beseitigung aufzutragen? `entgegenAbs1`: ohne die nötige Zustimmung oder Bewilligung errichtet.
    `rechtmaessigFrueher`: nach früheren straßenrechtlichen Bestimmungen rechtmäßig errichtet. `neuErrichtet`: seither neu errichtet
    (dann kein Bestandsschutz, VwGH 2006/05/0060). `none`: vor der Fassung.
    @key 10000313/p18/abs2
    @key 10000313/p18/abs3 -/
def beseitigungAufzutragen (tag : Datum) (entgegenAbs1 rechtmaessigFrueher neuErrichtet : Wertung) (antragVerwaltung : Bool) :
    Option Wertung :=
  if Datum.lt tag giltAb18 then none
  else some (if antragVerwaltung then und (nicht (und rechtmaessigFrueher (nicht neuErrichtet))) entgegenAbs1 else nein)

/-- **Ein nach früherem Recht rechtmäßig errichtetes und nicht neu errichtetes Bauwerk bleibt, auch wenn es heute nicht zulässig
    wäre.** -/
theorem bestand_schuetzt (tag : Datum) (e : Wertung) (a : Bool) (h : Datum.lt tag giltAb18 = false) :
    beseitigungAufzutragen tag e ja nein a = some nein := by
  cases a <;> cases e <;> simp [beseitigungAufzutragen, h] <;> rfl

/-- **Nach einer Neuerrichtung schützt der alte Bestand nicht mehr** (VwGH 2006/05/0060). -/
theorem neuerrichtung_ohne_bestandsschutz (tag : Datum) (e f : Wertung) (h : Datum.lt tag giltAb18 = false) :
    beseitigungAufzutragen tag e f ja true = some e := by
  cases e <;> cases f <;> simp [beseitigungAufzutragen, h] <;> rfl

example : beseitigungAufzutragen ⟨2026, 1, 1⟩ ja nein nein true = some ja
    ∧ beseitigungAufzutragen ⟨2026, 1, 1⟩ ja offen nein true = some offen
    ∧ beseitigungAufzutragen ⟨2026, 1, 1⟩ ja ja offen true = some offen
    ∧ beseitigungAufzutragen ⟨2026, 1, 1⟩ nein nein nein true = some nein
    ∧ beseitigungAufzutragen ⟨2026, 1, 1⟩ ja nein nein false = some nein
    ∧ beseitigungAufzutragen ⟨2024, 1, 31⟩ ja nein nein true = none := by decide
example : beseitigungAufzutragen ⟨2026, 1, 1⟩ ja ja nein true = some nein := bestand_schuetzt _ _ _ (by decide)
example : beseitigungAufzutragen ⟨2026, 1, 1⟩ ja ja ja true = some ja := neuerrichtung_ohne_bestandsschutz _ _ _ (by decide)

end AustrianLawLean.OoeStrG.Bauwerksverfahren
