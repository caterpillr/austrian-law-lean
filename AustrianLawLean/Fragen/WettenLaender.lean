import AustrianLawLean.BgldWettGebG.Gebuehren
import AustrianLawLean.BgldWettGebG.Strafen
import AustrianLawLean.NOeWettG.Wettterminalabgabe
import AustrianLawLean.NOeWettG.Strafen
import AustrianLawLean.KrntTBWG.Bewilligung
import AustrianLawLean.KrntTBWG.Strafen

/-!
# Fragen: Wettunternehmer in Burgenland, Niederösterreich und Kärnten

Beispielfragen an die Module `BgldWettGebG`, `NOeWettG` und `KrntTBWG`. Die Antworten gelten im Modell
(Fassung am 29. Dezember 2026, siehe die Köpfe der Module). Jede Antwort beginnt mit Ja, Nein oder Offen.
Die Beträge der Abgabe in Niederösterreich sind Eingaben (Anmerkungen des RIS, nicht gegen die Kundmachung geprüft).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WettenLaender

open AustrianLawLean.BgldWettGebG AustrianLawLean.NOeWettG AustrianLawLean.KrntTBWG

/-! ## Burgenland -/

/-- **Offen** (Burgenland, § 4 und Anlage 1): Nach dem Tarif sind es bei 1 000 Heller Gewinn auf 1 000 Heller Einsatz 50 Heller.
    Annahmen: Tarif ohne Anlage 1 Anmerkung 3 (ob sie die Gebühr deckelt, ist offen), Aufrundung nach der Lesart im Kopf,
    keine Umrechnung in Euro (das Gesetz regelt sie nicht). -/
example : gewinstGebuehr 1000 1000 = some 50 := by decide

/-- **Ja** (Burgenland, Anlage 1 Anmerkung 1): Bis 20 Heller Gewinn fällt keine Gewinnstgebühr an. -/
example : gewinstGebuehr 20 1000 = some 0 := by decide

/-- **Ja** (Burgenland, § 11 Abs 2), für Taten ab dem 3. August 2019 nach dem RIS-Fassungsdatum: Ist der Gewinn nicht
    zu beziffern, beträgt die Höchststrafe bei einer schweren Übertretung der §§ 2a bis 2h eine Million Euro, nach beiden
    Lesarten. Annahme: die Wertung „schwerwiegend, wiederholt oder systematisch“ ist erfüllt. -/
example : schwerLesartA none = 1000000 ∧ schwerLesartB none = 1000000 := by decide

/-! ## Niederösterreich -/

/-- **Ja** (NÖ, § 23 Abs 2): Ein Wettterminal, das in einem Monat mit 30 Tagen an 15 Tagen in Betrieb war, wird für den
    ganzen Monat abgerechnet. Mit dem Betrag 226 Euro (Anmerkung des RIS zu 2026) sind es 22 600 Cent. -/
example : monatsAbgabeCent 22600 15 30 = 22600 := by decide

/-- **Nein** (NÖ, § 23 Abs 2): An 14 Tagen eines Monats mit 30 Tagen ist die volle Abgabe nicht fällig, nur der
    anteilige Teil (14/30). Im Modell abgeschnitten auf 10 546 Cent; die Rundung ist offen. -/
example : monatsAbgabeCent 22600 14 30 = 10546 := by decide

/-- **Ja** (NÖ, § 23 Abs 3): Die Abrechnung für Mai 2027 ist bis zum 15. Juli 2027 vorzulegen. Ob ein Wochenende
    oder ein Feiertag diese Frist verschiebt, ist im Modell nicht geregelt. -/
example : abrechnungsFrist { jahr := 2027, monat := 5, tag := 1 } = { jahr := 2027, monat := 7, tag := 15 } := by
  decide

/-- **Ja** (NÖ, § 30 Abs 2): Die Wettterminalabgabe gilt ab dem 1. Jänner 2021, nicht davor. -/
example : abgabeGilt { jahr := 2021, monat := 1, tag := 1 } = true := by decide

/-! ## Kärnten -/

/-- **Offen** (Kärnten, § 5 Abs 1): Reicht eine Bankbestätigung über genau 72 600 Euro für einen festen Standort?
    „Wenigstens“ sagt ja, „übersteigen“ sagt nein. Das Gesetz entscheidet es nicht. -/
example : reicht .festerStandort .wenigstens 72600 = true ∧ reicht .festerStandort .uebersteigen 72600 = false := by
  decide

/-- **Ja** (Kärnten, § 1 Abs 4): Eine Tätigkeit von höchstens zwei Wochen (Lesart: 14 Kalendertage) ist vorübergehend,
    auch an mehr als drei Veranstaltungen. Annahme: die Befugnis nach § 1 Abs 3 liegt vor und die Anzeige ist erstattet;
    ob „im Kalenderjahr“ auch die Zeitgrenze betrifft, ist eine offene Lesart und hier nicht berücksichtigt. -/
example : voruebergehend 14 9 = true := by decide

/-- **Ja** (Kärnten, § 12e Abs 1), wenn die Verletzung nicht schwerwiegend, wiederholt oder systematisch ist: Die
    Geldstrafe beträgt höchstens 22 000 Euro. Bei schweren Fällen gilt Abs 2 (siehe die nächste Frage). -/
example : geldstrafeGeldwaesche = 22000 := by decide

/-- **Offen** (Kärnten, § 12e Abs 2): Wie hoch ist die Höchststrafe bei einer schweren Geldwäsche-Pflichtverletzung
    mit einem Nutzen von 100 Euro? Lesart M: eine Million Euro. Lesart N: 200 Euro. Das Gesetz entscheidet es nicht. -/
example : schwerLesartM (some 100) = 1000000 ∧ schwerLesartN (some 100) = 200 := by decide

end AustrianLawLean.Fragen.WettenLaender
