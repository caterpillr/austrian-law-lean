import AustrianLawLean.ErdgasAbgG.AbgabeAllaussagen

/-!
# Fragen: Erdgasabgabe (Satz, Rundung, Vergütung)

Beispielfragen an `ErdgasAbgG.AbgabeAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand: Fassung vom
7. Dezember 2026 für Vorgänge bis 2026, Fassung vom 1. Jänner 2027 für die Sätze je MWh. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: ErdgasAbgG: drei Fragen (Satz im Dezember 2026 und Jänner 2027 (je MWh), Rundung bei kleiner Menge, Vergütung von Wasserstoff zum Heizen) | `frage_satz_jaenner`, `frage_rundung_kleine_menge`, `frage_wasserstoff_heizen`

namespace AustrianLawLean.Fragen.Erdgasabgabe

open Energieabgaben.Gemeinsam
open ErdgasAbgG.Abgabe
open ErdgasAbgG.AbgabeAllaussagen

/-- **Frage:** Bleibt der Satz der Erdgasabgabe nach Dezember 2026 bei 0,066 Euro je m³?
    **Antwort:** Nein. Ab 1. Jänner 2027 wird je MWh abgerechnet: 5,722 Euro je MWh (Wasserstoff 5,932 Euro, § 5 Abs 2 in der Fassung
    BGBl. I Nr. 129/2026). Bis dahin gelten 0,066 Euro je m³ (in den Jahren bis 2024 abgesenkt auf 0,01196 Euro). Ob Ihr Gas damit teurer
    wird, hängt vom Brennwert ab (wie viele kWh in einem m³ stecken), den das Modell nicht rechnet. Innerhalb der Sätze je m³ sinkt der
    Satz zu keinem späteren Zeitpunkt (`satz_monoton_zeit`). -/
theorem frage_satz_jaenner :
    satz ⟨2026, 12⟩ .erdgas = some 6600 ∧ satz ⟨2027, 1⟩ .erdgas = none ∧ satzMWh ⟨2027, 1⟩ .erdgas = some 572200 ∧
    satz ⟨2024, 12⟩ .erdgas = some 1196 ∧
    (∀ (z1 z2 : Zeitpunkt) (t : Energietraeger), z1.index ≤ z2.index → ∀ a b : Nat,
      satz z1 t = some a → satz z2 t = some b → a ≤ b) :=
  ⟨by decide, by decide, by decide, by decide, satz_monoton_zeit⟩

/-- **Frage:** Sind bei einer Monatsmenge von nur 1 m³ Erdgas (geliefert oder verbraucht, Vorgang ab 2025) 7 Cent Abgabe zu rechnen?
    **Antwort:** Ja. Bei 0,066 Euro je m³ sind es 6,6 Cent, kaufmännisch gerundet 7 Cent; bei 2 m³ 13 Cent (13,2), bei 5 m³ genau 33 Cent.
    Allgemein (ganze m³) genau dann ohne Rundung, wenn die Menge durch 5 teilbar ist (Satz `cent_erdgas_genau_gdw`, nicht im Typ dieser Frage). Annahme (Lesart): Die Menge des Kalendermonats
    wird zu einem Betrag gerechnet (§ 6 Abs 1 Satz 1); bei Rundung je Lieferung wäre die Summe bei zwei Teilmengen um höchstens einen Cent anders
    (`abgabe_teilung_erdgas`), bei mehr Lieferungen um mehr. -/
theorem frage_rundung_kleine_menge :
    inCentGerundet (abgabe 1 6600) = 7 ∧ inCentGerundet (abgabe 2 6600) = 13 ∧ inCentGerundet (abgabe 5 6600) = 33 := by
  decide

/-- **Frage:** Kann ich die Erdgasabgabe vergütet bekommen, wenn ich Wasserstoff zum Heizen verwende?
    **Antwort:** Nein, nach dem Stand vom 7. Dezember 2026: Die Anwendung des § 2 Abs 1 Z 2 und 3 ist nicht kundgemacht, Wasserstoff ist
    daher nicht Steuergegenstand, und es gibt keinen „nachweislich versteuerten“ Wasserstoff (Annahme 2 in `ErdgasAbgG.Abgabe`; das
    Beispiel unterstellt den Nachweis und verneint die Vergütung trotzdem, weil das Modell sie an den Steuergegenstand bindet). Mit Kundmachung ja, wenn
    nachweislich versteuert (§ 3 Abs 2 Z 3 schließt nur den Treibstoff aus; `verheizen_wasserstoff_gdw_kundmachung`). Erdgas zum
    Heizen wird dagegen nie vergütet (im Modell mit einem Zweck je Verwendung) (`verheizen_erdgas_nie`). Der Antrag ist bei sonstigem Verlust bis zum Ablauf des auf die Verwendung folgenden Kalenderjahrs
    zu stellen; fällt der 31. Dezember auf einen Samstag, Sonntag oder Feiertag, endet die Frist nach § 108 Abs 3 BAO erst am nächsten Werktag (Verwendung 2027: 2. Jänner 2029). -/
theorem frage_wasserstoff_heizen :
    verguetungsgruende false .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } ≠ [] ∧
    verguetungsgruende true .erdgas { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    antragRechtzeitig 2027 ⟨2029, 1, 2⟩ = some true ∧ antragRechtzeitig 2027 ⟨2029, 1, 3⟩ = some false := by
  decide +kernel

end AustrianLawLean.Fragen.Erdgasabgabe
