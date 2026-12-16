import AustrianLawLean.TKBG.Gruppen
import AustrianLawLean.TKBG.Besuchspflicht
import AustrianLawLean.KKBBG.Gruppen
import AustrianLawLean.KKBBG.Besuchspflicht
import AustrianLawLean.VbgKBBG.Besuchspflicht

/-!
# Fragen: Kinderbildung und Kinderbetreuung in den Ländern

Beispielfragen an die Module des Pakets „Kinderbildungs- und -betreuungsgesetze“ (Tirol, Kärnten, Vorarlberg). Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kinderbildung

/-! ## Tirol: Gruppengröße -/

open AustrianLawLean.TKBG.Gruppen in
/-- **Frage:** Darf eine Kindergartengruppe in Tirol mit 21 Kindern geführt werden?
    **Antwort:** Nein, nach der Grundregel des § 10 Abs 1 lit b ist die Obergrenze 20; die vorübergehende
    Überschreitung nach Abs 4 ist hier nicht modelliert. -/
theorem frage_tirol_kindergarten_21 : grundregelZulaessig .kindergarten 21 = false := by
  decide

open AustrianLawLean.TKBG.Gruppen in
/-- **Frage:** Darf eine Kinderkrippengruppe in Tirol mit sechs Kindern geführt werden, wenn drei Kinder unter neun
    Monaten sind?
    **Antwort:** Nein, nach der Wortlaut-Lesart des § 10 Abs 1 lit a: Die Ausnahme senkt die Obergrenze auf 6, die
    Untergrenze 8 bleibt aber bestehen. Die Gegenlesart („abweichend davon“ betrifft die ganze Spanne) würde Ja sagen;
    siehe Kopf des Moduls `TKBG/Gruppen`. -/
theorem frage_tirol_krippe_sechs_kinder :
    decide (6 ≤ krippeObergrenze 3 0 false ∧ untergrenze .krippe ≤ 6) = false := by
  decide

/-! ## Tirol: Besuchspflicht und Entgelt -/

open AustrianLawLean.TKBG.Besuchspflicht in
/-- **Frage:** Muss ein Kind mit Hauptwohnsitz in Tirol, das vor dem 1. September das fünfte Lebensjahr vollendet
    hat und im Folgejahr schulpflichtig wird, die Kindergartengruppe besuchen?
    **Antwort:** Ja, nach § 26 Abs 1 im Ausmaß von 20 Stunden an mindestens vier Werktagen pro Woche (§ 26 Abs 2),
    sofern keine Ausnahme nach § 26 Abs 4 vorliegt. Die Ausnahmen sind hier nicht modelliert. -/
theorem frage_tirol_besuchspflicht_ja : besuchspflichtig ⟨true, true, true⟩ = true := by
  decide

open AustrianLawLean.TKBG.Besuchspflicht in
/-- **Frage:** Ist der Kindergartenbesuch in Tirol für ein Kind entgeltfrei, das am 31. August vor dem
    Kindergartenjahr drei Jahre alt ist?
    **Antwort:** Nein, nach § 40 Abs 1 ist der Besuch entgeltfrei erst, wenn das vierte Lebensjahr am 31. August
    vollendet ist; dann nur im Ausmaß der Besuchspflicht. -/
theorem frage_tirol_entgelt_drei_jahre : entgeltfreiImAusmass 3 = false := by
  decide

/-! ## Kärnten: Gruppengröße und Besuchsverpflichtung -/

open AustrianLawLean.KKBBG.Gruppen in
/-- **Frage:** Darf in Kärnten eine allgemeine Kindergartengruppe im Kindergartenjahr 2029/30 mit 22 Kindern geführt
    werden?
    **Antwort:** Nein, nach § 10 Abs 2 lit a Z 4 in der Fassung bis 31. Dezember 2026 ist die Obergrenze für 2029/30 21;
    im Kindergartenjahr 2028/29 wären 22 Kinder noch zulässig. Nach der Grundregel ist das Nein; eine Erhöhung um höchstens zwei Kinder auf Antrag (Abs 4) ist nicht modelliert und könnte 22 Kinder zulassen. Die Staffel steht in beiden Fassungen (LKT40020077 bis 31. Dezember 2026, Nachfolgefassung ab 1. Januar 2027) (siehe Kopf des
    Moduls `KKBBG/Gruppen`). -/
theorem frage_kaernten_kindergarten_22_2029 : zulaessig 2029 .allgemeinerKindergarten 22 = false := by
  decide

open AustrianLawLean.KKBBG.Besuchspflicht in
/-- **Frage:** Muss ein Kind mit Hauptwohnsitz in Kärnten, das im Kindergartenjahr vor der Schulpflicht ist und für das
    keine Ausnahme nach § 21 Abs 2 vorliegt, einen Kindergarten besuchen?
    **Antwort:** Ja, nach § 21 Abs 1 während dieses Kindergartenjahres, mindestens an vier Tagen der Woche für 20 Stunden
    (§ 23 Abs 1). -/
theorem frage_kaernten_besuchspflicht_ja : pflichtig ⟨true, true, false⟩ = true := by
  decide

open AustrianLawLean.KKBBG.Besuchspflicht in
/-- **Frage:** Ist der Kindergartenbesuch in Kärnten bis 20 Stunden in der Woche auch dann beitragsfrei, wenn das Kind
    außerhalb des verpflichtenden Kindergartenjahres ist?
    **Antwort:** Nein, § 21 Abs 5 gilt nur im Rahmen des verpflichtenden Kindergartenjahres. Ob außerhalb ein Beitrag erhoben werden darf, ist nicht geregelt. -/
theorem frage_kaernten_beitrag_ausserhalb : elternbeitragFrei false 20 = false := by
  decide

/-! ## Vorarlberg: Besuchspflicht und Entgelt -/

open AustrianLawLean.VbgKBBG.Besuchspflicht in
/-- **Frage:** Muss ein Kind in Vorarlberg, das am 31. August vor dem Betreuungsjahr vier Jahre alt ist und bei dem ein Sprachförderbedarf festgestellt ist oder festgestellt wird,
    eine Kindergartengruppe besuchen?
    **Antwort:** Ja, nach § 26 Abs 1 lit b, im Ausmaß von 20 Stunden an mindestens vier Werktagen (§ 26 Abs 2, Lesart Mindestmaß). -/
theorem frage_vorarlberg_vier_jahre_sprachbedarf : besuchspflichtig ⟨false, false, true, true, false⟩ = true := by
  decide

open AustrianLawLean.VbgKBBG.Besuchspflicht in
/-- **Frage:** Ist der Besuch einer Kindergartengruppe in Vorarlberg für ein fünfjähriges Kind in einer privaten
    Einrichtung entgeltfrei?
    **Antwort:** Nein, § 27 Abs 1 gilt nur für Einrichtungen, deren Rechtsträger eine Gebietskörperschaft ist. -/
theorem frage_vorarlberg_privat_fuenf_jahre : entgeltfreiImAusmass false 5 = false := by
  decide

end AustrianLawLean.Fragen.Kinderbildung
