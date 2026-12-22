import AustrianLawLean.ErdgasAbgG.AbgabeAllaussagen

/-!
# Fragen: Erdgasabgabe (Satz, Rundung, Vergütung)

Beispielfragen an `ErdgasAbgG.AbgabeAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf der Module); Stand: geltende Fassung
vom 7. Dezember 2026 (der Text war am 17. Dezember 2026 unverändert). Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: ErdgasAbgG: drei Fragen (Satz im Dezember 2026 und Jänner 2027, Rundung bei kleiner Menge, Vergütung von Wasserstoff zum Heizen) | `frage_satz_jaenner`, `frage_rundung_kleine_menge`, `frage_wasserstoff_heizen`

namespace AustrianLawLean.Fragen.Erdgasabgabe

open Energieabgaben.Gemeinsam
open ErdgasAbgG.Abgabe
open ErdgasAbgG.AbgabeAllaussagen

/-- **Frage:** Sinkt der Satz der Erdgasabgabe im Modell nach Dezember 2026?
    **Antwort:** Im Modell nein: Der Satz nimmt zu keinem späteren Zeitpunkt ab, für alle Zeitpunkte ab Mai 2022 und alle Energieträger (der Allsatz `satz_monoton_zeit` steht im Typ); er hat nur vier Werte, und seit
    1. Jänner 2025 gilt der volle Satz von 0,066 Euro je m³, unverändert im Dezember 2026 und im Jänner 2027
    (`satz_konstant_zwischen`). Für Wasserstoff gälte 0,021 Euro, aber nur mit Kundmachung (nicht Steuergegenstand nach dem Stand vom
    7. Dezember 2026). Annahme: Eine künftige Gesetzesänderung ist im Modell nicht abgebildet. -/
theorem frage_satz_jaenner :
    satz ⟨2026, 12⟩ .erdgas = some 6600 ∧ satz ⟨2027, 1⟩ .erdgas = some 6600 ∧ satz ⟨2024, 12⟩ .erdgas = some 1196 ∧
    (∀ (z1 z2 : Zeitpunkt) (t : Energietraeger), z1.index ≤ z2.index → ∀ a b : Nat,
      satz z1 t = some a → satz z2 t = some b → a ≤ b) :=
  ⟨by decide, by decide, by decide, satz_monoton_zeit⟩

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
    zu stellen; das Beispiel prüft das nur auf Jahresebene (`antrag_scharf`), **ohne Fristverschiebung**: Fällt der 31. Dezember auf einen Samstag, Sonntag oder Feiertag, könnte der
    Antrag nach Art 5 EuFrÜb oder § 108 Abs 3 BAO noch am nächsten Werktag rechtzeitig sein; ob das gilt, ist offene Lesart (`Gemeinsam.antragEnde`, `antrag_ende_sonntag_2028`). -/
theorem frage_wasserstoff_heizen :
    verguetungsgruende false .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    verguetungsgruende true .wasserstoff { Verwendung.keine with nachweislichVersteuert := true } ≠ [] ∧
    verguetungsgruende true .erdgas { Verwendung.keine with nachweislichVersteuert := true } = [] ∧
    antragRechtzeitig 2026 2027 = true ∧ antragRechtzeitig 2026 2028 = false := by
  decide

end AustrianLawLean.Fragen.Erdgasabgabe
