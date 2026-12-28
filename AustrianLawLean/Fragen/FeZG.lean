import AustrianLawLean.FeZG.Zuschuss
import AustrianLawLean.FeZGV.Hoehe

/-!
# Fragen: Fernsprechentgeltzuschuss

Beispielfragen an `FeZG.Zuschuss` und `FeZGV.Hoehe`. Die Antworten gelten im Modell (Fassung am 29. Dezember 2026;
Lehrlinge: der Richtsatz ist eine Eingabe, das Modell kennt ihn nicht). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FeZG

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.FeZG

/-- **Frage:** Ich habe schon einen Telefonzuschuss für einen Anschluss in meinem Haushalt. Bekomme ich für einen zweiten
Anschluss im selben Haushalt noch einen?
    **Antwort:** Nein. Pro Haushalt gibt es nur eine Zuschussleistung (§ 3 Abs 1 Z 1 FeZG). Das gilt auch dann, wenn die
    anderen Voraussetzungen offen sind. -/
theorem frage_doppelbezug :
    anspruch
      { doppelbezug := true, volljaehrig := true, nichtVorgeschoben := Wertung.offen,
        nichtGeschaeftlich := Wertung.offen, nachFassung2024 := true }
      (.leistungsbezug true) = .kein := by
  decide

/-- **Frage:** Ich bin Lehrling. Mein Haushalts-Nettoeinkommen liegt 12 % über dem Richtsatz für meinen Haushalt. Habe ich
Anspruch?
    **Antwort:** Ja, wenn das Einkommen den Richtsatz um nicht mehr als 12 % übersteigt (§ 3 Abs 2 Z 9 FeZG) und die übrigen
    Voraussetzungen des § 3 Abs 1 erfüllt sind. Liegt es darüber, nein. Ein Cent mehr genügt. Der Richtsatz ist eine Eingabe
    (er richtet sich nach der Zahl der Haushaltsmitglieder), und das Einkommen gilt nach den Abzügen des § 2 Abs 3. -/
theorem frage_lehrling_grenze :
    anspruch
      { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
        nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true }
      (.lehrling true 112000 100000) = .anspruch ∧
    anspruch
      { doppelbezug := false, volljaehrig := true, nichtVorgeschoben := Wertung.ja,
        nichtGeschaeftlich := Wertung.ja, nachFassung2024 := true }
      (.lehrling true 112001 100000) = .kein := by
  decide

/-- **Frage:** Wie viel bekomme ich im Monat, und wird mir der Betrag ausgezahlt?
    **Antwort:** Nein, ausgezahlt wird nichts an die Person. Sie erhält eine Gutschrift auf die Rechnung des Betreibers in
    Höhe von 10 Euro im Monat (§ 1 FeZGV, § 10 Abs 1 FeZG); ein Jahr sind 120 Euro. -/
theorem frage_hoehe :
    FeZGV.monatlichCent = 1000 ∧ FeZGV.jahresZuschussCent = 12000 := by
  decide

end AustrianLawLean.Fragen.FeZG
