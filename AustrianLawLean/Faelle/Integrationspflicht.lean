import AustrianLawLean.IntG.Zielgruppen
import AustrianLawLean.IntG.Vereinbarung
import AustrianLawLean.IntG.Strafen

/-!
# Fall 7.23: Drei Personen, drei verschiedene Pflichten nach dem Integrationsgesetz (fiktiver Fall)

## Sachverhalt

Heute ist der 13. Dezember 2026. Drei Nachbarn, Person A, Person B und Person C, kamen aus verschiedenen Gründen nach Österreich.

Person A (geboren am 1. 6. 1990) bekam am 1. 3. 2024 erstmals eine „Niederlassungsbewilligung“. Sie hat bisher weder die Integrationsprüfung des Integrationsfonds
gemacht noch einen Schulabschluss oder eine andere Möglichkeit nach § 9 Abs 4 IntG nachgewiesen, ein Gutachten hat sie nicht, und sie hat auch keinen Verlängerungsantrag
gestellt. Sie meint, wegen eines Krankheitsschubs im Vorjahr hätte sie das Modul 1 nicht schaffen können (ob ein Gutachten dazu eingeholt wird, ist offen).

Person B (geboren am 1. 6. 1985) ist Asylberechtigter; der Status wurde ihm am 31. 12. 2014 zuerkannt. Er bezieht keine Sozialhilfe.

Person C (geboren am 1. 6. 1996) ist als Vertriebene in Österreich aufenthaltsberechtigt (Verordnung nach § 62 Abs 1 AsylG 2005).

## Was der Fall zeigt

* **Person A (Integrationsvereinbarung):** Die Frist von zwei Jahren endete am 1. 3. 2026; am 2. 3. 2026 war A säumig, am 1. 3. 2026 noch nicht (`person_a_verzug`). Wegen
  der Dauerdelikt-Rechtsprechung (VwGH Ro 2019/22/0002) beginnt eine Verjährung nicht mit dem Fristende (`person_a_dauerdelikt`). Ob A auch strafbar ist, hängt an den
  ausschließlich ihr zuzurechnenden Gründen: bejaht ja, verneint nein, offen offen (`person_a_strafbar`). Hätte A ein amtsärztliches Gutachten, nach dem ihr die Erfüllung
  nicht zugemutet werden kann, wäre sie ausgenommen (§ 9 Abs 5 Z 2); ohne Gutachten hilft die Behauptung nicht (`person_a_gutachten`). Ein Nachweis der Prüfung beendet den
  Verzug (`person_a_nachweis`).
* **Person B (Altfall, § 28 Abs 1):** Weil sein Status vor dem 1. 1. 2015 zuerkannt wurde, hat er keinen Deutschkurs und keine Mitwirkungspflicht nach den §§ 4 bis 6, auch keine
  Werte- und Orientierungskurs-Pflicht; er bekäme den Werte- und Orientierungskurs nur, wenn er Sozialhilfe mit Arbeitsbereitschaft bezöge (`person_b_altfall`).
* **Person C (Vertriebene):** Sie hat Anspruch auf Deutschkurse (§ 4), nicht aber auf einen Werte- und Orientierungskurs nach § 5 und hat keine Mitwirkungspflicht
  nach § 6 (`person_c_deutschkurs_ohne_pflicht`).

## Verwendete Normen

RIS, Fassung vom 13. Dezember 2026, CC BY 4.0: Integrationsgesetz §§ 3 bis 6 (`NOR40244535`, `NOR40244536`, `NOR40244537`, `NOR40214329`), § 9 (`NOR40223172`), § 23
(`NOR40223173`), § 28 (`NOR40214347`). Der Wortlaut steht in den Modulen `IntG.Zielgruppen`, `IntG.Vereinbarung` und `IntG.Strafen`.

## Nicht modelliert

* Ob die Behauptung der Person A über ihre Erkrankung stimmt; die Gründe der Säumnis (Wertung des Aufrufers); der Verlauf eines Verwaltungsstrafverfahrens im Einzelnen.
* Die Rechtsfolgen im Aufenthaltsrecht (Verlängerung des Titels, Daueraufenthalt, Rückkehrentscheidung) und die Kosten der Kurse.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.23: Drei Personen, drei verschiedene Pflichten nach dem Integrationsgesetz | `person_a_verzug`, `person_a_dauerdelikt`, `person_a_strafbar`, `person_a_gutachten`, `person_b_altfall`, `person_c_deutschkurs_ohne_pflicht`

namespace AustrianLawLean.Faelle.Integrationspflicht

open AustrianLawLean.Grundlagen
open IntG.Vereinbarung IntG.Strafen
open IntG.Zielgruppen (Person Gruppe deutschkurs wertekurs mitwirkungspflicht erklaerungspflicht)

/-- Person A: Niederlassungsbewilligung seit 1. 3. 2024, ohne Nachweis, ohne Gutachten. -/
def personA : Modul1Fall := fallMuster

/-- Person B: Asylberechtigter, Status am 31. 12. 2014. -/
def personB : Person :=
  { gruppe := .asylberechtigt, geburt := ⟨1985, 6, 1⟩, statusZuerkannt := some ⟨2014, 12, 31⟩, sozialhilfeMitArbeitsbereitschaft := false }

