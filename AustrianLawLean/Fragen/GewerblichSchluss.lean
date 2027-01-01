import AustrianLawLean.GSVG.UebergangSchluss

/-!
# Fragen: Die letzten Übergangsregeln für Selbständige (GSVG)

Beispielfragen an die Module `GSVG/Pensionsanpassung.lean` und `GSVG/UebergangSchluss.lean`. Wo der Text schweigt, ist die
Antwort offen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichSchluss

open AustrianLawLean.GSVG.Pensionsanpassung
open AustrianLawLean.GSVG.UebergangSchluss
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Pensionserhöhung -/

/-- **Frage:** Ihre österreichische Pension aus der Versicherung der Selbständigen hat 2026 begonnen und beträgt 1 000 € im Monat. Wird sie 2027 voll erhöht?
    **Antwort:** Nein, nur um die Hälfte, also um 14,75 € statt 29,50 € (§ 427 Abs 1 GSVG). Das gilt, wenn Sie keine andere Pension beziehen und der Stichtag der Pension im Jahr 2026 liegt. Bei Hinterbliebenenpensionen kann der Stichtag der Stammpension maßgebend sein. -/
theorem frage_erhoehung_2027 :
    erstmalig 2027 true 100000 = .betrag 1475 ∧ erstmalig 2027 false 100000 = .betrag 2950 := by decide +kernel

/-! ## Abschlag und Bonus -/

/-- **Frage:** Sie hatten als Selbständige in Österreich Ende 2021 schon 45 Jahre Beiträge aus Arbeit und gehen erst 2027 in Pension. Bekommen Sie den Frühstarterbonus?
    **Antwort:** Nein, wenn Sie bis 31. Dezember 2021 mindestens 540 Beitragsmonate aus Erwerbstätigkeit hatten, bis zu 60 Monate Kindererziehung mitgerechnet (§ 383 Abs 4 GSVG). Zeiten des Präsenz- oder Zivildienstes zählen nicht. Dafür fällt nach dem alten § 120 Abs 7 kein Abschlag an. Ob dafür auch das Antrittsalter bis Ende 2021 nötig gewesen wäre, ist nicht sicher geklärt. -/
theorem frage_45_jahre_gsvg :
    bonus383 ⟨2027, 1, 1⟩ 480 60 2027 540 60 = some 0 ∧ bonus383 ⟨2027, 1, 1⟩ 539 0 2027 539 60 = some 7680 := by
  decide +kernel

/-! ## Frauen mit früher Pension -/

/-- **Frage:** Sie sind 1970 geboren und beziehen seit 2022 in Österreich eine gekürzte eigene Pension als Selbständige. Gilt das neue Frauenpensionsalter auch für Sie?
    **Antwort:** Ja, § 306 Abs 9 GSVG ist in der Fassung von 2023 auch auf eigene Pensionen mit Stichtag vor dem 1. Juli 2023 anzuwenden, wenn eine Verminderung festgestellt wurde (§ 406 Abs 2 GSVG). Ein rechtskräftiger Bescheid steht nicht entgegen. Gleiches gilt für Hinterbliebenenpensionen daraus. -/
theorem frage_alte_pension_frauen :
    abs9AufAltePension .weiblich ⟨1970, 1, 1⟩ ⟨true, ⟨2022, 6, 1⟩, ja, nein, true⟩ = ja ∧
    abs9AufAltePension .weiblich ⟨1970, 1, 1⟩ ⟨false, ⟨2022, 6, 1⟩, nein, ja, true⟩ = ja := by decide +kernel

/-! ## Beitragsübernahme bei Arbeit in der Pension -/

/-- **Frage:** Sie beziehen in Österreich eine Alterspension, haben 2025 nach dem Regelpensionsalter selbständig gearbeitet, und die Versicherungspflicht wird erst 2027 festgestellt. Zahlt der Bund seinen Teil noch?
    **Antwort:** Ja, für die Monate 2025 trägt der Bund Ihren Teil des Pensionsbeitrags bis zu 10,25 % der doppelten Geringfügigkeitsgrenze (§ 411 Abs 3 GSVG mit dem früheren § 27g). Er gilt ab dem Monatsersten nach dem Regelpensionsalter. Für Beitragsmonate ab 2026 gibt es das nicht mehr. -/
theorem frage_uebernahme_2025 :
    uebernahme27g 2025 true true true 100000 50000 = some 10250 ∧ uebernahme27g 2026 true true true 100000 50000 = some 0 := by
  decide

end AustrianLawLean.Fragen.GewerblichSchluss
