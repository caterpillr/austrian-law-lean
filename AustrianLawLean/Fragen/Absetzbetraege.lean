import AustrianLawLean.EStG.AbsetzbetraegeAllaussagen

/-!
# Fragen: Absetzbeträge (§ 33 EStG 1988)

Beispielfragen an das Modul `EStG.AbsetzbetraegeAllaussagen`. Die Antworten gelten im Modell (siehe Dateikopf von `EStG.Absetzbetraege`; Werte 2026
nach der geltenden Fassung, Stand 3. Dezember 2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Absetzbetraege

open EStG.Absetzbetraege

/-- **Frage:** Ich bin Pendler mit Pendlerpauschale und verdiene 2026 mehr, sodass ich in den Bereich komme, in dem der erhöhte Verkehrsabsetzbetrag
eingeschliffen wird. Kann mir das Einschleifen mehr wegnehmen, als ich mehr verdiene?
**Antwort:** Nein, der Verkehrsabsetzbetrag allein nicht: Er (§ 33 Abs 5 EStG) sinkt bei Mehreinkommen nie um mehr als das Mehreinkommen, für jedes Einkommen
(Annahmen: Dienstverhältnis, Pendlerpauschale, Modell des Einschleifens mit Rundung zugunsten des Steuerpflichtigen). Beispiel 2026: Von 15 069 Euro auf 16 056 Euro
Einkommen sinkt der Betrag um 357 Euro bei 987 Euro Mehreinkommen. Mit der Tarifsteuer auf das Mehreinkommen ergibt das in diesem Bereich 554,40 Euro Mehrbelastung auf 987 Euro
(rund 56 %, `erhoehter_vab_grenzbelastung_ueber_55`); dass auch die Gesamtbelastung für jedes Einkommen unter 100 % bleibt, ist nicht bewiesen. -/
theorem frage_einschleifen_pendler :
    (∀ x y : Nat, x ≤ y →
      verkehrsabsetzbetragCent betraege2026 true true x ≤
        verkehrsabsetzbetragCent betraege2026 true true y + (y - x)) ∧
    verkehrsabsetzbetragCent betraege2026 true true 1506900 -
      verkehrsabsetzbetragCent betraege2026 true true 1605600 = 35700 :=
  ⟨fun x y h => vab_nie_mehr_verlust_als_mehreinkommen betraege2026 (vab_ordnung_2026_2027.1) true true x y h, by decide⟩

/-- **Frage:** Ich habe zwei Kinder, aber nur 500 Euro Tarifsteuer im Jahr. Bekomme ich einen Kindermehrbetrag (angenommen, die Voraussetzungen des § 33 Abs 7 EStG
liegen vor; sie sind im Modell nur ein Eingabewert)?
**Antwort:** Ja, 900 Euro (die 500 Euro sind die Steuer nach Abs 1 vor den Absetzbeträgen): Tarifsteuer und Kindermehrbetrag ergeben zusammen 700 Euro je Kind, also 1 400 Euro. Bei 1 400 Euro Tarifsteuer oder mehr gibt es nichts (für jede Tarifsteuer ab 1 400 Euro: `kindermehrbetrag_schranken`). -/
theorem frage_kindermehrbetrag :
    kindermehrbetragCent true 2 50000 = 90000 ∧
    50000 + kindermehrbetragCent true 2 50000 = 70000 * 2 ∧
    (∀ t : Nat, 140000 ≤ t → kindermehrbetragCent true 2 t = 0) := by
  refine ⟨by decide, kindermehrbetrag_summe 2 50000 (by decide) (by decide), fun t h => ?_⟩
  exact (kindermehrbetrag_schranken true 2 t).2.2.2 (by omega)

/-- **Frage:** Ich schulde 400 Euro Unterhalt im Monat und habe im Jahr insgesamt 4 799,88 Euro gezahlt. Steht mir der Unterhaltsabsetzbetrag für zwölf Monate zu?
**Antwort:** Nein. Im Modell (§ 33 Abs 4 Z 3 lit d EStG, VwGH Ro 2023/13/0017) zählen nur voll gezahlte Monatsbeträge: bei 479 988 Cent sind es elf Monate; zwölf genau ab
4 800 Euro. Annahmen: 400 Euro sind der geschuldete Monatsunterhalt des ganzen Jahres, die Zahlungen gehören diesem Jahr, die übrigen Voraussetzungen des Unterhaltsabsetzbetrags liegen vor. -/
theorem frage_unterhalt_teilzahlung :
    uabErfuellteMonate 479988 40000 = 11 ∧
    (∀ g : Nat, g < 12 * 40000 → uabErfuellteMonate g 40000 < 12) ∧
    uabErfuellteMonate 480000 40000 = 12 := by
  refine ⟨by decide, fun g h => (uabErfuellteMonate_grenzen g 40000 (by decide)).2.2 h, by decide⟩

end AustrianLawLean.Fragen.Absetzbetraege
