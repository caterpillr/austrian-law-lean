import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Verfahren der Universitätsorgane, Studienbeschwerde, Informationszugang (§§ 46, 48 UG)

Fassung: RIS, geltende Fassung am 31. Dezember 2026, Universitätsgesetz 2002 (Gesetzesnummer `20002128`). § 46 (`NOR40282509`), § 48 (`NOR40271209`).

Zitate:
* **§ 46 UG:**
  * § 46 Abs 1: „Die Universitätsorgane haben in allen behördlichen Angelegenheiten das AVG anzuwenden.“
  * § 46 Abs 2 Satz 1: „Beschwerden in Studienangelegenheiten sind bei dem Organ einzubringen, das den Bescheid erlassen hat.“
  * § 46 Abs 2 Satz 2: „Dieses hat, wenn die Beschwerde nicht unzulässig oder verspätet ist, die Beschwerde mit dem gesamten Akt unverzüglich dem Senat vorzulegen.“
  * § 46 Abs 2 Satz 3: „Der Senat kann ein Gutachten zur Beschwerde erstellen.“
  * § 46 Abs 2 Satz 4: „Liegt ein derartiges Gutachten vor, so hat die Beschwerdevorentscheidung unter Beachtung dieses Gutachtens zu erfolgen.“
  * § 46 Abs 2 Satz 5: „Wird die Beschwerde dem Bundesverwaltungsgericht vorgelegt, so ist das Gutachten des Senats anzuschließen.“
  * § 46 Abs 2 Satz 6: „Abweichend von § 14 Abs. 1 VwGVG hat das zuständige Organ innerhalb von vier Monaten zu entscheiden.“
  * § 46 Abs 3: „In Studienangelegenheiten sind auch die Organe der gesetzlichen Vertretung der Studierenden nach Maßgabe der §§ 4 Abs. 1a und 12 Abs. 2a HSG 2014 zur Einbringung von Rechtsmitteln berechtigt.“
  * § 46 Abs 4: „Universitätsorganen, denen gemäß Art. 132 Abs. 4 B-VG das Recht der Beschwerde an das Bundesverwaltungsgericht eingeräumt ist, steht das Recht zu, gegen Erkenntnisse dieses Gerichts Revision gemäß Art. 133 B-VG zu erheben.“
  * § 46 Abs 5: „Studienwerberinnen und Studienwerber sowie Studierende, die das 16. Lebensjahr vollendet haben, sind in studienrechtlichen Verfahren verfahrensfähig.“
  * § 46 Abs 6: „Die Universitäten haben den Verwaltungs- und Strafvollzugsbehörden, den Gerichten sowie den anderen Universitäten und Pädagogischen Hochschulen auf deren Ersuchen die zur Feststellung des Sachverhaltes erforderlichen Auskünfte zu erteilen sowie die dafür notwendigen Unterlagen zu übermitteln.“
* **§ 48 UG:**
  * § 48 Abs 1: „Die Universitäten unterliegen der Informationspflicht nach Art. 22a B-VG und haben Informationen von allgemeinem Interesse in einer für jedermann zugänglichen Art und Weise zu veröffentlichen, soweit und solange diese nicht gemäß Abs. 3 geheim zu halten sind.“
  * § 48 Abs 2 Satz 1: „Der Zugang zu Informationen ist darüber hinaus auf Antrag zu gewähren.“
  * § 48 Abs 2 Satz 2: „Die Antragstellerinnen und Antragsteller haben die Informationen möglichst präzise zu bezeichnen (§ 7 des Informationsfreiheitsgesetzes – IFG, BGBl. I Nr. 5/2024).“
  * § 48 Abs 3 Satz 1: „Die Mitglieder von gemäß diesem Bundesgesetz sowie durch den Organisationsplan und die Satzung der Universität eingerichteten Kollegialorganen sowie andere Universitätsorgane sind zur Geheimhaltung verpflichtet, soweit und solange dies aus den Gründen des Art. 22a Abs. 2 B-VG erforderlich und gesetzlich nicht anderes bestimmt ist.“
  * § 48 Abs 3 Satz 2: „Insbesondere sind Informationen geheim zu halten, die gemäß § 6 Abs. 1 IFG nicht zur Veröffentlichung bestimmt und auch nicht auf Antrag zugänglich zu machen sind.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

