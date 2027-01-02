import AustrianLawLean.WrPetitionen.Voraussetzungen

/-!
# Fragen: Petitionen in Wien

Beispielfragen an das Modul `WrPetitionen.Voraussetzungen` (Wiener Petitionsgesetz, Art. I §§ 1, 3 und Art. II). Die Antworten gelten
im Modell, mit den dort genannten Lesarten (Kopf des Moduls). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PetitionenWien

open AustrianLawLean.WrPetitionen.Voraussetzungen

/-- **Frage:** Ich bin in Wien mit Hauptwohnsitz gemeldet und habe am 15. 6. 2026 meine Unterschrift unter eine Petition gegeben. Zählt sie,
    wenn ich am 1. 6. 2010 geboren bin?
    **Antwort:** Ja. Beim Einlangen beim Magistrat habe ich das 16. Lebensjahr vollendet und habe den Hauptwohnsitz in Wien (Art. I § 1 Abs 1
    Z 1 Wiener Petitionsgesetz). -/
theorem frage_wrpet_alter :
    unterzeichnerGueltig ⟨2010, 6, 1⟩ ⟨2026, 6, 15⟩ true = .ja := by
  decide

/-- **Frage:** Ich habe in Wien nur einen Nebenwohnsitz. Zählt meine Unterschrift für eine Petition?
    **Antwort:** Nein. Die Unterschrift muss von einer Person mit Hauptwohnsitz in Wien stammen (Art. I § 1 Abs 1 Z 1). -/
theorem frage_wrpet_hauptwohnsitz :
    unterzeichnerGueltig ⟨2000, 1, 1⟩ ⟨2027, 1, 2⟩ false = .nein := by
  decide

/-- **Frage:** Wie viele Unterschriften braucht in Wien eine Petition, damit der Petitionsausschuss sie behandeln muss?
    **Antwort:** Die Pflicht entsteht ab 500 gültigen Unterschriften, und wenn die Angelegenheit eine Verwaltungsangelegenheit der Gemeinde ist
    (Art. I § 1 Abs 1). Mit 499 gilt die Pflicht nicht; der Ausschuss darf aber auch vorher über die Zulässigkeit entscheiden (§ 3 Abs 1). -/
theorem frage_wrpet_quorum :
    petitionAusschussPflicht 499 .ja = .nein ∧ petitionAusschussPflicht 500 .ja = .ja := by
  decide

/-- **Frage:** Wie lange kann man in Wien eine Petition unterstützen?
    **Antwort:** Ein Jahr ab der Veröffentlichung im Internet (Art. I § 1 Abs 5); die Unterschrift muss in diesem Jahr abgegeben sein. Veröffentlicht am 2. 1. 2027: bis 1. 1. 2028 ja;
    am Jahrestag 2. 1. 2028 ist es offen, weil der Text nicht sagt, ob dieser Tag noch zählt; am Montag 3. 1. 2028 ist es offen, weil
    der Jahrestag ein Sonntag ist und eine Verschiebung möglich ist. -/
theorem frage_wrpet_frist :
    unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 1⟩ = .ja ∧
    unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 2⟩ = .offen ∧
    unterstuetzungFrist ⟨2027, 1, 2⟩ ⟨2028, 1, 3⟩ = .offen := by
  decide

end AustrianLawLean.Fragen.PetitionenWien