/-- Person C: Vertriebene. -/
def personC : Person :=
  { gruppe := .vertriebener, geburt := ⟨1996, 6, 1⟩, statusZuerkannt := none, sozialhilfeMitArbeitsbereitschaft := false }

/-- Teil 1: Das Fristende war der 1. 3. 2026: A war am 1. 3. 2026 noch nicht, am 2. 3. 2026 säumig. -/
theorem person_a_verzug :
    personA.ende = ⟨2026, 3, 1⟩ ∧ personA.verzug ⟨2026, 3, 1⟩ = .nein ∧ personA.verzug ⟨2026, 3, 2⟩ = .ja ∧
    personA.verzug ⟨2026, 12, 13⟩ = .ja := by
  decide

/-- Teil 2 (Dauerdelikt, VwGH Ro 2019/22/0002): Würde A den Nachweis erst am 1. 6. 2027 erbringen, beginnt die Verfolgungsverjährung am 1. 6. 2027; eine Strafverfügung
    am 1. 7. 2027 ist nicht verfolgungsverjährt, obwohl das Fristende (1. 3. 2026) über ein Jahr zurückliegt. Vom Fristende gerechnet wäre sie verfolgungsverjährt (nicht die
    Rechtsprechung). -/
theorem person_a_dauerdelikt :
    (match tatAbs1 (some ⟨2027, 6, 1⟩) with
     | some t => VStG.Verjaehrung.pruefe none t 0 [AVG.Fristen.tagNr 2027 7 1] (AVG.Fristen.tagNr 2027 9 1)
     | none => .nichtVerjaehrt) = .nichtVerjaehrt ∧
    VStG.Verjaehrung.pruefe none { abgeschlossen := ⟨2026, 3, 1⟩ } 0 [AVG.Fristen.tagNr 2027 7 1] (AVG.Fristen.tagNr 2027 9 1) = .verfolgungsverjaehrt := by
  decide

/-- Teil 3: Strafbar ist A nach § 23 Abs 1 nur, wenn die Gründe ausschließlich ihr zuzurechnen sind; der Strafrahmen reicht bis 500 Euro. -/
theorem person_a_strafbar :
    strafbarAbs1 personA ⟨2026, 12, 13⟩ .ja = .ja ∧ strafbarAbs1 personA ⟨2026, 12, 13⟩ .nein = .nein ∧
    strafbarAbs1 personA ⟨2026, 12, 13⟩ .offen = .offen ∧ abs1.geldstrafeZulaessig 50000 = true ∧ abs1.geldstrafeZulaessig 50001 = false := by
  decide

/-- Teil 4: Mit einem Gutachten (Unzumutbarkeit `ja`) wäre A ausgenommen; mit Gutachten und offener Unzumutbarkeit ist der Verzug offen; ohne Gutachten, aber mit
    der bloßen Behauptung („ja“), gilt sie nicht als ausgenommen. -/
theorem person_a_gutachten :
    { personA with gesundheit := { gutachten := true, unzumutbar := .ja, dauerhaft := .nein } }.verzug ⟨2026, 12, 13⟩ = .nein ∧
    { personA with gesundheit := { gutachten := true, unzumutbar := .offen, dauerhaft := .nein } }.verzug ⟨2026, 12, 13⟩ = .offen ∧
    { personA with gesundheit := { gutachten := false, unzumutbar := .ja, dauerhaft := .ja } }.verzug ⟨2026, 12, 13⟩ = .ja := by
  decide

/-- Teil 5: Legt A den ÖIF-Nachweis (bestandene Integrationsprüfung mit Sprache und Werten) vor, ist sie nicht mehr säumig; ein Sprachzertifikat allein genügt nicht. -/
theorem person_a_nachweis :
    ({ sprache := true, werte := true } : Pruefung).bestanden = true ∧ ({ sprache := true, werte := false } : Pruefung).bestanden = false ∧
    { personA with nachweis := { nachweisKein with oeifNachweis := true } }.verzug ⟨2026, 12, 13⟩ = .nein := by
  decide

/-- Teil 6: Person B (Altfall) hat keinen Deutschkurs, keine Pflichten nach den §§ 4 bis 6; mit Sozialhilfe und Arbeitsbereitschaft bekäme er den Werte- und
    Orientierungskurs. -/
theorem person_b_altfall :
    deutschkurs personB ⟨2026, 12, 13⟩ = .nein ∧ mitwirkungspflicht personB .ja = .nein ∧ erklaerungspflicht personB = .nein ∧
    wertekurs personB ⟨2026, 12, 13⟩ = .nein ∧
    wertekurs { personB with sozialhilfeMitArbeitsbereitschaft := true } ⟨2026, 12, 13⟩ = .ja := by
  decide

/-- Teil 7: Person C hat Deutschkurse, aber keinen Wertekurs nach § 5 und keine Pflicht. -/
theorem person_c_deutschkurs_ohne_pflicht :
    deutschkurs personC ⟨2026, 12, 13⟩ = .ja ∧ wertekurs personC ⟨2026, 12, 13⟩ = .nein ∧
    mitwirkungspflicht personC .ja = .nein ∧ erklaerungspflicht personC = .nein := by
  decide

end AustrianLawLean.Faelle.Integrationspflicht
