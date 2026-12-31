import AustrianLawLean.HDG.Disziplinarstrafen
import AustrianLawLean.Grundlagen.Fristende

/-!
# Heeresdisziplinargesetz 2014: Strafverfahren und Führungsblatt (§§ 5 und 8 HDG)

Keine Rechtsauskunft. Siehe README.

Bund, Gesetzesnummer 20008766.

Fassung: RIS, Bundesrecht, Heeresdisziplinargesetz 2014, Gesetzesnummer `20008766`: § 5 (`NOR40215960`), § 8 (`NOR40160831`).
Abgerufen am 31. Dezember 2026.

## Geltungsbeginn

§ 8 steht seit dem 22. Jänner 2014 (`geltungsbeginn`) im RIS ohne spätere Fassung. § 5 Abs 3 ist in der Fassung seit dem
9. Juli 2019 modelliert (§ 89 Abs 3, `fassung2019`; die Vorfassung `NOR40160828` ist nicht gelesen). Die Funktionen zu Abs 1 und 5,
die einen Tag nehmen (`leichteOffizialtat` nimmt keinen), meinen den Tag der Entscheidung; die zu Abs 3 und 4 den Tag, an dem
das Disziplinarverfahren geführt wird. Vor dem Geltungsbeginn antworten sie mit `offen`.

## Zitate

* **§ 5 Abs 1 HDG 2014:** „Stellt eine gerichtlich oder verwaltungsbehördlich strafbare Handlung zugleich eine Pflichtverletzung
  dar, so ist von der disziplinären Verfolgung abzusehen, wenn 1. dies ohne Verletzung dienstlicher Interessen möglich ist und 2.
  der Pflichtverletzung ausschließlich der für einen gerichtlich oder verwaltungsbehördlich strafbaren Tatbestand maßgebende
  Sachverhalt zugrunde liegt.“
* **§ 5 Abs 4 Satz 2 HDG 2014:** „Nach Beendigung der Unterbrechung ist das Disziplinarverfahren binnen sechs Monaten
  abzuschließen.“
* **§ 5 Abs 5 Satz 1 HDG 2014:** „Pflichtverletzungen, die zugleich eine von Amts wegen zu verfolgende gerichtlich strafbare und mit
  nicht mehr als zweijähriger Freiheitsstrafe bedrohte Handlung darstellen, sind, falls die Bestimmung des Abs. 1 nicht Platz
  greift, ohne Unterbrechung des Disziplinarverfahrens unverzüglich disziplinär zu ahnden.“
* **§ 8 Abs 2 HDG 2014:** „Das Führungsblatt ist zu vernichten nach Vollstreckung der verhängten Disziplinarstrafe, frühestens
  jedoch nach Ablauf 1. eines Jahres oder, 2. sofern eine strengere Disziplinarstrafe als eine Geldbuße verhängt wurde, von drei
  Jahren“ ab Rechtskraft. „Dies gilt nicht für Führungsblätter, in denen die Disziplinarstrafe der Entlassung festgehalten wurde.“

## Rechtsprechung

Abgefragt am 31. Dezember 2026 (Vwgh, Rechtssätze): `HDG 2014 §5` und `HDG 2014 §8` je 0 Treffer.

## Befunde

* **Die strengere Strafe ist nicht ausdrücklich geordnet.** Welche Strafen strenger als eine Geldbuße sind, sagt § 8 Abs 2 nicht.
  Für die Geldstrafe folgt es aus § 52 Abs 1 (mehr als 15 vH), für Entlassung, Beförderungssperre, Degradierung und den Verlust
  aller Rechte aus der Reihung der §§ 46, 51 und 58 (Lesart). Ausgangsverbot, Disziplinarhaft und Arrest sind `offen`; für sie
  steht deshalb nach einem Jahr und vor drei Jahren nicht fest, ob das Blatt zu vernichten ist.
