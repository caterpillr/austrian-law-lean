import AustrianLawLean.KrntLRH.Pruefung
import AustrianLawLean.OoeLRH.Pruefung

/-!
# Fragen: Landesrechnungshöfe in Kärnten und Oberösterreich

Beispielfragen an `KrntLRH.Pruefung` (K-LRHG, Gesetzesnummer `10000207`) und `OoeLRH.Pruefung` (Oö. Landesrechnungshofgesetz 2013,
Gesetzesnummer `20000737`), Fassung am 31. Dezember 2026. Die Antworten gelten im Modell; die Lesarten zu Zählweise und Verschiebung
stehen im Kopf der Module.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesRechnungshoefe

/-- **Frage (Kärnten):** Als Bürgermeisterin einer Gemeinde in Kärnten erhalten Sie den vorläufigen Bericht am 2. März 2026. Können Sie am
27. April 2026 noch eine Stellungnahme abgeben? **Antwort:** Ja, bis zum 27. April 2026 ist die Stellungnahme rechtzeitig; am 28. April ist es
zu spät (§ 15 Abs 3 K-LRHG, acht Wochen). -/
theorem frage_krnt_stellungnahme :
    AustrianLawLean.KrntLRH.Pruefung.stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ false = .ja ∧
      AustrianLawLean.KrntLRH.Pruefung.stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ false = .nein := by
  decide +kernel

/-- **Frage (Oberösterreich):** Ihre Gemeinde mit weniger als 10 000 Einwohnern erhält den vorläufigen Prüfbericht am 2. Februar 2026. Bis wann kann sie
in Oberösterreich eine Stellungnahme abgeben? **Antwort:** Drei Monate lang: Bis Samstag, 2. Mai 2026, ist sie jedenfalls
rechtzeitig (§ 6 Abs 5 Oö. Landesrechnungshofgesetz 2013). Ob der Montag, 4. Mai 2026, noch zählt, ist offen; ab 5. Mai ist es zu spät,
wenn kein anderes Gesetz eine längere Frist bestimmt. -/
theorem frage_ooe_stellungnahme :
    AustrianLawLean.OoeLRH.Pruefung.stellungnahmeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 5, 2⟩ true .ja = .ja ∧
      AustrianLawLean.OoeLRH.Pruefung.stellungnahmeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 5, 4⟩ true .ja = .offen ∧
      AustrianLawLean.OoeLRH.Pruefung.stellungnahmeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 5, 5⟩ true .ja = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.LandesRechnungshoefe
