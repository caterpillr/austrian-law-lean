import AustrianLawLean.EStG.Aktivitaetsfreibetrag

/-!
# Fragen: Aktivitätsfreibetrag (arbeiten neben oder statt der Pension)

Beispielfragen an das Modul `EStG/Aktivitaetsfreibetrag.lean` (§ 105a und § 124b Z 500 und 514 EStG 1988, ab 2027).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Aktivitaetsfreibetrag

open AustrianLawLean.EStG.Aktivitaetsfreibetrag
open AustrianLawLean.APG.Pension (datum)

/-- **Frage:** Ich arbeite neben der Pension: Bekomme ich in Österreich den Aktivitätsfreibetrag?
    **Antwort:** Ja, ab 2027 bis zu 1 250 Euro im Monat, wenn Sie das Regelpensionsalter erreicht haben und beim Pensionsantritt 480 (Männer) oder 408 Versicherungsmonate (Frauen, ab 2028 mehr) hatten (§ 105a EStG). Bis zu sechs fehlende Monate können Sie mit vollversicherter Arbeit nachholen, bei Antritt vor Juli 2026 auch mehr. Bei einer Teilpension sind keine nötig. Geben Sie Ihrem Arbeitgeber eine Erklärung mit Nachweisen oder beantragen Sie den Freibetrag in der Veranlagung. Dafür verlieren Sie den 620-Euro-Freibetrag für Sonderzahlungen aus dieser Arbeit und den Verkehrsabsetzbetrag; ob auch dann, wenn Sie nur einen Teil des Jahres Pension beziehen, ist offen. Betriebsrenten, Verpachtung und eine Beteiligung als kapitalistischer Mitunternehmer zählen nicht. -/
theorem frage_neben_der_pension :
    voraussetzungen ⟨.maennlich, ⟨1960, 1⟩, true⟩ (.bezug ⟨datum 2025 1, 480, false, false⟩) (datum 2027 1) 0 = true ∧
    voraussetzungen ⟨.maennlich, ⟨1960, 1⟩, true⟩ (.bezug ⟨datum 2025 1, 470, false, false⟩) (datum 2027 1) 0 = false ∧
    voraussetzungen ⟨.maennlich, ⟨1960, 1⟩, true⟩ (.bezug ⟨datum 2025 1, 470, false, false⟩) (datum 2027 1) 11 = true ∧
    monatsbetragCent 200000 = 125000 := by
  decide

/-- **Frage:** Ich schiebe die Pension auf und arbeite in Österreich weiter. Bekomme ich den Aktivitätsfreibetrag?
    **Antwort:** Ja, ab 2027 bis zu 1 250 Euro im Monat ab dem Regelpensionsalter, wenn Sie schon Anspruch auf eine Alterspension haben (§ 105a EStG). Versicherungsmonate wie bei Pensionsbeziehern sind dafür nicht verlangt; beziehen Sie die Pension später, braucht es sie. Dem Arbeitgeber geben Sie eine Erklärung mit Nachweisen, sonst beantragen Sie ihn in der Veranlagung. Der Verkehrsabsetzbetrag bleibt Ihnen. Vor 2027 erzielte Einkünfte sind nicht begünstigt. -/
theorem frage_pension_aufschieben :
    voraussetzungen ⟨.weiblich, ⟨1966, 1⟩, true⟩ .aufschub (datum 2029 1) 0 = true ∧
    voraussetzungen ⟨.weiblich, ⟨1966, 1⟩, false⟩ .aufschub (datum 2029 1) 0 = false ∧
    voraussetzungen ⟨.maennlich, ⟨1961, 1⟩, true⟩ .aufschub (datum 2026 12) 0 = false ∧
    bezieherMitFreibetrag .aufschub true = false := by
  decide

end AustrianLawLean.Fragen.Aktivitaetsfreibetrag