**Geltung:** § 46 Abs 1 und 2 seit 1. Jänner 2014 (§ 143 Abs 35), Abs 4 (Art 132 Abs 4 statt 5 B-VG) seit 29. Dezember 2026 (§ 143 Abs 110, nur der Verweis); § 48 seit 1. September 2025 (§ 143 Abs 106).

## Rechtsprechung

Abgefragt am 31. Dezember 2026. VwGH und VfGH mit `UniversitätsG 2002 §46` und `§48`, Justiz mit `UG 2002 §46`. Von den folgenden Entscheidungen ist nur der Rechtssatz gelesen.

* VfGH 8. 10. 2014, G83/2014 u. a.: § 46 Abs 2 Satz 2 bis 6 wurde nicht aufgehoben.
* VfGH 5. 6. 2014, B753/2013: Ein Auskunftsbegehren nach dem Auskunftspflichtgesetz ist keine Studienangelegenheit nach § 46 Abs 2.
* VfGH 11. 9. 2025, E931/2025: Universitätsorgane können keine Beschwerde an den VfGH erheben.
* VwGH 7. 12. 2023, Ro 2022/10/0016: Die Revision nach § 46 Abs 4 ist eine Amtsrevision.

## Spannungen

Keine belegte Spannung.

## Befunde

* **Die Beschwerdevorentscheidung hat vier Monate (`uni_vorentscheidung_frist`)** statt der zwei Monate des § 14 Abs 1 VwGVG.

## Annahmen

* Die vier Monate laufen ab Einlangen der Beschwerde (Lesart nach § 14 Abs 1 VwGVG); am Wochenende beide Lesarten.
* Die Beschwerdefrist selbst (§ 7 Abs 4 VwGVG) steht nicht im UG und ist hier nicht gerechnet (`VwGVG/Beschwerde`).
* § 46 Abs 2 Satz 1 ist in `UG/Pruefungsverfahren` gerechnet (`beschwerdeBeimBescheidorgan`).
* Nach den vier Monaten ist eine Beschwerdevorentscheidung nicht mehr möglich (Lesart nach § 14 Abs 1 VwGVG, `VwGVG/Vorverfahren.bveMoeglich`).
* Ausnahmen vom Zugang nach IFG außer der Geheimhaltung sind eine Eingabe.

## Nicht modelliert

* @nicht-modelliert 20002128/p46/abs2/satz3: Ermessen des Senats („kann“).
* @nicht-modelliert 20002128/p48/abs2/satz2: Obliegenheit zur präzisen Bezeichnung, ohne eigene Rechtsfolge im UG (§ 7 IFG).

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: §§ 46, 48 UG: Studienbeschwerde, Verfahrensfähigkeit ab 16, Auskünfte, Informationen | `uni_beschwerde_studium`, `uni_vorentscheidung_frist`, `uni_verfahrensfaehig`, `uni_informationszugang`

set_option autoImplicit false

namespace AustrianLawLean.UG.BehoerdenVerfahren

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (rechtzeitigMitOderOhneVerschiebung)

/-- § 143 Abs 35: § 46 Abs 1 und 2 in der heutigen Fassung seit 1. Jänner 2014; ältere Tage `offen`. -/
def ab : Datum := ⟨2014, 1, 1⟩

/-- § 143 Abs 106: § 48 in der heutigen Fassung seit 1. September 2025. -/
def informationAb : Datum := ⟨2025, 9, 1⟩

/-- § 46 Abs 1: Die Universitätsorgane wenden in allen behördlichen Angelegenheiten das AVG an.
    * @key 20002128/p46/abs1 -/
def avgAnwenden (behoerdlicheAngelegenheit : Bool) : Wertung := if behoerdlicheAngelegenheit then .ja else .offen

/-- § 46 Abs 2 Satz 2: Ist die Beschwerde weder unzulässig noch verspätet, ist sie mit dem Akt unverzüglich dem Senat
    vorzulegen.
    * @key 20002128/p46/abs2/satz2 -/
def senatVorlegen (unzulaessig verspaetet : Wertung) : Wertung := und unzulaessig.nicht verspaetet.nicht

/-- § 46 Abs 2 Satz 4 und 5: Liegt ein Gutachten des Senats vor, ist die Beschwerdevorentscheidung unter seiner Beachtung
    zu treffen und das Gutachten einer Vorlage an das BVwG anzuschließen. `gutachten`: Es liegt vor.
    * @key 20002128/p46/abs2/satz4
    * @key 20002128/p46/abs2/satz5 -/
def gutachtenBeachten (gutachten : Bool) : Wertung := if gutachten then .ja else .offen

