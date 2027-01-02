import AustrianLawLean.KrntHeizG.Grenzwerte
import AustrianLawLean.KrntHeizG.Brennstoffe
import AustrianLawLean.KrntHeizG.Sanierung
import AustrianLawLean.KrntHeizG.Entgelt

/-!
# Fragen: Heizen in Kärnten (K-HeizVO: Grenzwerte, Brennstoffe, Sanierung, Entgelt)

Beispielfragen an die Module `KrntHeizG.Grenzwerte`, `KrntHeizG.Brennstoffe`, `KrntHeizG.Sanierung` und `KrntHeizG.Entgelt`. Die
Antworten gelten in der Fassung in Kraft am 2. Jänner 2027 und für Anlagen, die nicht nach Gewerbe-, Abfallwirtschafts-,
Kessel- oder Elektrizitätsrecht des Bundes betrieben werden.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.KrntHeizVOGrenzwerte

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KrntHeizG.Grenzwerte AustrianLawLean.KrntHeizG.Brennstoffe AustrianLawLean.KrntHeizG.Sanierung
  AustrianLawLean.KrntHeizG.Entgelt

/-- **Frage:** In Kärnten misst der Rauchfangkehrer bei Ihrem automatisch beschickten Pelletkessel (unter 100 kW
Brennstoffwärmeleistung) als Beurteilungswert 1 900 mg CO je Kubikmeter bei 6 % Sauerstoff. Ist das in Ordnung?
    **Antwort:** Nein. Für automatisch beschickte Kessel mit festem biogenem Brennstoff sind höchstens 1 800 mg je Kubikmeter
    erlaubt; händisch beschickt wären es 4 500 (§ 9 Abs 1 K-HeizVO). -/
theorem frage_pellet_co :
    verlustUndCoEingehalten (festWerte true true) ⟨15, 1900⟩ = false ∧
      verlustUndCoEingehalten (festWerte true false) ⟨15, 1900⟩ = true ∧ (festWerte true true).co = 1800 := by
  decide

/-- **Frage:** Dürfen Sie in Kärnten in Ihrem Ölkessel mit 30 kW, der schon seit Jahren läuft, neu geliefertes Heizöl leicht verbrennen?
    **Antwort:** Nein. In bestehenden Anlagen über 70 kW Nennwärmeleistung war Heizöl leicht nur bis 1. Jänner 2018 erlaubt; seither
    nur in neu errichteten Anlagen über 400 kW (§ 12 Abs 1 K-HeizVO). Für vor dem 1. April 2015 geliefertes Öl gilt § 12 nicht
    (§ 23 Abs 4). -/
theorem frage_krntheizvogrenzwerte_heizoel_leicht :
    zulaessig ⟨2027, 1, 2⟩ false { musterLieferung with stoff := .heizoelLeicht, schwefel := 1000, nennwaerme := 30 }
      = some false := by
  decide +kernel

/-- **Frage:** Dürfen Sie in Kärnten Ihr Brennholz im Keller lagern?
    **Antwort:** Ja, wenn der Raum gut gelüftet ist, das Holz vorgetrocknet ist und es luftig liegt und gegen Bodenfeuchtigkeit,
    Regen und Schnee geschützt ist. Sonst ist eine Lagerung im Gebäude nicht zulässig (§ 13 Z 1 K-HeizVO). -/
theorem frage_holz_keller :
    lagerZulaessig ⟨2027, 1, 2⟩ false .stueckholz { musterLager with innerhalbGebaeude := true, gutGelueftet := true, vorgetrocknet := true }
        = some true ∧
      lagerZulaessig ⟨2027, 1, 2⟩ false .stueckholz { musterLager with innerhalbGebaeude := true, vorgetrocknet := true } = some false := by
  decide +kernel

/-- **Frage:** Dürfen Sie in Kärnten Kartons zum Heizen in Ihren Kachelofen stecken?
    **Antwort:** Nein. Papier, Kartonagen und handelsübliche Anzündhilfen sind nur zum Anfeuern im dafür notwendigen Ausmaß erlaubt
    (§ 12 Abs 2 K-HeizVO). -/
theorem frage_karton :
    verbrennenErlaubt ⟨2027, 1, 2⟩ false .anzuendhilfeAlsBrennstoff = some false ∧
      verbrennenErlaubt ⟨2027, 1, 2⟩ false .anzuendhilfeZumAnfeuern = some true := by
  decide +kernel

/-- **Frage:** In Kärnten wurde am 3. März 2027 festgestellt, dass Ihr kleiner Heizkessel die Grenzwerte nicht einhält, und eine
Reparatur würde genügen. Haben Sie dafür bis Ende Mai Zeit?
    **Antwort:** Nein. Die Sanierung muss innerhalb von längstens acht Wochen ab der Feststellung erfolgen, hier bis 28. April 2027
    (§ 21 Abs 1 K-HeizVO). -/
theorem frage_krntheizvogrenzwerte_acht_wochen :
    rechtzeitig { musterFall with wartungGenuegt := true, erneuerungNoetig := false } ⟨2027, 5, 31⟩ = some .nein ∧
      rechtzeitig { musterFall with wartungGenuegt := true, erneuerungNoetig := false } ⟨2027, 4, 28⟩ = some .ja := by
  decide +kernel

/-- **Frage:** Ihr Kärntner Heizkessel von 2010 (30 kW) überschreitet den CO-Grenzwert nur wenig und muss ausgetauscht werden.
Können Sie dafür mehr als fünf Jahre bekommen?
    **Antwort:** Ja. Für rechtmäßig vor dem 1. April 2015 errichtete Anlagen verlängert sich die Frist bei Überschreitungen bis 100 % beim
    CO und bis 20 % beim Abgasverlust auf höchstens acht Jahre; die genaue Frist steht im Prüfbericht (§ 21 Abs 3 Z 3 und Abs 7 Z 5 K-HeizVO). -/
theorem frage_altanlage_acht_jahre :
    hoechstfrist { musterFall with errichtet := ⟨2010, 1, 1⟩ } = some (.jahre 8) ∧ hoechstfrist musterFall = some (.jahre 5) := by
  decide +kernel

/-- **Frage:** Wie oft muss in Kärnten die Energieeffizienz Ihres Gaskessels für die Gebäudeheizung mit 120 kW Nennleistung inspiziert werden: alle zwei
Jahre?
    **Antwort:** Nein. Für Gasheizkessel über 100 kW gilt alle vier Jahre; alle zwei Jahre gilt für andere Heizkessel über 100 kW
    (§ 19 Abs 3 K-HeizVO). -/
theorem frage_gaskessel_inspektion : inspektionJahre false true 120 true = some (some 4) ∧ inspektionJahre false true 120 false = some (some 2) := by
  decide +kernel

/-- **Frage:** Darf der Rauchfangkehrer in Kärnten für die einfache Überprüfung (Abgasmessung) Ihres Kessels 2027 70 Euro verlangen?
    **Antwort:** Nein. Das Entgelt für die Überprüfung nach § 15 darf höchstens 61 Euro betragen (§ 22 Abs 1 K-HeizVO). -/
theorem frage_entgelt :
    entgeltZulaessig (hoechstUeberpruefung false ⟨2027, 3, 1⟩) 7000 = some false ∧
      entgeltZulaessig (hoechstUeberpruefung false ⟨2027, 3, 1⟩) 6100 = some true := by
  decide +kernel

end AustrianLawLean.Fragen.KrntHeizVOGrenzwerte
