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

* **Person A (Integrationsvereinbarung):** Die Frist von zwei Jahren endet rechnerisch am Sonntag, 1. 3. 2026. Ob sie auf Montag, 2. 3., rückt, ist
  offen: am 1. 3. ist A nicht säumig, am 2. 3. offen, ab 3. 3. säumig (`person_a_verzug`). Wegen der Dauerdelikt-Rechtsprechung (VwGH Ro 2019/22/0002)
  beginnt eine Verjährung nicht mit dem Fristende (`person_a_dauerdelikt`). Ob der Tatbestand des § 23 Abs 1 erfüllt ist, hängt an den
  ausschließlich ihr zuzurechnenden Gründen: bejaht ja, verneint nein, offen offen (`person_a_tatbestand`). Hätte A ein amtsärztliches Gutachten,
  nach dem ihr die Erfüllung nicht zugemutet werden kann, wäre sie ausgenommen (§ 9 Abs 5 Z 2); ohne Gutachten hilft die Behauptung nicht
  (`person_a_gutachten`). Ein Nachweis der Prüfung beendet den Verzug (`person_a_nachweis`).
* **Person B (Altfall, § 28 Abs 1):** Weil sein Status vor dem 1. 1. 2015 zuerkannt wurde, sind die §§ 4 bis 6 nicht anzuwenden: kein Deutschkurs
  nach § 4, kein Wertekurs nach § 5, keine Pflicht nach § 6. Bezöge er Sozialhilfe, wäre § 28 Abs 1 auf ihn nicht anzuwenden (§ 16c Abs 2), und
  die §§ 4 bis 6 gälten auch für ihn (`person_b_altfall`). Dann träfe ihn während eines Bezugs, der an die Arbeitsbereitschaft geknüpft ist, auch
  die Pflicht zur B1-Integrationsprüfung des ÖIF (§ 16c Abs 1); diese Pflicht ist nicht modelliert.
* **Person C (Vertriebene):** § 4 nennt sie für Deutschkurse, § 5 nicht für Werte- und Orientierungskurse, § 6 nicht für die Pflicht
  (`person_c_deutschkurs_ohne_pflicht`).

## Verwendete Normen

RIS, Fassung vom 13. Dezember 2026, CC BY 4.0: Integrationsgesetz §§ 3 bis 6 (`NOR40244535`, `NOR40244536`, `NOR40244537`, `NOR40214329`), § 9 (`NOR40223172`), § 23
(`NOR40223173`), § 28 (`NOR40214347`), § 16c (`NOR40214351`). Der Wortlaut steht in den Modulen `IntG.Zielgruppen`, `IntG.Vereinbarung` und `IntG.Strafen`.

## Nicht modelliert

* Ob die Behauptung der Person A über ihre Erkrankung stimmt; die Gründe der Säumnis (Wertung des Aufrufers); der Verlauf eines Verwaltungsstrafverfahrens im Einzelnen.
* Die Rechtsfolgen im Aufenthaltsrecht (Verlängerung des Titels, Daueraufenthalt, Rückkehrentscheidung) und die Kosten der Kurse.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.23: Drei Personen, drei verschiedene Pflichten nach dem Integrationsgesetz | `person_a_verzug`, `person_a_dauerdelikt`, `person_a_tatbestand`, `person_a_gutachten`, `person_b_altfall`, `person_c_deutschkurs_ohne_pflicht`

namespace AustrianLawLean.Faelle.Integrationspflicht

open AustrianLawLean.Grundlagen
open IntG.Vereinbarung IntG.Strafen
open IntG.Zielgruppen (Person Gruppe deutschkursParagraph4 wertekursParagraph5und16a mitwirkungspflichtParagraph6 erklaerungspflichtParagraph6)

/-- Person A: Niederlassungsbewilligung seit 1. 3. 2024, ohne Nachweis, ohne Gutachten. -/
def personA : Modul1Fall := fallMuster

/-- Person B: Asylberechtigter, Status am 31. 12. 2014. -/
def personB : Person :=
  { gruppe := .asylberechtigt, geburt := ⟨1985, 6, 1⟩, statusZuerkannt := some ⟨2014, 12, 31⟩, sozialhilfeMitArbeitsbereitschaft := false, sozialhilfe := false }

/-- Person C: Vertriebene. -/
def personC : Person :=
  { gruppe := .vertriebener, geburt := ⟨1996, 6, 1⟩, statusZuerkannt := none, sozialhilfeMitArbeitsbereitschaft := false, sozialhilfe := false }

/-- Teil 1: Das rechnerische Fristende ist Sonntag, 1. 3. 2026: am 1. 3. nicht säumig, am 2. 3. offen, am 3. 3. säumig. -/
theorem person_a_verzug :
    personA.ende = ⟨2026, 3, 1⟩ ∧ personA.verzug ⟨2026, 3, 1⟩ = .nein ∧ personA.verzug ⟨2026, 3, 2⟩ = .offen ∧
    personA.verzug ⟨2026, 3, 3⟩ = .ja ∧ personA.verzug ⟨2026, 12, 13⟩ = .ja := by
  decide +kernel