/-- § 46 Abs 2 Satz 6: In Studienangelegenheiten muss die Beschwerdevorentscheidung abweichend von § 14 Abs 1 VwGVG
    innerhalb von vier Monaten ergehen. Fristbeginn mit dem Einlangen der Beschwerde (Lesart nach § 14 VwGVG). `nein`: Die
    Frist ist vorbei; für andere Angelegenheiten gelten die zwei Monate des VwGVG (`offen`).
    * @key 20002128/p46/abs2/satz6 -/
def vorentscheidungRechtzeitig (studienangelegenheit : Bool) (einlangen tag : Datum) : Wertung :=
  if !studienangelegenheit || !ab.le einlangen || tag.lt einlangen then .offen
  else rechtzeitigMitOderOhneVerschiebung (einlangen.plusMonate 4) tag

/-- § 46 Abs 3: In Studienangelegenheiten dürfen auch die Organe der gesetzlichen Studierendenvertretung Rechtsmittel
    einbringen (nach Maßgabe der §§ 4 Abs 1a und 12 Abs 2a HSG 2014, die hier nicht gerechnet sind).
    * @key 20002128/p46/abs3 -/
def hoehscherRechtsmittel (studienangelegenheit organDerVertretung : Bool) : Wertung :=
  if studienangelegenheit && organDerVertretung then .ja else .offen

/-- § 46 Abs 4: Wer das Beschwerderecht an das BVwG nach Art 132 B-VG hat, darf auch Revision erheben.
    * @key 20002128/p46/abs4 -/
def revisionDesOrgans (beschwerderechtArt132 : Bool) : Wertung := if beschwerderechtArt132 then .ja else .offen

/-- § 46 Abs 5: Studienwerberinnen, Studienwerber und Studierende sind ab 16 in studienrechtlichen Verfahren
    verfahrensfähig. Unter 16 schweigt das UG, es gelten die allgemeinen Regeln. `alter`: vollendete Lebensjahre.
    * @key 20002128/p46/abs5 -/
def verfahrensfaehig (tag : Datum) (studienrechtlich studierendOderBewerbend : Bool) (alter : Nat) : Wertung :=
  if !ab.le tag then .offen
  else if studienrechtlich && studierendOderBewerbend && decide (16 ≤ alter) then .ja else .offen

/-- Wer um Auskunft ersucht. -/
inductive Ersuchender where
  | verwaltungsbehoerde
  | strafvollzugsbehoerde
  | gericht
  | universitaet
  | paedagogischeHochschule
  | andere
  deriving DecidableEq, Repr

/-- § 46 Abs 6: Auskünfte und Unterlagen auf Ersuchen an Behörden, Gerichte, andere Universitäten und Pädagogische
    Hochschulen.
    * @key 20002128/p46/abs6 -/
def auskunftspflicht (e : Ersuchender) (ersucht erforderlich : Bool) : Wertung :=
  if e == .andere || !ersucht || !erforderlich then .offen else .ja

/-- § 48 Abs 1: Informationen von allgemeinem Interesse sind zu veröffentlichen, soweit und solange sie nicht geheim zu
    halten sind.
    * @key 20002128/p48/abs1 -/
def proaktivVeroeffentlichen (tag : Datum) (allgemeinesInteresse geheim : Wertung) : Wertung :=
  if !informationAb.le tag then .offen else und allgemeinesInteresse geheim.nicht

/-- § 48 Abs 2 und 3 Satz 2: Anspruch auf Zugang auf Antrag. `geheim`: Geheimhaltung nach Art 22a Abs 2 B-VG oder § 6
    Abs 1 IFG; `sonstigerAusschluss`: eine andere Ausnahme des IFG (hier nicht gerechnet). Ohne sie bleibt es beim
    Anspruch nach Abs 2.
    * @key 20002128/p48/abs2/satz1
    * @key 20002128/p48/abs3/satz2 -/
def zugangAufAntrag (tag : Datum) (antrag : Bool) (geheim sonstigerAusschluss : Wertung) : Wertung :=
  if !informationAb.le tag || !antrag then .offen else und geheim.nicht sonstigerAusschluss.nicht

/-- § 48 Abs 3 Satz 1: Die Mitglieder der Kollegialorgane und die übrigen Organe sind zur Geheimhaltung verpflichtet,
    soweit und solange die Gründe des Art 22a Abs 2 B-VG das erfordern und gesetzlich nichts anderes bestimmt ist.
    * @key 20002128/p48/abs3/satz1 -/
