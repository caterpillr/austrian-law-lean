import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.ZPO.Prozessfaehigkeit

/-!
# Notare: Unberechtigt „Notar“ (§§ 186, 187 NO)

Fassung: RIS, geltende Fassung vom 24. Dezember 2026, CC BY 4.0, NO (Gesetzesnummer `10001677`): § 186 (`NOR40094872`),
§ 187 (`NOR40015866`); § 186 gilt so seit 1. Jänner 2008. Frühere Fassungen des § 186: `NOR40021907` (2002 bis 2007: nur das Führen der Berufsbezeichnung, Geldstrafe bis
2 180 Euro), `NOR40015865` (bis 2001, Schilling). Nach Art. 17 § 11 NO ist § 186 in der geltenden Fassung auf Verhaltensweisen anzuwenden, die nach
dem 31. Dezember 2007 gesetzt werden; die Funktionen fragen nach dem Tag der Tat und antworten ab 1. Jänner 2002.

Zitate:
* **§ 186 NO:** „Wer unberechtigt die Berufsbezeichnung „Notar“ führt, seiner Firma beifügt, als Geschäftszweig oder Gegenstand des Unternehmens angibt, sonst zu Werbezwecken verwendet oder auf andere Weise eine dem Notar vorbehaltene Berechtigung vortäuscht, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 10 000 Euro zu bestrafen, es sei denn, dass die Tat zugleich den Tatbestand einer gerichtlich strafbaren Handlung bildet.“
* **§ 186 NO in der Fassung 2002 bis 2007:** „Wer die Berufsbezeichnung Notar unberechtigt führt, begeht eine Verwaltungsübertretung und ist mit Geldstrafe bis zu 2 180 Euro zu bestrafen, es sei denn, daß die Tat zugleich den Tatbestand einer gerichtlich strafbaren Handlung bildet.“
* **§ 187 NO:** „Im Verwaltungsstrafverfahren nach § 186 sowie in einem Verfahren wegen Winkelschreiberei hat die Notariatskammer, in deren Sprengel die zur Verfolgung zuständige Behörde ihren Sitz hat, Parteistellung einschließlich der Rechtsmittelbefugnis und des Rechtes auf Erhebung der Verwaltungsgerichtshofbeschwerde gemäß Art. 131 B-VG.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 24. Dezember 2026. Justiz, Rechtssätze: `NO §186` 2 Treffer (zum früheren Gerichtskommissär, nicht zum § 186 dieser Fassung), `NO §187` 0. VwGH: `NO §186` 0, `NO §187` 2; VfGH und LVwG: `NO §186` 0.
Justiz im Volltext nach ‚Berufsbezeichnung Notar‘ (8 Treffer).
* VwGH 92/09/0031 (19. Mai 1993, `ECLI:AT:VWGH:1993:1992090031.X03`) und 94/09/0049 (30. Juni 1994, `ECLI:AT:VWGH:1994:1994090049.X09`) nennen § 187 NO als Beispiel einer Parteistellung mit
  ausdrücklicher Rechtsmittelbefugnis.
* OGH 4Ob164/25h (16. Dezember 2025): ein Unterlassungsbegehren wegen ‚notarity‘ nach dem UWG und § 186; entschieden ist dort nur eine verfahrensrechtliche Frage, nicht die Sache.

## Spannungen

**Wortlautfragen:**
* § 187 nennt die ‚Verwaltungsgerichtshofbeschwerde gemäß Art. 131 B-VG‘. Seit 1. Jänner 2014 gibt es gegen Erkenntnisse der Verwaltungsgerichte die Revision nach Art. 133 B-VG; nach dessen
  Abs 8 bestimmen die Bundes- oder Landesgesetze, wer außer den dort Genannten Revision erheben kann. § 187 ist nicht angepasst. Ob er die Revision der Kammer trägt, bleibt offen
  (`revision187`).
* § 186 nennt die fünf Begehungsweisen nebeneinander; ‚unberechtigt‘ steht vor allen.

## Befunde

* Gerichtliche Strafbarkeit verdrängt die Verwaltungsübertretung (`gerichtlich_strafbar_verdraengt`).
* Die Kammer des Sprengels, in dem die verfolgende Behörde sitzt, ist Partei, nicht die Kammer am Wohnsitz oder am Ort der Tat.

**Annahmen:**
* Ob eine Handlung die Berufsbezeichnung führt oder eine vorbehaltene Berechtigung vortäuscht, ist Eingabe; ob sie unberechtigt ist, ebenso.

## Nicht modelliert

* Das Verwaltungsstrafverfahren (VStG) und das Verfahren wegen Winkelschreiberei (RGBl. Nr. 114/1857).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 186, 187 NO mit Art. 17 § 11 (unberechtigte Berufsbezeichnung, Strafe, Parteistellung der Kammer) | `gerichtlich_strafbar_verdraengt`, `erweiterung_2008`, `revision_offen`

namespace AustrianLawLean.NO.Strafbestimmungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.ZPO.Prozessfaehigkeit (Ausgang)