/-- Teil 2 (Dauerdelikt, VwGH Ro 2019/22/0002): Würde A den Nachweis erst am 1. 6. 2027 erbringen, beginnt die Verfolgungsverjährung am 1. 6. 2027; eine Strafverfügung
    am 1. 7. 2027 ist nicht verfolgungsverjährt, obwohl das Fristende (1. 3. 2026) über ein Jahr zurückliegt. Vom Fristende gerechnet wäre sie verfolgungsverjährt (nicht die
    Rechtsprechung). -/
theorem person_a_dauerdelikt :
    (tatAbs1 (some ⟨2027, 6, 1⟩)).map
      (fun t => VStG.Verjaehrung.pruefe none t 0 [AVG.Fristen.tagNr 2027 7 1] (AVG.Fristen.tagNr 2027 9 1)) = some .nichtVerjaehrt ∧
    VStG.Verjaehrung.pruefe none { abgeschlossen := ⟨2026, 3, 1⟩ } 0 [AVG.Fristen.tagNr 2027 7 1] (AVG.Fristen.tagNr 2027 9 1) = .verfolgungsverjaehrt := by
  decide

/-- Teil 3: Der Tatbestand des § 23 Abs 1 ist nur erfüllt, wenn die Gründe ausschließlich A zuzurechnen sind; der Strafrahmen reicht bis 500 Euro. -/
theorem person_a_tatbestand :
    tatbestandsmaessigAbs1 personA ⟨2026, 12, 13⟩ .ja = .ja ∧ tatbestandsmaessigAbs1 personA ⟨2026, 12, 13⟩ .nein = .nein ∧
    tatbestandsmaessigAbs1 personA ⟨2026, 12, 13⟩ .offen = .offen ∧ abs1.geldstrafeZulaessig 50000 = true ∧
    abs1.geldstrafeZulaessig 50001 = false := by
  decide +kernel

/-- Teil 4: Mit einem Gutachten (Unzumutbarkeit `ja`) wäre A ausgenommen; mit Gutachten und offener Unzumutbarkeit ist der Verzug offen; ohne Gutachten, aber mit
    der bloßen Behauptung („ja“), gilt sie nicht als ausgenommen. -/
theorem person_a_gutachten :
    { personA with gesundheit := { gutachten := true, unzumutbar := .ja, dauerhaft := .nein } }.verzug ⟨2026, 12, 13⟩ = .nein ∧
    { personA with gesundheit := { gutachten := true, unzumutbar := .offen, dauerhaft := .nein } }.verzug ⟨2026, 12, 13⟩ = .offen ∧
    { personA with gesundheit := { gutachten := false, unzumutbar := .ja, dauerhaft := .ja } }.verzug ⟨2026, 12, 13⟩ = .ja := by
  decide +kernel

/-- Teil 5: Legt A den ÖIF-Nachweis (bestandene Integrationsprüfung mit Sprache und Werten) vor, ist sie nicht mehr säumig; ein Sprachzertifikat allein genügt nicht. -/
theorem person_a_nachweis :
    ({ sprache := true, werte := true } : Pruefung).bestanden = true ∧ ({ sprache := true, werte := false } : Pruefung).bestanden = false ∧
    { personA with nachweis := { nachweisKein with oeifNachweis := true } }.verzug ⟨2026, 12, 13⟩ = .nein := by
  decide +kernel

/-- Teil 6: Person B (Altfall) hat keinen Deutschkurs, keinen Wertekurs und keine Pflichten nach den §§ 4 bis 6; mit Sozialhilfe
    ist § 28 Abs 1 nicht anzuwenden (§ 16c Abs 2), dann gelten Deutschkurs, Wertekurs und (bei zumutbaren Kursen) die Mitwirkungspflicht. -/
theorem person_b_altfall :
    deutschkursParagraph4 personB ⟨2026, 12, 13⟩ = .nein ∧ mitwirkungspflichtParagraph6 personB ⟨2026, 12, 13⟩ .ja = .nein ∧ erklaerungspflichtParagraph6 personB = .nein ∧
    wertekursParagraph5und16a personB ⟨2026, 12, 13⟩ = .nein ∧
    wertekursParagraph5und16a { personB with sozialhilfeMitArbeitsbereitschaft := true } ⟨2026, 12, 13⟩ = .ja ∧
    deutschkursParagraph4 { personB with sozialhilfe := true } ⟨2026, 12, 13⟩ = .ja ∧
    wertekursParagraph5und16a { personB with sozialhilfe := true } ⟨2026, 12, 13⟩ = .ja ∧
    mitwirkungspflichtParagraph6 { personB with sozialhilfe := true } ⟨2026, 12, 13⟩ .ja = .ja := by
  decide

/-- Teil 7: Person C hat Deutschkurse, aber keinen Wertekurs nach § 5 und keine Pflicht. -/
theorem person_c_deutschkurs_ohne_pflicht :
    deutschkursParagraph4 personC ⟨2026, 12, 13⟩ = .ja ∧ wertekursParagraph5und16a personC ⟨2026, 12, 13⟩ = .nein ∧
    mitwirkungspflichtParagraph6 personC ⟨2026, 12, 13⟩ .ja = .nein ∧ erklaerungspflichtParagraph6 personC = .nein := by
  decide

end AustrianLawLean.Faelle.Integrationspflicht
