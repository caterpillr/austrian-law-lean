import AustrianLawLean.ErdgasAbgG.AbgabeAllaussagen

/-!
# Fragen: Erdgasabgabe (Satz, Rundung, Vergütung)

Beispielfragen an `ErdgasAbgG.AbgabeAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand: geltende Fassung
vom 7. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: ErdgasAbgG: drei Fragen (Satz im Dezember 2026 und Jänner 2027, Rundung bei kleiner Menge, Vergütung von Wasserstoff zum Heizen) | `frage_satz_jaenner`, `frage_rundung_kleine_menge`, `frage_wasserstoff_heizen`

namespace AustrianLawLean.Fragen.Erdgasabgabe

open Energieabgaben.Gemeinsam
open ErdgasAbgG.Abgabe
open ErdgasAbgG.AbgabeAllaussagen

/-- **Frage:** Wird die Erdgasabgabe zum Jahreswechsel 2026/2027 oder später wieder niedriger?
    **Antwort:** Nein. Der Satz nimmt zu keinem späteren Zeitpunkt ab (`satz_monoton_zeit`); er hat nur vier Werte, und seit
    1. Jänner 2025 gilt der volle Satz von 0,066 Euro je m³, unverändert im Dezember 2026 und im Jänner 2027
    (`satz_konstant_zwischen`). Für Wasserstoff gälte 0,021 Euro, aber nur mit Kundmachung (nicht Steuergegenstand nach dem Stand vom
    7. Dezember 2026). Annahme: Eine künftige Gesetzesänderung ist im Modell nicht abgebildet. -/
theorem frage_satz_jaenner :
    satz ⟨2026, 12⟩ .erdgas = some 6600 ∧ satz ⟨2027, 1⟩ .erdgas = some 6600 ∧ satz ⟨2024, 12⟩ .erdgas = some 1196 := by
  decide

/-- **Frage:** Sind bei einer Monatsmenge von nur 1 m³ Erdgas (geliefert oder verbraucht, Vorgang ab 2025) 7 Cent Abgabe zu rechnen?
    **Antwort:** Ja. Bei 0,066 Euro je m³ sind es 6,6 Cent, kaufmännisch gerundet 7 Cent; bei 2 m³ 13 Cent (13,2), bei 5 m³ genau 33 Cent.
    Genau dann ohne Rundung, wenn die Menge durch 5 teilbar ist (`cent_erdgas_genau_gdw`). Annahme (Lesart): Die Menge des Kalendermonats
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
    Heizen wird dagegen nie vergütet (im Modell mit einem Zweck je Verwendung) (`verheizen_erdgas_nie`). Der Antrag ist spätestens im Kalenderjahr nach der Verwendung zu stellen
    (`antrag_scharf`). -/
theorem frage_wasserstoff_heizen :
    verguetungsgruende false .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } ≠ [] ∧
    verguetungsgruende true .erdgas { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    antragRechtzeitig 2026 2027 = true ∧ antragRechtzeitig 2026 2028 = false := by
  decide

end AustrianLawLean.Fragen.Erdgasabgabe