* Die Jahre laufen ab der Rechtskraft, die Vernichtung setzt außerdem die Vollstreckung voraus. Ohne Vollstreckung gibt es keine
  Vernichtung, auch nach Jahren (`ohne_vollstreckung_keine_vernichtung`).

## Nicht modelliert

* @nicht-modelliert 20008766/p5/abs2: Bindung an die Tatsachenfeststellung des Strafurteiles
* @nicht-modelliert 20008766/p5/abs4/satz1: weitere Ermittlung während der Unterbrechung im Einvernehmen mit der Strafbehörde
* @nicht-modelliert 20008766/p5/abs5/satz2-3: Mitteilung an den Staatsanwalt
* @nicht-modelliert 20008766/p8/abs1: Inhalt des Führungsblattes
* @nicht-modelliert 20008766/p8/abs3: Aufbewahrung der Akten unter Verschluss
* **Sechs Monate nach § 5 Abs 4:** eine Höchstfrist ohne genannte Folge; das Modell sagt nur, ob der Abschluss innerhalb liegt.
-/

-- Modultabelle: §§ 5 Abs 1, 3 bis 5 und 8 Abs 2 HDG 2014 (Strafverfahren, Führungsblatt) | `ohne_vollstreckung_keine_vernichtung`, `entlassung_bleibt`, `leichte_tat_ohne_unterbrechung`

namespace AustrianLawLean.HDG.Fuehrungsblatt

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Fristende

def geltungsbeginn : Datum := ⟨2014, 1, 22⟩
def fassung2019 : Datum := ⟨2019, 7, 9⟩

/-! ## Zusammentreffen mit strafbaren Handlungen (§ 5) -/

/-- Ist von der disziplinären Verfolgung abzusehen? Beide Voraussetzungen müssen erfüllt sein; die Handlung ist strafbar und
    zugleich Pflichtverletzung (`strafbar`), sonst regelt Abs 1 nichts (`offen`).
    @key 20008766/p5/abs1 -/
def vonVerfolgungAbzusehen (entscheidung : Datum) (strafbar : Bool) (ohneVerletzungDienstlicherInteressen nurStrafSachverhalt : Wertung) :
    Wertung :=
  if Datum.lt entscheidung geltungsbeginn || !strafbar then .offen
  else ohneVerletzungDienstlicherInteressen.und nurStrafSachverhalt

/-- Die Art der strafbaren Handlung: von Amts wegen verfolgte gerichtlich strafbare Handlung mit höchstens `monate` Monaten
    Freiheitsstrafe, oder eine andere. -/
structure Straftat where
  vonAmtsWegen : Bool
  hoechststrafeMonate : Nat
  deriving DecidableEq, Repr

/-- @key 20008766/p5/abs5/satz1 -/
def leichteOffizialtat (t : Straftat) : Bool := t.vonAmtsWegen && decide (t.hoechststrafeMonate ≤ 24)

/-- Ist das Disziplinarverfahren wegen eines Strafverfahrens zu unterbrechen? Bei einer leichten Offizialtat nicht (Abs 5),
    wenn Abs 1 nicht greift (`abgesehen = nein`). `kenntnis`: Strafanzeige erstattet oder sonst Kenntnis vom Strafverfahren.
    @key 20008766/p5/abs3 -/
def unterbrechung (tag : Datum) (kenntnis : Bool) (t : Straftat) (abgesehen : Wertung) : Wertung :=
  if Datum.lt tag fassung2019 then .offen
  else if !kenntnis then .nein
  else if leichteOffizialtat t then
    match abgesehen with
    | .nein => .nein
    | _ => .offen
  else
    match abgesehen with
    | .nein => .ja
    | _ => .offen

/-- Endet die Unterbrechung? Mit Einlangen der Mitteilung der Staatsanwaltschaft oder mit rechtskräftigem Abschluss des
    Strafverfahrens. @key 20008766/p5/abs3/z1
    @key 20008766/p5/abs3/z2 -/
def unterbrechungBeendet (mitteilungEingelangt strafverfahrenRechtskraeftig : Bool) : Bool :=
  mitteilungEingelangt || strafverfahrenRechtskraeftig

