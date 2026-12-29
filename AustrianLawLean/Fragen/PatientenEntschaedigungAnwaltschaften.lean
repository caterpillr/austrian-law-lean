import AustrianLawLean.NOePPAG.Entschaedigung
import AustrianLawLean.VlbgPKSG.Entschaedigung
import AustrianLawLean.BgldPatAnwG.Entschaedigung

/-!
# Fragen: Patientenentschädigung in Niederösterreich, Vorarlberg und im Burgenland

Beispielfragen an die Module zu den Anwaltschafts- und Patientenentschädigungsgesetzen dreier Länder. Die Antworten gelten im Modell
und für den Stand der Texte vom 29. Dezember 2026 (geltende Fassungen, Stichtage wie in den Modulköpfen). Die Burgenländische Antwort
setzt die Kundmachung der Novelle am 30. Juli 2025 voraus.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.PatientenEntschaedigungAnwaltschaften

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage (Niederösterreich):** Die außergerichtliche Abklärung der Patientenanwaltschaft ist am 10. März 2025 abgeschlossen. Können
Sie den Antrag am 10. März 2026 beim NÖ Patienten-Entschädigungsfonds stellen, wenn es kein späteres Gerichtsverfahren gab?
**Antwort:** Ja. Der Antrag ist innerhalb eines Jahres nach dem Abschluss zu stellen; am 11. März 2026 wäre er zu spät (§ 11 Abs 3). -/
theorem frage_noe_antragsfrist :
    NOePPAG.Entschaedigung.antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧
      NOePPAG.Entschaedigung.antragsfrist ⟨2026, 12, 29⟩ ⟨2025, 3, 10⟩ ⟨2026, 3, 11⟩ = .nein := by
  decide +kernel

/-- **Frage (Niederösterreich):** Während Ihr Schadenersatzprozess wegen desselben Schadens läuft, wollen Sie zusätzlich eine
Entschädigung aus dem NÖ Fonds beantragen. Ist das möglich?
**Antwort:** Nein. Während eines anhängigen zivilgerichtlichen Verfahrens ist die Befassung des Fonds ausgeschlossen (§ 11 Abs 2). -/
theorem frage_noe_zivilverfahren :
    NOePPAG.Entschaedigung.befassungMoeglich ⟨2026, 12, 29⟩ ⟨2024, 5, 1⟩ true true false
      .ja .ja .nein .nein = .nein := by
  decide +kernel

/-- **Frage (Niederösterreich):** Der Fonds soll Ihnen 35 000 Euro zuerkennen. Ein Härtefall liegt nicht vor. Ist das zulässig?
**Antwort:** Nein. Die Obergrenze von 30 000 Euro gilt; nur bei einem besonders gelagerten sozialen Härtefall darf sie überschritten
werden (§ 11 Abs 3). -/
theorem frage_noe_hoechstbetrag :
    NOePPAG.Entschaedigung.hoechstbetragSteht ⟨2026, 12, 29⟩ 3500000 .nein = .nein := by
  decide +kernel

/-- **Frage (Vorarlberg):** Sie wurden 2018 in einem öffentlichen Krankenhaus in Vorarlberg geschädigt. Der Rechtsträger haftet nicht eindeutig, und es läuft kein Gerichtsverfahren.
Muss die Patientenanwaltschaft Ihnen eine Entschädigung zahlen?
**Antwort:** Nein, es besteht kein Rechtsanspruch. Die Voraussetzungen des § 5a Abs 1 sind aber erfüllt: Die Anwaltschaft kann eine
Entschädigung zuerkennen, nach Billigkeit im Rahmen der Mittel (§ 5a Abs 1 und 2 und 3). -/
theorem frage_vlbg_voraussetzung :
    VlbgPKSG.Entschaedigung.voraussetzung ⟨2026, 12, 29⟩ ⟨2018, 3, 15⟩ true .ja .nein .nein = .ja := by
  decide +kernel

/-- **Frage (Vorarlberg):** Die Vorarlberger Patientenanwaltschaft möchte Ihnen 8 000 Euro zuerkennen. Die Schiedskommission hat keinen Lösungsvorschlag
erstattet. Ist das möglich?
**Antwort:** Nein. Über 5 000 Euro hinaus darf eine Entschädigung nur mit einem Lösungsvorschlag der Schiedskommission zugesprochen
werden (§ 5a Abs 2). Bei mehr als 45 000 Euro ist es in keinem Fall möglich. -/
theorem frage_vlbg_grenze :
    VlbgPKSG.Entschaedigung.hoechstgrenze ⟨2026, 12, 29⟩ 800000 .nein = .nein ∧
      VlbgPKSG.Entschaedigung.hoechstgrenze ⟨2026, 12, 29⟩ 5000000 .ja = .nein := by
  decide +kernel

/-- **Frage (Vorarlberg):** Sie haben in Vorarlberg eine Entschädigung von 40 000 Euro erhalten, und das Gericht spricht Ihnen später für
denselben Schadensfall 10 000 Euro zu. Müssen Sie die ganzen 40 000 Euro zurückzahlen?
**Antwort:** Nein. Zurückzuzahlen ist höchstens der erhaltene Schadenersatz, hier 10 000 Euro (§ 5a Abs 5). -/
theorem frage_vlbg_rueckzahlung :
    VlbgPKSG.Entschaedigung.rueckzahlungCent 4000000 1000000 = 1000000 := by
  decide +kernel

/-- **Frage (Burgenland):** Heute soll im Burgenland über Ihren Antrag auf 30 000 Euro Patientenentschädigung entschieden werden. Es gibt
keinen Härtefall. Ist das möglich?
**Antwort:** Nein. Die Höchstgrenze von 25 000 Euro gilt; nur bei einem besonders gelagerten Härtefall darf sie überschritten werden
(§ 6g Abs 2 in der Fassung der am 30. Juli 2025 kundgemachten Novelle LGBl. Nr. 61/2025). Entscheidungen nach dem früheren § 22
Bgld. Gesundheitswesengesetz 2017, die vor 2024 erledigt wurden, bleiben wirksam (§ 10 Abs 3). -/
theorem frage_bgld_hoechstbetrag :
    BgldPatAnwG.Entschaedigung.hoechstbetragSteht ⟨2026, 12, 29⟩ (some ⟨2025, 7, 30⟩) 3000000 .nein = .nein := by
  decide +kernel

/-- **Frage (Burgenland):** Sie haben im Burgenland eine Patientenentschädigung von 20 000 Euro erhalten, und das Gericht spricht Ihnen
später für denselben Schadensfall 5 000 Euro zu. Müssen Sie die ganzen 20 000 Euro zurückzahlen?
**Antwort:** Nein. Zurückzuzahlen sind höchstens 5 000 Euro; auf die Rückzahlung kann auch verzichtet werden (§ 6i Abs 1 und 2). -/
theorem frage_bgld_rueckzahlung :
    BgldPatAnwG.Entschaedigung.rueckzahlungCent 2000000 500000 = 500000 := by
  decide +kernel

end AustrianLawLean.Fragen.PatientenEntschaedigungAnwaltschaften
