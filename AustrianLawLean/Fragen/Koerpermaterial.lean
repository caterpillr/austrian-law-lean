import AustrianLawLean.BSG.Spende
import AustrianLawLean.BSG.Strafen
import AustrianLawLean.GSG.Spende
import AustrianLawLean.GSG.Strafen

/-!
# Fragen: Blut und Gewebe (BSG 1999 und GSG)

Beispielfragen an die Module `BSG/Spende.lean`, `BSG/Strafen.lean`, `GSG/Spende.lean` und `GSG/Strafen.lean`. Die Antworten gelten
im Modell (siehe Dateikopf der Module, besonders die als Lesart markierten Stellen). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Koerpermaterial

/-! ## Blut spenden -/

open BSG.Spende in
/-- **Frage:** Eine Blutspendeeinrichtung zahlt einer Spenderin 20 Euro für eine Vollblutspende, die für Produkte zur direkten
Transfusion gedacht ist. Ein Notfall liegt nicht vor; niemand hat sie dazu aufgefordert. Ist das zulässig?
**Antwort:** Nein. Nach § 8 Abs 4 BSG 1999 muss eine solche Spende gänzlich unbezahlt sein. Ein Aufwandersatz ist nur zulässig,
wenn eine akute Notfallsituation besteht und die Einrichtung sie unverzüglich zur Spende aufgefordert hat. -/
theorem frage_vollblut_zahlung :
    ergebnis (mk .vollblutDirekteTransfusion false 2000 false) = .unbezahltVerletzt := by decide

open BSG.Spende in
/-- **Frage:** Ein Spender gibt Plasma für die Weiterverarbeitung ab und bekommt 15 Euro Aufwandersatz. Darf die Einrichtung das?
**Antwort:** Offen. § 8 Abs 4 BSG 1999 verbietet einen Gewinn, aber der Wortlaut sagt nicht, ob ein Aufwandersatz dafür ein Gewinn ist.
Das Modell lässt die Frage offen. -/
theorem frage_plasma_aufwand :
    ergebnis (mk .andere false 1500 false) = .offenAufwand := by decide

open BSG.Strafen in
/-- **Frage:** Eine Blutspendeeinrichtung wurde innerhalb von fünf Jahren zweimal nach § 22 Abs 1 BSG 1999 bestraft, mit Geldstrafen
von zusammen 7 260 Euro. Muss die Bewilligung entzogen werden?
**Antwort:** Nein, nach § 20 Z 3 BSG 1999 nicht: Die Summe muss über 7 260 Euro liegen. Bei genau 7 260 Euro reicht es nicht; bei
7 260,01 Euro reicht es (das Modell prüft die Grenze in Cent, siehe `entzug_z3_grenze`). Andere Gründe nach § 20 (Z 1, 2, 4) sind
hier nicht geprüft; Z 4 verlangt zwei schwere Strafen nach § 22 Abs 2 ohne Summe. -/
theorem frage_entzug_summe :
    entziehungZ3 { jahr := 2010, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2008, monat := 1, tag := 1 }, 363000⟩, ⟨{ jahr := 2009, monat := 1, tag := 1 }, 363000⟩ ] = false := by
  decide

open BSG.Strafen in
/-- **Frage:** Ein Verstoß gegen das Blutsicherheitsgesetz geschah am 10. März 1999. Gilt das BSG 1999 dafür?
**Antwort:** Nein. Nach § 29 Abs 1 BSG 1999 ist das Gesetz erst auf Sachverhalte anzuwenden, die sich nach dem 10. März 1999
verwirklichen. Ein Verstoß am 10. März 1999 fällt nicht darunter; am 11. März 1999 schon (`anwendbar_grenze`). -/
theorem frage_bsg_zeitlich :
    anwendbar { jahr := 1999, monat := 3, tag := 10 } = false := by decide

/-! ## Gewebe spenden und speichern -/

open GSG.Spende in
/-- **Frage:** Eine Frau lässt sich 2024 Stammzellen für ihre eigene spätere Behandlung entnehmen und einlagern. Die Behandlung
selbst ist ein anderer medizinischer Eingriff. Fällt die Einlagerung unter das Gewebesicherheitsgesetz?
**Antwort:** Ja. § 1 Abs 3 Z 1 GSG nimmt nur Zellen aus, die innerhalb ein und desselben Eingriffs als eigenes Transplantat
verwendet werden. Eingelagerte Zellen, die später außerhalb dieses Eingriffs zurückübertragen werden, fallen nach dem Wortlaut
darunter. Der Oberste Gerichtshof hat das nur als nicht tragenden Satz wiedergegeben (6 Ob 230/23a, Rn 32). -/
theorem frage_stammzellen_erfasst :
    erfasst .autologAusserhalb = true := by decide

open GSG.Spende in
/-- **Frage:** Eine Klinik zahlt einer lebenden Person, die Stammzellen gespendet hat, einen Gewinn von 2 000 Euro zusätzlich zum
Ersatz ihrer Auslagen. Ist die Zahlung wirksam?
**Antwort:** Nein, soweit es ein Gewinn ist. Nach § 4 Abs 6 GSG ist ein finanzieller Gewinn verboten und das Rechtsgeschäft
nichtig. Eine angemessene Entschädigung für Verdienstentgang und Auslagen eines lebenden Spenders bleibt nach § 4 Abs 7 erlaubt.
Das Modell führt den Gewinn als eigenen Zweck (`gewinn`); wo die Grenze zwischen Entschädigung und Gewinn liegt, sagt der Wortlaut
nicht. -/
theorem frage_gewinn_nichtig :
    zahlung true .gewinn .ja = .nichtig := by decide

open GSG.Strafen in
/-- **Frage:** Der Inhaber eines Zertifikats für eine Entnahmeeinrichtung wurde dreimal innerhalb von fünf Jahren nach § 35 Abs 1 GSG
bestraft. Kann das Zertifikat entzogen werden?
**Antwort:** Ja, nach § 28 Abs 1 Z 3 GSG; die Behörde „hat“ es zu entziehen, wenn die Voraussetzung vorliegt. Drei Strafen nach
§ 35 Abs 1 innerhalb von fünf Jahren genügen; zwei genügen nicht, auch nicht mit höheren Beträgen (das Modell zählt die
Strafen, nicht die Summe). Andere Entziehungsgründe (Z 1, 2) sind nicht geprüft. -/
theorem frage_entzug_drei :
    entziehungZ3 { jahr := 2012, monat := 6, tag := 1 }
        [ ⟨{ jahr := 2009, monat := 1, tag := 1 }, 100⟩, ⟨{ jahr := 2010, monat := 1, tag := 1 }, 100⟩,
          ⟨{ jahr := 2011, monat := 1, tag := 1 }, 100⟩ ] = true := by decide

end AustrianLawLean.Fragen.Koerpermaterial
