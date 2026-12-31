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

/-- **Frage (Kärnten):** Der Leiter des Kärntner Landesrechnungshofs ist am 15. Juni 1961 geboren. Endet sein Amt mit dem 31. Dezember 2026,
weil er 65 wird? **Antwort:** Ja, mit Ablauf des 31. Dezember 2026 endet es wegen des Alters. An diesem Tag selbst hat die Altersgrenze es
noch nicht beendet (§ 3 Abs 6 lit a K-LRHG). -/
theorem frage_krnt_altersende :
    AustrianLawLean.KrntLRH.Pruefung.amtNachAlterBeendet ⟨1961, 6, 15⟩ ⟨2026, 12, 31⟩ = .nein ∧
      AustrianLawLean.KrntLRH.Pruefung.amtNachAlterBeendet ⟨1961, 6, 15⟩ ⟨2027, 1, 1⟩ = .ja := by
  decide +kernel

/-- **Frage (Kärnten):** Als Bürgermeisterin einer Gemeinde in Kärnten erhalten Sie den vorläufigen Bericht am 2. März 2026. Können Sie am
27. April 2026 noch eine Stellungnahme abgeben? **Antwort:** Ja, bis zum 27. April 2026 ist die Stellungnahme rechtzeitig; am 28. April ist es
zu spät (§ 15 Abs 3 K-LRHG, acht Wochen). -/
theorem frage_krnt_stellungnahme :
    AustrianLawLean.KrntLRH.Pruefung.stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 27⟩ = .ja ∧
      AustrianLawLean.KrntLRH.Pruefung.stellungnahmeRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 4, 28⟩ = .nein := by
  decide +kernel

/-- **Frage (Kärnten):** Angenommen, der letztgültige Landesvoranschlag hat 2 Milliarden Euro Auszahlungen. Ist ein Vorhaben des Landes in
Kärnten mit Gesamtkosten von 5 Millionen Euro von außergewöhnlicher finanzieller Bedeutung? **Antwort:** Ja. Die Schwelle von
2 Promille (4 Millionen Euro) wird überschritten (§ 10 Abs 3 K-LRHG); ob weitere Merkmale des § 10 Abs 2 und 4 zutreffen, ist damit nicht gesagt. Bei genau 4 Millionen Euro ist es offen, weil der Text dort nichts sagt. -/
theorem frage_krnt_grossvorhaben :
    AustrianLawLean.KrntLRH.Pruefung.ausserordentlicheBedeutung 500000000 200000000000 2026 = .ja ∧
      AustrianLawLean.KrntLRH.Pruefung.ausserordentlicheBedeutung 400000000 200000000000 2026 = .offen := by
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

/-- **Frage (Oberösterreich):** Ein Landtagsklub in Oberösterreich mit weniger als einem Viertel der Abgeordneten hat am 15. Jänner 2026 ein Verlangen auf eine Sonderprüfung gestellt, der
Landesrechnungshof hat noch keinen Bericht vorgelegt. Darf der Klub am 14. Juli 2026 einen weiteren Prüfauftrag stellen? **Antwort:** Nein.
Am 15. Juli 2026 ist es offen, ab 16. Juli 2026 steht die Sperre nicht mehr entgegen (§ 4 Abs 8 Oö. Landesrechnungshofgesetz 2013). -/
theorem frage_ooe_klub :
    AustrianLawLean.OoeLRH.Pruefung.klubAuftragNichtEntgegen ⟨2026, 1, 15⟩ ⟨2026, 7, 14⟩ false = .nein ∧
      AustrianLawLean.OoeLRH.Pruefung.klubAuftragNichtEntgegen ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ false = .offen ∧
      AustrianLawLean.OoeLRH.Pruefung.klubAuftragNichtEntgegen ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false = .ja := by
  decide +kernel

/-- **Frage (Oberösterreich):** Der Direktor des Oberösterreichischen Landesrechnungshofs ist am 1. April 2026 angetreten. Läuft seine
Amtsperiode am 31. März 2032 noch? **Antwort:** Ja, am 31. März 2032 läuft die Periode von sechs Jahren noch; am 1. April 2032 ist es offen
(Zählweise), danach ist sie abgelaufen (§ 11 Abs 4 Oö. Landesrechnungshofgesetz 2013). -/
theorem frage_ooe_direktor :
    AustrianLawLean.OoeLRH.Pruefung.direktorAmtsperiodeLaeuft ⟨2026, 4, 1⟩ ⟨2032, 3, 31⟩ = .ja ∧
      AustrianLawLean.OoeLRH.Pruefung.direktorAmtsperiodeLaeuft ⟨2026, 4, 1⟩ ⟨2032, 4, 1⟩ = .offen ∧
      AustrianLawLean.OoeLRH.Pruefung.direktorAmtsperiodeLaeuft ⟨2026, 4, 1⟩ ⟨2032, 4, 2⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.LandesRechnungshoefe