/-- Die Begehungsweisen des § 186. -/
inductive Begehung186 where
  | fuehrenDerBerufsbezeichnung
  | derFirmaBeifuegen
  | alsGeschaeftszweigAngeben
  | sonstZuWerbezwecken
  | vorbehalteneBerechtigungVortaeuschen
  deriving DecidableEq, Repr

/-- § 186: Verwirklicht die unberechtigte Handlung die Verwaltungsübertretung? Ab 2008 alle fünf Begehungsweisen, 2002 bis 2007 nur das Führen.
    `zugleichGerichtlichStrafbar`: Die Tat bildet den Tatbestand einer gerichtlich strafbaren Handlung. `.nein` heißt nur, dass § 186 sie nicht als
    Verwaltungsübertretung erfasst. `none` vor 2002.
    @key 10001677/p186/t1 -/
def uebertretung186 (tat : Datum) (b : Begehung186) (unberechtigt : Bool) (zugleichGerichtlichStrafbar : Wertung) : Option Wertung :=
  if Datum.lt tat ⟨2002, 1, 1⟩ then none
  else
    let erfasst := unberechtigt && (decide (b = .fuehrenDerBerufsbezeichnung) || Datum.lt ⟨2007, 12, 31⟩ tat)
    some (Wertung.und (Wertung.ofBool erfasst) zugleichGerichtlichStrafbar.nicht)

/-- § 186: Höchste Geldstrafe in Euro nach dem Tag der Tat; `none` vor 2002.
    @key 10001677/p186/t1 -/
def hoechststrafeEuro186 (tat : Datum) : Option Nat :=
  if Datum.lt tat ⟨2002, 1, 1⟩ then none else some (if Datum.lt ⟨2007, 12, 31⟩ tat then 10000 else 2180)

/-- Die Verfahren, in denen § 187 der Kammer Parteistellung gibt. -/
inductive Verfahren187 where
  | verwaltungsstrafverfahrenNach186
  | winkelschreiberei
  | anderes
  deriving DecidableEq, Repr

/-- § 187: Hat die Notariatskammer Parteistellung einschließlich der Rechtsmittelbefugnis? Die Kammer, in deren Sprengel die zur Verfolgung
    zuständige Behörde ihren Sitz hat.
    @key 10001677/p187/t1 -/
def parteistellung187 (v : Verfahren187) (behoerdeImSprengelDerKammer : Bool) : Ausgang :=
  if v != .anderes && behoerdeImSprengelDerKammer then .besteht else .nichtGeregelt

/-- § 187 mit Art. 133 Abs 8 B-VG: Kann die Kammer Revision an den Verwaltungsgerichtshof erheben? Der Verweis auf Art. 131 B-VG ist seit 2014
    überholt; ob er die Revision trägt, ist offen. Ohne Parteistellung nicht geregelt. -/
def revision187 (v : Verfahren187) (behoerdeImSprengelDerKammer : Bool) : Ausgang :=
  if parteistellung187 v behoerdeImSprengelDerKammer = .besteht then .offen else .nichtGeregelt

/-- Ist die Tat gerichtlich strafbar, ist sie keine Verwaltungsübertretung nach § 186. -/
theorem gerichtlich_strafbar_verdraengt (b : Begehung186) (u : Bool) :
    uebertretung186 ⟨2026, 1, 1⟩ b u .ja = some .nein := by
  cases b <;> cases u <;> decide

/-- Das Vortäuschen einer vorbehaltenen Berechtigung ist erst seit 2008 erfasst. -/
theorem erweiterung_2008 :
    uebertretung186 ⟨2007, 12, 31⟩ .vorbehalteneBerechtigungVortaeuschen true .nein = some .nein ∧
    uebertretung186 ⟨2008, 1, 1⟩ .vorbehalteneBerechtigungVortaeuschen true .nein = some .ja := by
  decide

/-- Die Kammer im Sprengel der Behörde ist Partei, die Revision aber offen. -/
theorem revision_offen :
    parteistellung187 .winkelschreiberei true = .besteht ∧ revision187 .winkelschreiberei true = .offen ∧
    revision187 .anderes true = .nichtGeregelt := by
  decide

example : uebertretung186 ⟨2001, 12, 31⟩ .fuehrenDerBerufsbezeichnung true .nein = none ∧
    uebertretung186 ⟨2002, 1, 1⟩ .fuehrenDerBerufsbezeichnung true .nein = some .ja ∧
    uebertretung186 ⟨2026, 1, 1⟩ .derFirmaBeifuegen false .nein = some .nein ∧
    uebertretung186 ⟨2026, 1, 1⟩ .sonstZuWerbezwecken true .offen = some .offen := by
  decide

example : hoechststrafeEuro186 ⟨2001, 12, 31⟩ = none ∧ hoechststrafeEuro186 ⟨2007, 12, 31⟩ = some 2180 ∧
    hoechststrafeEuro186 ⟨2008, 1, 1⟩ = some 10000 := by
  decide

example : hoechststrafeEuro186 ⟨2002, 1, 1⟩ = some 2180 := by decide

end AustrianLawLean.NO.Strafbestimmungen
