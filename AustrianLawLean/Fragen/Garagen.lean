import AustrianLawLean.WrGarG.Stellplatzverpflichtung
import AustrianLawLean.WrGarG.Ausstattung

/-!
# Fragen: Wiener Garagengesetz 2008 (Stellplätze, Ladepunkte, Aufstiegshilfe)

Beispielfragen an die Module `WrGarG/Stellplatzverpflichtung` und `WrGarG/Ausstattung`. Die Antworten gelten im Modell
(siehe Dateikopf der Module). Zu den Fragen zu § 50 gilt: Die Zone ist eine Eingabe, die Anlage 1 ist nicht
formalisiert, und ein Stellplatzregulativ im Bebauungsplan wird nicht berücksichtigt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Garagen

/-! ## Stellplätze und Garagen in Wien -/

open AustrianLawLean.WrGarG.Stellplatzverpflichtung in
/-- **Frage:** Muss der Bauherr für eine Wohnanlage mit 300 m² Wohnnutzfläche in Zone 2 mindestens zwei Stellplätze schaffen?
**Antwort:** Ja, mindestens zwei. Ob es zwei oder drei sind, lässt der Text offen: 80 vH von drei Stellplätzen sind 2,4,
und der Text sagt nicht, ob der Bruchteil auf- oder abgerundet wird. -/
theorem frage_wohnanlage_zone_zwei :
    2 ≤ (Wohnbau.bedarf ⟨300, .zwei, false, 0, 0⟩).unten := by
  decide

open AustrianLawLean.WrGarG.Stellplatzverpflichtung in
/-- **Frage:** Verringern acht zusätzliche Ladepunkte die Zahl der Stellplätze für 500 m² Wohnnutzfläche in Zone 3?
**Antwort:** Nein. Der Deckel von 10 vH auf fünf Stellplätze ist null, denn ganze Stellplätze gibt es dafür nicht. Es
bleiben fünf Stellplätze. -/
theorem frage_ladepunkte_fuenf_stellplaetze :
    (Wohnbau.bedarf ⟨500, .drei, false, 8, 0⟩) = { unten := 5, oben := 5 } := by
  decide

open AustrianLawLean.WrGarG.Ausstattung in
/-- **Frage:** Genügt eine Garage mit 31 Stellplätzen ohne Aufzug und ohne Stiege mit Aufstiegshilfe den Anforderungen?
**Antwort:** Nein. Eine Garage mit mehr als 30 Stellplätzen braucht einen barrierefrei erreichbaren Aufzug oder eine
Stiege mit maschineller Aufstiegshilfe. -/
theorem frage_garage_aufzug :
    aufstiegshilfeErfuellt true 31 false = false := by
  decide

open AustrianLawLean.WrGarG.Ausstattung in
/-- **Frage:** Muss eine Garage mit 51 Stellplätzen zwei Behindertenstellplätze haben?
**Antwort:** Ja. Bei mehr als 30 Stellplätzen ist für jeweils angefangene 50 Stellplätze einer herzustellen; 51 Stellplätze
ergeben so zwei. -/
theorem frage_behindertenstellplaetze_51 :
    behindertenStellplaetze 51 = 2 := by
  decide

open AustrianLawLean.WrGarG.Ausstattung in
/-- **Frage:** Muss ein neu gebautes Bürogebäude mit sechs Stellplätzen drei Ladepunkte für Elektrofahrzeuge haben?
**Antwort:** Ja, beim Neubau. Für Bürogebäude mit mehr als fünf Stellplätzen gilt je zwei Stellplätze ein Ladepunkt; Renovierungen sind hier nicht erfasst. Ein anderes
Nicht-Wohngebäude mit sechs Stellplätzen braucht nach der allgemeinen Regel nur einen. -/
theorem frage_buero_ladepunkte :
    ladepunkteBuero 6 = 3 := by
  decide

end AustrianLawLean.Fragen.Garagen
