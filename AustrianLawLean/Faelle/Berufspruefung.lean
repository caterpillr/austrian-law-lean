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

/-- Ohne Verlangen im Antrag wird nichts angerechnet. Für die volle Rechtsanwaltsprüfung gilt dann § 2 RAPG: wegen des Antrags auf
    Gerichtspraxis von 2024 sieben Monate bei Gericht, dazu zwei Jahre bei einem Rechtsanwalt und insgesamt drei Jahre (Zeiten als
    Notariatskandidat sind nicht die Zeit beim Rechtsanwalt). Auf dem Anrechnungsweg wird das Ausmaß der praktischen Verwendung nach
    § 11 Abs 1 ABAG nicht verlangt (nicht modelliert). Angenommen ist ein Studienbeginn nach dem 31. 8. 2009. -/
theorem weg_ohne_anrechnung :
    ABAG.Anrechnung.anrechnung true false false false = .keine ∧
      RAPG.Pruefung.gerichtMindestMonate ⟨2028, 1, 1⟩ (some ⟨⟨2024, 1, 1⟩, true⟩) = some 7 := by decide

end AustrianLawLean.Faelle.Berufspruefung
