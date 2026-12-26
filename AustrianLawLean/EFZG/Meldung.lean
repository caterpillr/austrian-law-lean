import AustrianLawLean.Grundlagen.Meldefrist

/-!
# EFZG: Bekanntgabe der Arbeitsverhinderung (§ 4 Abs 1 Satz 1)

Fassung: RIS, geltende Fassung am 26. Dezember 2026. EFZG § 4 (`NOR12097392`). Gesetzesnummer `10008308`.

Zitate:
* **§ 4 Abs 1 Satz 1 EFZG** (`NOR12097392`): „Der Arbeitnehmer ist verpflichtet, ohne Verzug die Arbeitsverhinderung
  dem Arbeitgeber bekanntzugeben“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Siehe `EFZG.Krankenstand`; für diese Frist wurde keine eigene Entscheidung ausgewertet.

## Befunde

* **Befund:** Die Krankmeldung ist ohne Verzug zu machen (`krankmeldung_sofort`); die Folge der Säumnis rechnet
  `EFZG.Krankenstand.entgeltTageNachSaeumnis`.

## Nicht modelliert

* Die Bestätigung auf Verlangen und die Folgen (`EFZG.Krankenstand`).

## Stellen

Nur die genannte Frist ist modelliert.

@nicht-modelliert 10008308/art1p4/abs1/satz2: keine Meldefrist dieses Moduls
@nicht-modelliert 10008308/art1p4/abs2: keine Meldefrist dieses Moduls
@nicht-modelliert 10008308/art1p4/abs3: keine Meldefrist dieses Moduls
@nicht-modelliert 10008308/art1p4/abs4: in `EFZG.Krankenstand` modelliert

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 4 Abs 1 EFZG | `krankmeldung_sofort`

namespace AustrianLawLean.EFZG.Meldung

open AustrianLawLean.Grundlagen (Meldefrist)

/-- § 4 Abs 1 Satz 1: Frist, in der die Arbeitsverhinderung dem Arbeitgeber bekanntzugeben ist („ohne Verzug“).
    @key 10008308/art1p4/abs1/satz1 -/
def meldeFrist : Meldefrist := .unverzueglich

theorem krankmeldung_sofort : meldeFrist = .unverzueglich := by decide

end AustrianLawLean.EFZG.Meldung
