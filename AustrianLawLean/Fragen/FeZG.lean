import AustrianLawLean.FeZG.Zuschuss
import AustrianLawLean.FeZGV.Hoehe

/-!
# Fragen: Fernsprechentgeltzuschuss

Beispielfragen an `FeZG.Zuschuss` und `FeZGV.Hoehe`. Die Antworten gelten im Modell (Fassung am 29. Dezember 2026;
der Richtsatz wird eingegeben, weil das Gesetz keinen Eurobetrag nennt). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeZG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FeZG

/-- **Frage:** Sie haben schon einen Telefonzuschuss für einen Anschluss in Ihrem Haushalt. Bekommen Sie für einen zweiten
Anschluss im selben Haushalt noch einen?
    **Antwort:** Nein. Pro Haushalt gibt es nur eine Zuschussleistung (§ 3 Abs 1 Z 1 FeZG). Das gilt auch dann, wenn die
    anderen Voraussetzungen noch nicht geklärt sind. -/
theorem frage_doppelbezug :
    anspruch
      { doppelbezug := true, volljaehrig := true, nichtVorgeschoben := Wertung.offen,
        nichtGeschaeftlich := Wertung.offen, nachFassung2024 := true,
        einkommenCent := 100000, richtsatzCent := 100000 }
      (.leistungsbezug true) = .kein := by
  decide

/-- **Frage:** Sie sind Lehrling, und Ihr Haushalts-Nettoeinkommen liegt genau 12 % über dem Richtsatz für Ihren Haushalt.
Bekommen Sie den Zuschuss?
    **Antwort:** Ja, wenn Sie volljährig sind und die übrigen Voraussetzungen erfüllen (§ 3 Abs 1 und Abs 2 FeZG). Ein Cent mehr
    Einkommen ist schon zu viel. Der Richtsatz ist die Einkommensgrenze, die für Ihre Haushaltsgröße auch bei der
    Mindestpension gilt. Beim Einkommen zählt, was nach den Abzügen des § 2 Abs 3 FeZG übrig bleibt. -/
theorem frage_lehrling_grenze :
    anspruch
      { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
        nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
        einkommenCent := 112000, richtsatzCent := 100000 }
      (.lehrling true) = .anspruch ∧
    anspruch
      { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
        nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
        einkommenCent := 112001, richtsatzCent := 100000 }
      (.lehrling true) = .kein ∧
    anspruch
      { doppelbezug := false, volljaehrig := false, nichtVorgeschoben := Wertung.ja,
        nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
        einkommenCent := 100000, richtsatzCent := 100000 }
      (.lehrling true) = .kein := by
  decide

/-- **Frage:** Sie beziehen eine Pension. Bekommen Sie den Zuschuss unabhängig von Ihrem Einkommen?
    **Antwort:** Nein. Auch für Pensionsbezieher darf das Haushalts-Nettoeinkommen den Richtsatz um nicht mehr als 12 %
    übersteigen (§ 3 Abs 2 FeZG). -/
theorem frage_pension_einkommen :
    anspruch
      { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
        nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true,
        einkommenCent := 1000000, richtsatzCent := 100000 }
      (.leistungsbezug true) = .kein := by
  decide

/-- **Frage:** Wie viel Telefonzuschuss bekommen Sie im Monat, und wird er Ihnen ausgezahlt?
    **Antwort:** Sie bekommen 10 Euro im Monat als Gutschrift auf die Rechnung Ihres Betreibers, ausgezahlt wird nichts
    (§ 1 FeZGV, § 10 Abs 1 FeZG). Das sind 120 Euro im Jahr. Die Gutschrift gibt es bei einem Betreiber mit Vertrag nach § 11
    und gegen Vorlage des Bescheids. -/
theorem frage_telefonzuschuss_hoehe :
    FeZGV.monatlichCent = 1000 ∧ FeZGV.jahresZuschussCent = 12000 := by
  decide

end AustrianLawLean.Fragen.FeZG