def geheimhaltungspflicht (tag : Datum) (organ : Bool) (erforderlich andersBestimmt : Wertung) : Wertung :=
  if !informationAb.le tag || !organ then .offen else und erforderlich andersBestimmt.nicht

/-- **Verfahren:** AVG, Vorlage an den Senat. -/
theorem uni_beschwerde_studium :
    avgAnwenden true = .ja ∧ avgAnwenden false = .offen ∧
    senatVorlegen .nein .nein = .ja ∧ senatVorlegen .ja .nein = .nein ∧ senatVorlegen .nein .ja = .nein ∧ senatVorlegen .offen .nein = .offen ∧
    gutachtenBeachten true = .ja ∧ gutachtenBeachten false = .offen := by decide

/-- **Vier Monate** für die Beschwerdevorentscheidung. -/
theorem uni_vorentscheidung_frist :
    vorentscheidungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ = .ja ∧ vorentscheidungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 7, 2⟩ = .nein ∧
    vorentscheidungRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ = .offen ∧ vorentscheidungRechtzeitig true ⟨2013, 12, 31⟩ ⟨2014, 1, 2⟩ = .offen ∧
    vorentscheidungRechtzeitig true ⟨2014, 1, 1⟩ ⟨2014, 4, 30⟩ = .ja ∧
    vorentscheidungRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ = .offen := by decide +kernel

/-- **Ab 16** verfahrensfähig; Vertretung und Revision. -/
theorem uni_verfahrensfaehig :
    verfahrensfaehig ⟨2027, 1, 1⟩ true true 16 = .ja ∧ verfahrensfaehig ⟨2027, 1, 1⟩ true true 15 = .offen ∧
    verfahrensfaehig ⟨2027, 1, 1⟩ false true 20 = .offen ∧ verfahrensfaehig ⟨2027, 1, 1⟩ true false 20 = .offen ∧
    verfahrensfaehig ⟨2013, 12, 31⟩ true true 20 = .offen ∧ verfahrensfaehig ⟨2014, 1, 1⟩ true true 16 = .ja ∧
    hoehscherRechtsmittel true true = .ja ∧ hoehscherRechtsmittel false true = .offen ∧ hoehscherRechtsmittel true false = .offen ∧
    revisionDesOrgans true = .ja ∧ revisionDesOrgans false = .offen := by decide

/-- **Auskünfte** auf Ersuchen. -/
theorem uni_auskunftspflicht :
    auskunftspflicht .gericht true true = .ja ∧ auskunftspflicht .paedagogischeHochschule true true = .ja ∧
    auskunftspflicht .andere true true = .offen ∧ auskunftspflicht .gericht false true = .offen ∧
    auskunftspflicht .gericht true false = .offen := by decide

/-- **Informationen:** veröffentlichen und auf Antrag zugänglich machen, soweit nicht geheim. -/
theorem uni_informationszugang :
    proaktivVeroeffentlichen ⟨2027, 1, 1⟩ .ja .nein = .ja ∧ proaktivVeroeffentlichen ⟨2027, 1, 1⟩ .ja .ja = .nein ∧
    proaktivVeroeffentlichen ⟨2025, 8, 31⟩ .ja .nein = .offen ∧ proaktivVeroeffentlichen ⟨2025, 9, 1⟩ .ja .nein = .ja ∧
    zugangAufAntrag ⟨2027, 1, 1⟩ true .nein .nein = .ja ∧ zugangAufAntrag ⟨2027, 1, 1⟩ true .ja .nein = .nein ∧
    zugangAufAntrag ⟨2027, 1, 1⟩ true .nein .ja = .nein ∧ zugangAufAntrag ⟨2027, 1, 1⟩ false .nein .nein = .offen ∧
    zugangAufAntrag ⟨2025, 8, 31⟩ true .nein .nein = .offen ∧
    geheimhaltungspflicht ⟨2027, 1, 1⟩ true .ja .nein = .ja ∧ geheimhaltungspflicht ⟨2027, 1, 1⟩ true .nein .nein = .nein ∧
    geheimhaltungspflicht ⟨2027, 1, 1⟩ true .ja .ja = .nein ∧ geheimhaltungspflicht ⟨2027, 1, 1⟩ false .ja .nein = .offen ∧
    geheimhaltungspflicht ⟨2025, 8, 31⟩ true .ja .nein = .offen := by decide

end AustrianLawLean.UG.BehoerdenVerfahren
