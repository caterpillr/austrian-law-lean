import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landessportgesetz 2015: Helmpflicht beim Wintersport (§ 12)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Steiermark, Steiermärkisches Landessportgesetz 2015, Gesetzesnummer 20001257, Gesamtfassung am
31. Dezember 2026.
Fassung: § 12 (`LST40018969`), Gesetzesnummer 20001257.

## Geltungsbeginn

Modelliert ist die Fassung vom 31. Dezember 2026. Das Gesetz ist am 9. Juli 2015 in Kraft getreten (§ 14). Ob das
Landessportgesetz 1988 (§ 15) schon eine Helmpflicht enthielt, ist nicht geprüft.

## Rechtsprechung

Abfrage im RIS am 31. Dezember 2026 (Vwgh, LVwG, VfGH, OGH; Stichworte Schilehrer, Schischulenverordnung, Wintersportarten, Landessportgesetz, Helmpflicht, Sportförderung): keine Entscheidung zu dieser Vorschrift gefunden. Zitiert wird nur VwGH 84/03/0354 (Lebensjahr, Strafmündigkeit), ein Entscheidungstext, der die Regel des Geburtstags stützt.

## Befunde

* Die Helmpflicht trifft nach § 12 Satz 1 die Minderjährigen selbst: Sie haben beim Alpinschilauf und Snowboarden beim Befahren
  von Schipisten und Schirouten einen handelsüblichen Wintersporthelm zu tragen, bis zum vollendeten 15. Lebensjahr.
* Die Erziehungsberechtigten und Aufsichtspersonen haben nach Satz 2 für die Einhaltung „im Rahmen ihrer Möglichkeiten und des
  ihnen Zumutbaren Sorge zu tragen“. Im Modell ist das ein Maßstab, keine Pflicht mit eigener Rechtsfolge.
* Im Unterschied zu Wien (§ 3 des Wiener Gesetzes) trifft die Pflicht hier das Kind; und sie umfasst auch Schirouten.

## Annahmen

* „Bis zum vollendeten 15. Lebensjahr“ rechnet das Modell mit dem Grundlagenmodul: `ja` vor dem Geburtstag, `offen` am Geburtstag
  selbst (Zivilrecht ab Beginn des Tages, VwGH 84/03/0354 mit Ablauf), `nein` danach.
* „Alpinschilauf und Snowboarden“ und „Befahren von Schipisten und Schirouten“ sind Tatsachenfragen und kommen als Eingaben.

## Nicht modelliert

* Die Sorgepflicht der Erziehungsberechtigten (Satz 2): siehe Befunde.
* Ein Verstoß ist in diesem Gesetz nicht gesondert mit Strafe bedroht (die Strafvorschriften des Gesetzes sind hier nicht gesucht).
  Ob ein anderes Landesrecht greift, ist nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 12 Steiermärkisches Landessportgesetz 2015 (Helmpflicht) | `helmPflichtKind`

namespace AustrianLawLean.StmkLSportG.Helmpflicht

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ein Lebensjahr am Stichtag als Wertung (Regel des Grundlagenmoduls, siehe Kopf). -/
def lebensjahrVollendet (geb stichtag : AustrianLawLean.Grundlagen.Datum) (n : Nat) : Wertung :=
  if AustrianLawLean.Grundlagen.Datum.vollendetNachAblauf geb stichtag n then ja
  else if AustrianLawLean.Grundlagen.Datum.vollendetAmAnfang geb stichtag n then offen
  else nein

/-- § 12 Satz 1: Minderjährige bis zum vollendeten 15. Lebensjahr haben beim Alpinschilauf und Snowboarden beim Befahren von
    Schipisten und Schirouten einen Helm zu tragen. `ja`: die Pflicht des Kindes besteht am Tag; `nein`: sie besteht nicht
    (Alter erreicht oder keine Piste und keine Route, auch wenn das Alter offen ist); `offen` am Geburtstag. -/
def helmPflichtKind (geb tag : AustrianLawLean.Grundlagen.Datum) (alpinOderSnowboard befahrenPisteOderRoute : Wertung) : Wertung :=
  und (und alpinOderSnowboard befahrenPisteOderRoute) (nicht (lebensjahrVollendet geb tag 15))

/-- Beispiel (Ja): ein Kind vor dem 15. Geburtstag beim Alpinschilauf auf einer Schiroute. -/
example : helmPflichtKind ⟨2011, 3, 10⟩ ⟨2025, 7, 1⟩ ja ja = ja := by decide

/-- Beispiel (Nein): nach dem 15. Geburtstag endet die Pflicht. -/
example : helmPflichtKind ⟨2011, 3, 10⟩ ⟨2026, 3, 11⟩ ja ja = nein := by decide

/-- Beispiel (Offen): am Geburtstag selbst. -/
example : helmPflichtKind ⟨2011, 3, 10⟩ ⟨2026, 3, 10⟩ ja ja = offen := by decide

/-- Beispiel: Ohne Befahren einer Piste oder Route ist die Pflicht `nein`, auch wenn das Alter offen ist (feststehend schlägt offen). -/
example : helmPflichtKind ⟨2011, 3, 10⟩ ⟨2026, 3, 10⟩ ja nein = nein := by decide

end AustrianLawLean.StmkLSportG.Helmpflicht
