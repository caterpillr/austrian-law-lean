import AustrianLawLean.Vermoegen.Belastung

/-!
# Fragen: Steuern und Gebühren auf Vermögen

Beispielfragen an die Module von AP 89. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Vermoegen

/-! ## Steuern und Gebühren auf Vermögen -/

open Vermoegen.Belastung in
/-- **Frage:** Gibt es in Österreich eine Vermögensteuer auf Haus, Depot und Ersparnisse?
    **Antwort:** Nein, seit 1994 nicht mehr. Das Vermögensteuergesetz 1954 ist auf Sachverhalte nach dem
    31. Dezember 1993 nicht mehr anzuwenden (§ 25a, eingefügt durch Art. XII Steuerreformgesetz 1993,
    BGBl. Nr. 818/1993); für den Stichtag 1. Jänner 2026 ist sie im Modell null. Was jährlich anfällt, sind
    die Grundsteuer, die Bodenwertabgabe auf unbebaute Grundstücke und die Kapitalertragsteuer auf Erträge. -/
theorem frage_vermoegensteuer : vermoegensteuer ⟨2026, 1, 1⟩ = some 0 := by
  decide

open Vermoegen.Belastung in
/-- **Frage:** Ich kaufe ein Haus um 400 000 Euro von einem Fremden und finanziere es mit einem Kredit von
    280 000 Euro (Pfandrecht über 350 000 Euro); kommen zum Kaufpreis mehr als 5 Prozent an Steuern und
    Gebühren dazu?
    **Antwort:** Ja, 22 600 Euro, also 5,6 Prozent: 14 000 Euro Grunderwerbsteuer (3,5 Prozent), 4 400 Euro
    Eintragung des Eigentums (1,1 Prozent) und 4 200 Euro Eintragung des Pfandrechts (1,2 Prozent von
    350 000 Euro), ohne Notar, Makler und Kreditkosten. -/
theorem frage_hauskauf :
    let haus : Grundstueck :=
      { verkehrswertCent := 40000000, grundstueckswertCent := 33000000, einheitswertCent := 2800000,
        art := .einfamilienhaus }
    let ps := Vermoegen.Belastung.haus haus (.kauf 40000000) .sonstige 0 (some (28000000, 7000000))
      ⟨2026, 12, 1⟩
    summeBekannt ps = 2260000 ∧ 5 * 40000000 < summeBekannt ps * 100 := by
  decide

open Vermoegen.Belastung in
/-- **Frage:** Meine Mutter ist 2024 gestorben und hat mir ein Baugrundstück (Grundstückswert 120 000
    Euro, gemeiner Wert 150 000 Euro, Einheitswert 18 000 Euro) vererbt; muss ich Erbschaftssteuer zahlen?
    **Antwort:** Nein, die Erbschaftssteuer gibt es für Erwerbe nach dem 31. Juli 2008 nicht mehr (§ 1 Abs 1
    Z 1 ErbStG aufgehoben); es fallen aber 600 Euro Grunderwerbsteuer und 495 Euro Eintragungsgebühr an,
    wenn Sie sich als Eigentümer einverleiben lassen. -/
theorem frage_erbe :
    let g : Grundstueck :=
      { verkehrswertCent := 15000000, grundstueckswertCent := 12000000, einheitswertCent := 1800000,
        art := .uebrige, unbebaut := true }
    let ps := Vermoegen.Belastung.haus g (.erbschaft ⟨2024, 5, 10⟩) .geradeLinie 0 none ⟨2024, 5, 10⟩
    betragVon .erbschaftsUndSchenkungssteuer ps = some (some 0) ∧
    betragVon .grunderwerbsteuer ps = some (some 60000) ∧
    betragVon .eintragungEigentum ps = some (some 49500) := by
  decide

open Vermoegen.Belastung in
/-- **Frage:** Kostet mich ein unbebautes Baugrundstück mit Einheitswert 18 000 Euro im Jahr mehr als
    dasselbe Grundstück mit Haus (Hebesatz 500 Prozent)?
    **Antwort:** Ja, die Bodenwertabgabe von 34 Euro (1 Prozent des Teils des Einheitswerts über 14 600
    Euro, also von 3 400 Euro) kommt zur Grundsteuer von 161,75 Euro dazu; mit Haus entfällt sie. Ebenso
    rechnet der UFS Klagenfurt (26. 3. 2010, RV/0049-K/09: Einheitswert 28 600 Euro, Bemessungsgrundlage
    14 000 Euro, Abgabe 140 Euro); eine höchstgerichtliche Entscheidung dazu fand sich nicht. Nähme man 1
    Prozent des ganzen Einheitswerts, wären es 180 Euro (Gegenlesart). -/
theorem frage_unbebaut_jaehrlich :
    let g : Grundstueck :=
      { verkehrswertCent := 15000000, grundstueckswertCent := 12000000, einheitswertCent := 1800000,
        art := .uebrige, unbebaut := true }
    summeBekannt (haltenJahr g 500) = 19575 ∧
    summeBekannt (haltenJahr { g with unbebaut := false } 500) = 16175 ∧
    BWAG.Abgabe.betragGanz 1800000 = 18000 := by
  decide

open Vermoegen.Belastung in
/-- **Frage:** Ich erbe ein Grundstück, das meine Mutter 2005 um 40 000 Euro gekauft hat, und verkaufe es
    später um 200 000 Euro; zahle ich Steuer?
    **Antwort:** Ja, Immobilienertragsteuer von 30 Prozent des Gewinns: 48 000 Euro (Modell: die
    Anschaffungskosten der Mutter, Neuvermögen, keine Hauptwohnsitzbefreiung, Altvermögensregeln nicht
    geprüft). -/
theorem frage_verkauf_nach_erbe :
    betragVon .immobilienertragsteuer (verkaufNachErbe 20000000 4000000) = some (some 4800000) := by
  decide

open Vermoegen.Belastung in
/-- **Frage:** Spare ich Steuer, wenn ich das Ferienhaus (Grundstückswert 330 000 Euro, gemeiner Wert 450
    000 Euro) statt der Tochter einer Familienstiftung schenke?
    **Antwort:** Nein, die Stiftung zahlt keine Stiftungseingangssteuer auf das Grundstück (§ 1 Abs 6 Z 5
    StiftEG), aber Grunderwerbsteuer samt Äquivalent und Eintragung ohne Familienbegünstigung: 19 350 Euro
    statt 3 774 Euro bei der Tochter. -/
theorem frage_stiftung_haus :
    let g : Grundstueck :=
      { verkehrswertCent := 45000000, grundstueckswertCent := 33000000, einheitswertCent := 2800000,
        art := .einfamilienhaus }
    summeBekannt (stiftungGrundstueck g 0 ⟨2026, 12, 1⟩) = 1935000 ∧
    summeBekannt (Vermoegen.Belastung.haus g .schenkung .geradeLinie 0 none ⟨2026, 12, 1⟩) = 377400 ∧
    betragVon .stiftungseingangssteuer (stiftungGrundstueck g 0 ⟨2026, 12, 1⟩) = some (some 0) := by
  decide

end AustrianLawLean.Fragen.Vermoegen
