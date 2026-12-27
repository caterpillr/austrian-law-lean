import AustrianLawLean.SPG.Durchsuchung
import AustrianLawLean.SPG.Identitaet
import AustrianLawLean.SPG.Wegweisung
import AustrianLawLean.SPG.Zwang
import AustrianLawLean.VwGVG.Beschwerde

/-!
# Fall 7.41: Wegweisung am Bahnhof (fiktiver Fall)

**Dieser Fall ist erfunden.** Personen, Orte und Ereignisse sind nicht echt. Alle Wertungen unten sind **Annahmen des Falls**.

## Sachverhalt

Emil (22) sitzt am Freitag, dem 4. September 2026, um 22:30 Uhr mit zwei Freunden auf den Stufen vor einem Bahnhof. Eine Streife verlangt seinen Ausweis. Auf die Frage nach dem Grund sagt sie nur: „Routine.“ Emil nennt trotzdem Name,
Geburtsdatum und Adresse. Danach drehen die Freunde die Musik sehr laut auf und beschimpfen Reisende. Die Polizei weist die Gruppe weg und will Emils Rucksack durchsuchen. Emil geht. Am nächsten Tag wartet er dort ruhig auf seinen Zug.

Varianten: (B) Am Bahnhofsvorplatz besteht der dringende Verdacht, dass regelmäßig mit Suchtgift gehandelt wird; dafür drohen bis zu fünf Jahre Haft. (C) Die Gruppe sitzt nur da. (D) Emil bleibt sitzen.

## Was der Fall zeigt

* **„Routine“ ist kein Grund** (`bahnhof_ausweis`): Das Sicherheitspolizeigesetz erlaubt die Kontrolle nicht. Ob Emil trotzdem mitwirken musste, bleibt offen. In Variante B muss er mitwirken, auch wenn er mit dem Handel nichts zu tun hat.
* **Die Störung trägt die Wegweisung, das Sitzen nicht** (`bahnhof_wegweisung`).
* **Am nächsten Tag** (`bahnhof_wegweisung`): Wie lange die Wegweisung gilt, sagt das Gesetz nicht. Das Modell legt sich nicht fest.
* **Der Rucksack bleibt zu** (`bahnhof_rucksack`): Emil ist nicht festgenommen, und nichts deutet auf einen gefährlichen Gegenstand.
* **Bleibt Emil sitzen** (`bahnhof_zwang`), darf ihn die Polizei wegtragen, wenn das nötig ist. Sie muss es vorher ankündigen.
* **Beschwerde** (`bahnhof_beschwerde`): Gegen Kontrolle und Wegweisung kann Emil bis Freitag, 16. Oktober 2026, beim Landesverwaltungsgericht Beschwerde erheben.

## Verwendete Normen

Fassung am 27. Dezember 2026: §§ 35, 38, 40, 50, 88 SPG, § 7 VwGVG. Der Wortlaut und die Rechtsprechung stehen in den importierten Modulen und deren Quellen.

## Nicht modelliert

* Die Strafe wegen Störung der öffentlichen Ordnung (§ 81 SPG, siehe `SPG.Ordnungsstoerung`), Regeln der Bahn und Hausrecht am Bahnhof, Landesgesetze über Lärm.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fall 7.41: §§ 35, 38, 40, 50 SPG, § 7 VwGVG | `bahnhof_ausweis`, `bahnhof_wegweisung`, `bahnhof_rucksack`, `bahnhof_zwang`, `bahnhof_beschwerde`

namespace AustrianLawLean.Faelle.WegweisungBahnhof

open Grundlagen.Wertung.Wertung
open SPG

/-- Variante B: Handel mit Suchtgift, bis zu fünf Jahre. -/
def handelAmPlatz : Identitaet.Grund := .ortMitStraftaten ja (some 60)

/-- **Angenommen:** Die Beamten haben keinen anderen Grund als „Routine“; in Variante B ist die Kontrolle verhältnismäßig. Ohne Grund fehlt die Befugnis, in Variante B besteht sie auch gegen Unverdächtige. Emils Angaben genügen, wenn sie verlässlich sind. -/
theorem bahnhof_ausweis :
    Identitaet.darfFeststellen .keiner ja = nein ∧ Identitaet.mussMitwirken .verlangen (Identitaet.darfFeststellen .keiner ja) = offen ∧
    Identitaet.darfFeststellen handelAmPlatz ja = ja ∧ Identitaet.mussMitwirken .verlangen (Identitaet.darfFeststellen handelAmPlatz ja) = ja ∧
    Identitaet.Angaben.festgestellt ⟨true, true, true, ja⟩ = ja := by
  decide

/-- **Angenommen:** Laute Musik und Beschimpfungen erregen zu Recht Ärgernis und stören die Ordnung. In Variante C fehlt beides. -/
theorem bahnhof_wegweisung :
    Wegweisung.darfWegweisen (.stoerung ja ja nein) ja = ja ∧ Wegweisung.darfWegweisen (.stoerung nein nein nein) ja = nein ∧
    Wegweisung.Danach.kommtZurueck.verletzt = offen ∧ Wegweisung.Danach.bleibt.verletzt = ja := by
  decide

/-- **Angenommen:** Nichts deutet auf einen gefährlichen Angriff oder einen gefährlichen Gegenstand hin. -/
theorem bahnhof_rucksack : (Durchsuchung.Person.andere nein nein).durchsuchen ja = nein := by
  decide

/-- **Angenommen (Variante D):** Emil bleibt sitzen, Wegtragen ist nötig und das gelindeste Mittel, niemand wird angegriffen. War die Wegweisung rechtswidrig wie in Variante C, ist es auch der Zwang. -/
theorem bahnhof_zwang :
    Zwang.Zwangslage.erlaubt ⟨Wegweisung.darfWegweisen (.stoerung ja ja nein) ja, false, ja, ja⟩ = ja ∧
    Zwang.Zwangslage.erlaubt ⟨Wegweisung.darfWegweisen (.stoerung nein nein nein) ja, false, ja, ja⟩ = nein ∧ Zwang.mussAndrohen true false nein = ja := by
  decide

open AVG.Fristen VwGVG.Beschwerde in
/-- Sechs Wochen ab dem 4. September enden am 16. Oktober 2026. -/
theorem bahnhof_beschwerde :
    beschwerdefristEnde kalender2026 .zwangsgewalt (tagNr 2026 9 4) = tagNr 2026 10 16 ∧
    zulaessigkeit kalender2026 .zwangsgewalt false (some (tagNr 2026 9 4)) (tagNr 2026 10 16) = .zulaessig ∧
    zulaessigkeit kalender2026 .zwangsgewalt false (some (tagNr 2026 9 4)) (tagNr 2026 10 17) = .verspaetet := by
  decide

end AustrianLawLean.Faelle.WegweisungBahnhof