/-- Liegt der Abschluss innerhalb von sechs Monaten nach Ende der Unterbrechung? Bis zum rechnerischen Ende `ja`, nach dem nach
    § 33 Abs 2 AVG verschobenen `nein`, dazwischen `offen`. Berührt die Frist den 22. März bis 30. April 2020, wird `nein` zu `offen`.
    @key 20008766/p5/abs4/satz2 -/
def abschlussFristgerecht (ende abschluss : Datum) : Wertung :=
  if Datum.lt ende fassung2019 || Datum.lt abschluss ende then .offen
  else
    let r := Datum.plusMonate ende 6
    match rechtzeitigMitOderOhneVerschiebung r abschluss with
    | .nein => if Datum.le ende ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ r then .offen else .nein
    | w => w

/-! ## Führungsblatt (§ 8 Abs 2) -/

/-- Was im Führungsblatt festgehalten ist. -/
inductive Eintrag where
  | schuldspruchOhneStrafe
  | verweis
  | geldbusse
  | ausgangsverbot
  | haftOderArrest
  | geldstrafe
  | befoerderungssperreOderDegradierung
  | verlustAllerRechte
  | entlassung
  deriving DecidableEq, Repr

/-- Ist eine strengere Strafe als eine Geldbuße festgehalten? Lesart: Es gilt die Reihenfolge, in der §§ 46, 51, 58 und 80 Abs 1
    die Strafen aufzählen. -/
def strengerAlsGeldbusse : Eintrag → Wertung
  | .schuldspruchOhneStrafe | .verweis | .geldbusse => .nein
  | .ausgangsverbot | .haftOderArrest | .geldstrafe | .befoerderungssperreOderDegradierung | .verlustAllerRechte | .entlassung => .ja

/-- Ist das Führungsblatt am Tag `tag` zu vernichten? Nur nach der Vollstreckung und nach Ablauf von einem bzw. drei Jahren ab
    Rechtskraft (also frühestens am Tag nach dem Jahrestag); bei Entlassung nie. Bei einem Schuldspruch ohne Strafe gibt es nichts
    zu vollstrecken: nach Ablauf eines Jahres `offen`.
    @key 20008766/p8/abs2 -/
def zuVernichten (rechtskraft tag : Datum) (e : Eintrag) (vollstreckt : Bool) : Wertung :=
  if Datum.lt rechtskraft geltungsbeginn then .offen
  else if e == .entlassung then .nein
  else if Datum.le tag (Datum.plusJahre rechtskraft 1) then .nein
  else if e == .schuldspruchOhneStrafe then .offen
  else if !vollstreckt then .nein
  else if Datum.lt (Datum.plusJahre rechtskraft 3) tag then .ja
  else match strengerAlsGeldbusse e with
    | .ja => .nein
    | .nein => .ja
    | .offen => .offen

/-! ## Sätze -/

/-- Ein Führungsblatt mit der Entlassung wird nie vernichtet. -/
theorem entlassung_bleibt (rk t : Datum) (v : Bool) (h : Datum.lt rk geltungsbeginn = false) :
    zuVernichten rk t .entlassung v = .nein := by
  simp [zuVernichten, h]

/-- Ohne Vollstreckung wird ein Führungsblatt mit einer Strafe nicht vernichtet, auch nach Jahren. -/
theorem ohne_vollstreckung_keine_vernichtung (rk t : Datum) (e : Eintrag) (h : Datum.lt rk geltungsbeginn = false)
    (he : e ≠ .schuldspruchOhneStrafe) : zuVernichten rk t e false = .nein := by
  cases e <;> simp_all [zuVernichten]

/-- Bei einer Offizialtat mit höchstens zwei Jahren Strafdrohung, von deren Verfolgung nicht abgesehen wird, wird nicht
    unterbrochen. -/
