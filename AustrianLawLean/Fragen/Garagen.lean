import AustrianLawLean.WrGarG.Stellplatzverpflichtung
import AustrianLawLean.WrGarG.Ausstattung

/-!
# Fragen: Wiener Garagengesetz 2008 (Stellplätze, Ladepunkte, Aufstiegshilfe)

Beispielfragen an die Module `WrGarG/Stellplatzverpflichtung` und `WrGarG/Ausstattung`. Die Antworten gelten im Modell
(siehe Dateikopf der Module). Zu den Fragen zu § 50 gilt: Die Zone ist eine Eingabe, die Anlage 1 ist nicht
formalisiert, und ein Stellplatzregulativ im Bebauungsplan wird nicht berücksichtigt. Alle Fragen meinen ein nach geltendem
Recht neu bewilligtes Bauvorhaben (kein bei Inkrafttreten der Bauordnungsnovelle 2023 anhängiges Verfahren, keine
Altbewilligung, § 62 Abs 5). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Garagen

/-! ## Stellplätze und Garagen in Wien -/

open AustrianLawLean.WrGarG.Stellplatzverpflichtung in
/-- **Frage:** Umfasst die Stellplatzverpflichtung für den Neubau einer Wohnanlage mit 300 m² Wohnnutzfläche in Zone 2 mindestens zwei Stellplätze?
**Antwort:** Ja, mindestens zwei. Ob es zwei oder drei sind, lässt der Text offen: 80 vH von drei Stellplätzen sind 2,4,
und der Text sagt nicht, ob der Bruchteil auf- oder abgerundet wird. Erfüllt werden kann sie auch durch die Ausgleichsabgabe (§ 48 Abs 1). -/
theorem frage_wohnanlage_zone_zwei :
    Wohnbau.bedarf ⟨300, .zwei, false, 0, 0⟩ = { unten := 2, oben := 3 } := by
  decide

open AustrianLawLean.WrGarG.Stellplatzverpflichtung in
/-- **Frage:** Verringern acht zusätzliche Ladepunkte die Zahl der Stellplätze für 500 m² Wohnnutzfläche in Zone 3?
**Antwort:** Nein. Der Deckel von 10 vH auf fünf Stellplätze ist null, denn ganze Stellplätze gibt es dafür nicht. Es
bleiben fünf Stellplätze. -/
theorem frage_ladepunkte_fuenf_stellplaetze :
    (Wohnbau.bedarf ⟨500, .drei, false, 8, 0⟩) = { unten := 5, oben := 5 } := by
  decide

open AustrianLawLean.WrGarG.Ausstattung in
/-- **Frage:** Genügt eine neu bewilligte Garage mit 31 Stellplätzen ohne Aufzug und ohne Stiege mit Aufstiegshilfe den Anforderungen?
**Antwort:** Nein. Eine Garage mit mehr als 30 Stellplätzen braucht einen barrierefrei erreichbaren Aufzug oder eine
Stiege mit maschineller Aufstiegshilfe. -/
theorem frage_garage_aufzug :
    aufstiegshilfeErfuellt true 31 false = false := by
  decide

open AustrianLawLean.WrGarG.Ausstattung in
/-- **Frage:** Muss eine neu bewilligte Garage mit 51 Stellplätzen zwei Behindertenstellplätze haben?
**Antwort:** Ja. Bei mehr als 30 Stellplätzen ist für jeweils angefangene 50 Stellplätze einer herzustellen; 51 Stellplätze
ergeben so zwei. -/
theorem frage_behindertenstellplaetze_51 :
    behindertenStellplaetze 51 = 2 := by
  decide

open AustrianLawLean.WrGarG.Ausstattung in
/-- **Frage:** Muss ein neu gebautes Bürogebäude mit sechs Stellplätzen drei Ladepunkte für Elektrofahrzeuge haben?
**Antwort:** Ja, beim Neubau. Für Bürogebäude mit mehr als fünf Stellplätzen gilt je zwei Stellplätze ein Ladepunkt; Renovierungen sind hier nicht erfasst; § 6 gilt so seit 15. Juli 2026. Ein anderes
Nicht-Wohngebäude mit sechs Stellplätzen braucht nach der allgemeinen Regel nur einen. -/
theorem frage_buero_ladepunkte :
    ladepunkteBuero 6 = 3 ∧ ladepunkteNichtWohn 6 = 1 := by
  decide

end AustrianLawLean.Fragen.Garagen
