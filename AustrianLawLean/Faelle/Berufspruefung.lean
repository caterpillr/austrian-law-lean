import AustrianLawLean.NotPG.Pruefung
import AustrianLawLean.ABAG.Anrechnung

/-!
# Fall: Vom Notariat zur Rechtsanwaltschaft

Eine Person (Person A, frei erfunden) hat die Zulassung zur Gerichtspraxis 2024 (mit allen Voraussetzungen) beantragt, ist seit 2025 Notariatskandidat und prüft zwei
Wege: die Notariatsprüfung fertig ablegen oder danach die Rechtsanwaltsprüfung anrechnen lassen.
Normen: § 2 NPG, § 10 ABAG, § 2 und § 29 Abs 3 RAPG. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Faelle.Berufspruefung

open AustrianLawLean.Grundlagen

/-- 18 Monate als Notariatskandidat: die erste Teilprüfung ist möglich, die zweite noch nicht. -/
theorem erster_schritt :
    NotPG.Pruefung.ersteTeilErfuellt ⟨true, true, 18, false, 0⟩ = true ∧
      NotPG.Pruefung.zweiteTeilErfuellt ⟨2027, 2, 1⟩ ⟨true, true, 18, false, 0⟩ = some false := by decide

/-- Person A besteht beide Teile und hat die Rechtsanwaltsprüfung nie versucht: auf Verlangen nur eine mündliche Ergänzungsprüfung. -/
theorem weg_ueber_anrechnung : ABAG.Anrechnung.anrechnung true true false false = .muendlicheErgaenzung := by decide

/-- Ohne Verlangen im Antrag bleibt es bei der vollen Rechtsanwaltsprüfung: wegen des Antrags auf Gerichtspraxis von 2024 braucht Person A
    dann sieben Monate bei Gericht. -/
theorem weg_ohne_anrechnung :
    ABAG.Anrechnung.anrechnung true false false false = .keine ∧
      RAPG.Pruefung.gerichtMindestMonate ⟨2028, 1, 1⟩ (some ⟨⟨2024, 1, 1⟩, true⟩) = some 7 := by decide

end AustrianLawLean.Faelle.Berufspruefung