theorem leichte_tat_ohne_unterbrechung (tag : Datum) (t : Straftat) (h : Datum.lt tag fassung2019 = false)
    (hl : leichteOffizialtat t = true) : unterbrechung tag true t .nein = .nein := by
  simp [unterbrechung, h, hl]

theorem beispiel_fuehrungsblatt :
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ .geldbusse true = .nein ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .geldbusse true = .ja ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .geldbusse false = .nein ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2029, 3, 2⟩ .geldstrafe true = .nein ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2029, 3, 3⟩ .geldstrafe true = .ja ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .ausgangsverbot true = .nein ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2029, 3, 3⟩ .ausgangsverbot true = .ja ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .haftOderArrest true = .nein ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .befoerderungssperreOderDegradierung true = .nein ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .verlustAllerRechte true = .nein ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .verweis true = .ja ∧
    zuVernichten ⟨2026, 3, 2⟩ ⟨2027, 3, 3⟩ .schuldspruchOhneStrafe false = .offen ∧
    zuVernichten ⟨2013, 3, 2⟩ ⟨2027, 3, 3⟩ .verweis true = .offen ∧
    zuVernichten ⟨2024, 2, 29⟩ ⟨2025, 2, 28⟩ .geldbusse true = .nein ∧
    zuVernichten ⟨2024, 2, 29⟩ ⟨2025, 3, 1⟩ .geldbusse true = .ja := by decide +kernel

theorem beispiel_strafverfahren :
    vonVerfolgungAbzusehen ⟨2027, 1, 5⟩ true .ja .ja = .ja ∧ vonVerfolgungAbzusehen ⟨2027, 1, 5⟩ true .ja .nein = .nein ∧
    vonVerfolgungAbzusehen ⟨2027, 1, 5⟩ false .ja .ja = .offen ∧
    leichteOffizialtat ⟨true, 24⟩ = true ∧ leichteOffizialtat ⟨true, 25⟩ = false ∧ leichteOffizialtat ⟨false, 6⟩ = false ∧
    unterbrechung ⟨2027, 1, 5⟩ true ⟨true, 24⟩ .nein = .nein ∧ unterbrechung ⟨2027, 1, 5⟩ true ⟨true, 25⟩ .nein = .ja ∧
    unterbrechung ⟨2027, 1, 5⟩ false ⟨true, 25⟩ .nein = .nein ∧ unterbrechung ⟨2027, 1, 5⟩ true ⟨true, 12⟩ .ja = .offen ∧
    unterbrechung ⟨2019, 7, 8⟩ true ⟨true, 25⟩ .nein = .offen ∧
    unterbrechungBeendet false false = false ∧ unterbrechungBeendet true false = true ∧ unterbrechungBeendet false true = true ∧
    abschlussFristgerecht ⟨2027, 2, 28⟩ ⟨2027, 8, 28⟩ = .ja ∧ abschlussFristgerecht ⟨2027, 2, 28⟩ ⟨2027, 8, 30⟩ = .offen ∧
    abschlussFristgerecht ⟨2027, 2, 28⟩ ⟨2027, 8, 31⟩ = .nein ∧ abschlussFristgerecht ⟨2027, 2, 28⟩ ⟨2027, 2, 27⟩ = .offen ∧
    abschlussFristgerecht ⟨2019, 7, 8⟩ ⟨2019, 9, 1⟩ = .offen := by decide +kernel

example : zuVernichten ⟨2026, 3, 2⟩ ⟨2040, 1, 1⟩ .entlassung true = .nein := entlassung_bleibt _ _ _ (by decide)
example : zuVernichten ⟨2026, 3, 2⟩ ⟨2040, 1, 1⟩ .geldbusse false = .nein :=
  ohne_vollstreckung_keine_vernichtung _ _ _ (by decide) (by decide)
example : unterbrechung ⟨2027, 1, 5⟩ true ⟨true, 24⟩ .nein = .nein :=
  leichte_tat_ohne_unterbrechung _ _ (by decide) (by decide)

end AustrianLawLean.HDG.Fuehrungsblatt
