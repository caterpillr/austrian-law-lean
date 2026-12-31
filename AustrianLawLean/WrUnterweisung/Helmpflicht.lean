import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Gesetz über die Unterweisung in Wintersportarten: Helmpflicht beim Wintersport (§ 3)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Wien, Unterweisung in Wintersportarten, Gesetzesnummer 20000195, Gesamtfassung am 31. Dezember 2026.
Fassung: § 3 (`LWI40003696`), § 24 (`LWI40003711`), Gesetzesnummer 20000195.

## Geltungsbeginn

Modelliert ist die Fassung vom 31. Dezember 2026. Ob § 3 in einer früheren Fassung anders lautete, ist nicht geprüft.

## Rechtsprechung

Abfrage im RIS am 31. Dezember 2026 (Vwgh, LVwG, VfGH, OGH; Stichworte Schilehrer, Schischulenverordnung, Wintersportarten, Landessportgesetz, Helmpflicht, Sportförderung): keine Entscheidung zu dieser Vorschrift gefunden. Zitiert wird nur VwGH 84/03/0354 (Lebensjahr, Strafmündigkeit), ein Entscheidungstext, der die Regel des Geburtstags stützt.

## Befunde

* Die Pflicht trifft nach § 3 Abs 1 die Erziehungsberechtigten und Aufsichtspersonen: Sie müssen sicherstellen, dass Minderjährige
  bis zum vollendeten 15. Lebensjahr beim Befahren von Schipisten einen handelsüblichen Wintersporthelm tragen.
* Das Gesetz knüpft an Schipisten an; Schirouten nennt § 3 nicht (anders als das Steiermärkische Landessportgesetz, § 12).
* Die Strafvorschrift des § 24 Abs 1 Z 1 erfasst nur den Schilehrer („als Schilehrer den Bestimmungen dieses Gesetzes oder den in Durchführung dieses Gesetzes erlassenen Verordnungen zuwiderhandelt“).
  Ein Verstoß der Erziehungsberechtigten nach § 3 ist in diesem Gesetz daher nicht als Verwaltungsübertretung bedroht. Das
  setzt voraus, dass § 24 die einzige Strafnorm des Gesetzes ist (Annahme, nicht geprüft).

## Annahmen

* „Bis zum vollendeten 15. Lebensjahr“ rechnet das Modell mit dem Grundlagenmodul: `nein` ab dem Tag nach dem Geburtstag,
  `offen` am Geburtstag selbst (Zivilrecht ab Beginn des Tages, VwGH 84/03/0354 mit Ablauf), `ja` davor.
* „Befahren von Schipisten im Rahmen der Wintersportausübung“ ist eine Tatsachenfrage und kommt als Eingabe.
* Die Zumutbarkeit („im Rahmen ihrer Möglichkeiten und des ihnen Zumutbaren“, Abs 2) ist ein Maßstab der Sorgepflicht und
  kein eigenes Tatbestandsmerkmal des Modells.

## Nicht modelliert

* § 3 Abs 2 (Maßstab der Sorgepflicht): siehe Annahmen.
* § 24 Abs 2 (Höhe der Strafe): in `WrUnterweisung/Lehrberechtigung.lean` nicht gerechnet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 3 WrUnterweisung (Helmpflicht Wien) | `helmPflichtErziehungsberechtigte`

namespace AustrianLawLean.WrUnterweisung.Helmpflicht

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein Lebensjahr am Stichtag als Wertung (Regel des Grundlagenmoduls, siehe Kopf). -/
def lebensjahrVollendet (geb stichtag : AustrianLawLean.Grundlagen.Datum) (n : Nat) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.vollendetNachAblauf geb stichtag n then ja
  else if AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geb stichtag n then offen
  else nein

/-- § 3 Abs 1: Die Erziehungsberechtigten müssen sicherstellen, dass Minderjährige bis zum vollendeten 15. Lebensjahr
    beim Befahren von Schipisten im Rahmen der Wintersportausübung einen Helm tragen. `ja`: die Pflicht der Erziehungsberechtigten
    besteht am Tag; `nein`: das Kind hat den 15. Geburtstag vollendet oder die Schipiste ist nicht betroffen; `offen` am Geburtstag. -/
def helmPflichtErziehungsberechtigte (geb tag : AustrianLawLean.Grundlagen.Datum) (befahrenSchipiste : Wertung) : Wertung :=
  und befahrenSchipiste (nicht (lebensjahrVollendet geb tag 15))

/-- Nach dem 15. Geburtstag endet die Pflicht, unabhängig vom Gelände (§ 3 Abs 1). -/
theorem helm_nach_fuenfzehn_nein (geb tag : AustrianLawLean.Grundlagen.Datum) (befahren : Wertung)
    (h : AustrianLawLean.Grundlagen.Datum.vollendetNachAblauf geb tag 15 = true) :
    helmPflichtErziehungsberechtigte geb tag befahren = nein := by
  cases befahren <;> simp [helmPflichtErziehungsberechtigte, lebensjahrVollendet, h, und, nicht]

/-- Beispiel (Ja): ein Kind, das am 10. März 2026 15 wird, ist am 1. Juli 2025 noch 14 und fährt auf einer Schipiste. -/
example : helmPflichtErziehungsberechtigte ⟨2011, 3, 10⟩ ⟨2025, 7, 1⟩ ja = ja := by decide

/-- Grenztag: am Tag vor dem 15. Geburtstag gilt die Pflicht noch (`ja`). -/
example : helmPflichtErziehungsberechtigte ⟨2011, 3, 10⟩ ⟨2026, 3, 9⟩ ja = ja := by decide

/-- Beispiel (Nein): am Tag nach dem 15. Geburtstag ist die Pflicht vorbei. -/
example : helmPflichtErziehungsberechtigte ⟨2011, 3, 10⟩ ⟨2026, 3, 11⟩ ja = nein := by decide

/-- Beispiel (Offen): am 15. Geburtstag selbst ist die Pflicht nach Modell offen. -/
example : helmPflichtErziehungsberechtigte ⟨2011, 3, 10⟩ ⟨2026, 3, 10⟩ ja = offen := by decide

/-- Beispiel: Feststehend schlägt offen: ist die Schipiste nicht betroffen, ist die Pflicht `nein`, auch wenn das Alter offen ist. -/
example : helmPflichtErziehungsberechtigte ⟨2011, 3, 10⟩ ⟨2026, 3, 10⟩ nein = nein := by decide

end AustrianLawLean.WrUnterweisung.Helmpflicht
