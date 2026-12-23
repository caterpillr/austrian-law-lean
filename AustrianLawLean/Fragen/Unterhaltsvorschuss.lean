import AustrianLawLean.UVG.Voraussetzungen
import AustrianLawLean.UVG.Hoehe

/-!
# Fragen: Unterhaltsvorschuss

Beispielfragen an die Module von AP 60. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Unterhaltsvorschuss

/-! ## Unterhaltsvorschuss für Kinder -/

open UVG.Voraussetzungen UVG.Hoehe in
/-- **Frage:** Der Vater meiner vierjährigen Tochter (österreichische Staatsbürgerin, wir leben getrennt von
    ihm) ist zu 400 Euro Unterhalt im Monat verpflichtet, zahlt aber nichts. Ich habe Exekution auf sein Gehalt
    beantragt. Bekomme ich 2026 vom Staat Unterhaltsvorschuss, und in welcher Höhe?
    **Antwort:** Ja, im Modell die vollen 400 Euro, weil der Titel unter dem Höchstbetrag 2026 von 855,16 Euro
    liegt. -/
theorem frage_vorschuss_titel :
    pruefe { minderjaehrig := true, aufenthaltInland := true, staat := .oesterreichisch }
      { titelAlterMonate := some 12, schuldnerZahltNichtGanz := true, exekutionBeantragt := true }
      = .gewaehrbar [.titel] ∧
    vorschuss .titel { hoechst := hoechstbetrag2026, alterMonate := 48, beantragt := 40000,
                       titelbetrag := 40000, gesetzlich := 40000, begehrt := none } = some 40000 := by
  decide

open UVG.Voraussetzungen UVG.Hoehe in
/-- **Frage:** Unser Gericht hat dem Vater meines Sohnes 900 Euro Unterhalt im Monat auferlegt. Gibt es
    dann auch 900 Euro Unterhaltsvorschuss?
    **Antwort:** Nein, im Modell höchstens den Höchstbetrag von 855,16 Euro (2026); die restlichen 44,84
    Euro bleiben eine Forderung gegen den Vater. -/
theorem frage_vorschuss_hoechstbetrag :
    vorschuss .titel { hoechst := hoechstbetrag2026, alterMonate := 100, beantragt := 90000,
                       titelbetrag := 90000, gesetzlich := 90000, begehrt := none } = some 85516 ∧
    85516 < 90000 := by
  decide

open UVG.Voraussetzungen UVG.Hoehe in
/-- **Frage:** Der Vater meiner siebenjährigen Tochter sitzt acht Monate im Gefängnis und kann deshalb nicht
    zahlen; einen Unterhaltstitel gibt es nicht. Welchen Vorschuss bekommt sie 2026, wenn sie keine eigenen
    Einkünfte hat?
    **Antwort:** Ja, einen Haftvorschuss (§ 4 Z 3 UVG), im Modell die Hälfte des Höchstbetrags, aufgerundet auf
    volle Euro: 428 Euro. -/
theorem frage_haftvorschuss :
    pruefe { minderjaehrig := true, aufenthaltInland := true, staat := .oesterreichisch }
      { haftMonate := 8, haftHindertZahlung := true } = .gewaehrbar [.haft] ∧
    vorschuss .haft { hoechst := hoechstbetrag2026, alterMonate := 7 * 12 + 3, beantragt := 0,
                      titelbetrag := 0, gesetzlich := 0, begehrt := none } = some 42800 := by
  decide

open UVG.Voraussetzungen in
/-- **Frage:** Mein Sohn lebt bei mir und dem Vater, der nicht zahlt, obwohl ein Titel besteht. Gibt es
    Unterhaltsvorschuss?
    **Antwort:** Nein, wer mit dem Unterhaltsschuldner im gemeinsamen Haushalt lebt, hat keinen Anspruch
    (§ 2 Abs 2 Z 1 UVG). Auch der Unterstützungsfonds für Alleinerziehende (UFG-AE, seit 1. Juli 2026) hilft nicht
    weiter, wenn die Eltern als Paar zusammenleben: Dann ist die Mutter oder der Vater dort nicht alleinerziehend
    (§ 2 Z 1 UFG-AE); Härtefälle nach § 5 Abs 3 sind nicht modelliert. -/
theorem frage_gemeinsamer_haushalt :
    pruefe { minderjaehrig := true, aufenthaltInland := true, staat := .oesterreichisch,
             imHaushaltMitSchuldner := true }
      { titelAlterMonate := some 12, schuldnerZahltNichtGanz := true, exekutionBeantragt := true }
      = .keinAnspruchNach2 := by
  decide

open UVG.Voraussetzungen UVG.Hoehe in
/-- **Frage:** Muss meine Tochter den Unterhaltsvorschuss zurückzahlen, wenn der Vater zahlt oder gepfändet
    wird?
    **Antwort:** Ja, aber nur soweit der Vater tatsächlich zahlt: Beim Titelvorschuss zahlt das Kind im Modell
    nur den hereingebrachten Betrag zurück, etwa 375 Euro von 400 Euro Vorschuss. -/
theorem frage_rueckzahlung :
    rueckzahler .titel = .kindSoweitHereingebracht ∧ kindZahltZurueck 37500 40000 = 37500 := by
  decide

end AustrianLawLean.Fragen.Unterhaltsvorschuss
