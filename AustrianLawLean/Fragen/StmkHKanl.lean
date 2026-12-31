import AustrianLawLean.StmkHKanlG.Begriffe
import AustrianLawLean.StmkHKanlG.Ueberpruefung
import AustrianLawLean.StmkHKanlVO.Ueberpruefung

/-!
# Fragen: Heizungs- und Klimaanlagen in der Steiermark (StHKanlG 2021, StHKanlVO 2021)

Beispielfragen an die Module `StmkHKanlG.Begriffe`, `StmkHKanlG.Ueberpruefung` und `StmkHKanlVO.Ueberpruefung`. Die Antworten
gelten in der Fassung in Kraft am 31. Dezember 2026 und für Tage ab 8. Oktober 2021 (Gesetz) bzw. 16. Oktober 2021 (Verordnung).
Mehr zu den Lesarten steht in den Köpfen der Module.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkHKanl

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StmkHKanlG.Begriffe
open AustrianLawLean.StmkHKanlG.Ueberpruefung (inspektionspflicht verlaengerung mangelfristHoechstWochen)
open AustrianLawLean.StmkHKanlVO.Ueberpruefung (Anlage Intervall einfach inspektionsIntervall)

/-- **Frage:** Muss ich meinen Gaskessel mit 20 kW in der Steiermark alle zwei Jahre prüfen lassen?
    **Antwort:** Nein. Die einfache Überprüfung ist für Gasfeuerungen unter 26 kW alle drei Jahre fällig (§ 11 Abs 1 Z 1
    StHKanlVO 2021). Das ist die Lesart, dass diese engere Regel der allgemeinen Regel für Feuerungen unter 50 kW vorgeht
    (Z 2). -/
theorem frage_gaskessel_drei_jahre :
    einfach ⟨2026, 1, 1⟩ .feuerung true 20 300 .fossilOderStandardisiert = some .dreiJahre := by
  decide

/-- **Frage:** Mein Holzpelletkessel in der Steiermark hat 40 kW. Muss ich ihn jedes Jahr prüfen lassen?
    **Antwort:** Nein. Bei einer Feuerung unter 50 kW mit standardisiertem Brennstoff ist die einfache Überprüfung alle zwei Jahre
    fällig (§ 11 Abs 1 Z 2 StHKanlVO 2021). Mit Stroh oder anderen nicht standardisierten biogenen Brennstoffen wäre es jährlich
    (Z 3). -/
theorem frage_pelletkessel_zwei_jahre :
    einfach ⟨2026, 1, 1⟩ .feuerung false 40 300 .fossilOderStandardisiert = some .zweiJahre ∧
      einfach ⟨2026, 1, 1⟩ .feuerung false 40 300 .nichtStandardisiertBiogen = some .jaehrlich := by
  decide

/-- **Frage:** Meine Heizung in der Steiermark hat 80 kW Nennwärmeleistung, und ich habe keinen Bescheid über eine Ausnahme. Muss ich eine
Inspektion machen lassen, und wie oft?
    **Antwort:** Ja. Heizungsanlagen zur Gebäudeheizung mit mehr als 70 kW sind der regelmäßigen Inspektion zu unterziehen (§ 24
    Abs 1 StHKanlG 2021). Sie ist alle fünf Jahre fällig (§ 13 Abs 1 StHKanlVO 2021). Eine Ausnahme gibt es nur mit Bescheid
    (§ 24 Abs 5). -/
theorem frage_inspektion_fuenf_jahre :
    inspektionspflicht ⟨2026, 1, 1⟩ true 80 false = .ja ∧
      inspektionsIntervall ⟨2026, 1, 1⟩ 80 = .fuenfJahre := by
  decide

/-- **Frage:** In der Steiermark hat der Prüfer an meinem Kessel unter 1 MW Mängel festgestellt, und ich muss ihn ersetzen, weil eine Reparatur nicht
reicht. Darf ich dafür mehr als zwei Jahre Zeit haben?
    **Antwort:** Ja, wenn die Emissionsgrenzwerte höchstens um 100 % und der Abgasverlust höchstens um 20 % überschritten sind;
    dann höchstens fünf Jahre (§ 23 Abs 3 StHKanlG 2021). Sonst höchstens zwei Jahre. Ohne die Notwendigkeit einer Erneuerung bleibt
    es bei der Regel von höchstens acht Wochen (§ 23 Abs 1). Die Verlängerung setzt die Erneuerung voraus (Lesart). -/
theorem frage_mangelfrist_fuenf_jahre :
    verlaengerung 500 true 80 10 = .fuenfJahre ∧
      verlaengerung 500 true 150 10 = .zweiJahre ∧
      verlaengerung 500 false 80 10 = .keine ∧
      mangelfristHoechstWochen false false = some 8 := by
  decide

end AustrianLawLean.Fragen.StmkHKanl
