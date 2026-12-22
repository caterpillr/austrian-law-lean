import AustrianLawLean.BVG.RechnungshofPruefung
import AustrianLawLean.BVG.RechnungshofPruefungAllaussagen

/-!
# Fragen: Prüfzuständigkeit des Rechnungshofes

Beispielfragen an die Module `BVG/RechnungshofPruefung.lean` und `BVG/RechnungshofPruefungAllaussagen.lean`. Die Antworten gelten im
Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.RechnungshofPruefung

/-! ## Rechnungshof: Gemeinden, Unternehmungen, Landtagsverlangen -/

open BVG.RechnungshofPruefung in
/-- **Frage:** Meine Gemeinde hat 9 999 Einwohner. Prüft der Rechnungshof ihre Gebarung von sich aus, so wie bei einer Gemeinde mit 10 000 Einwohnern?
    **Antwort:** Nein. Der unmittelbare Zugang besteht erst ab 10 000 Einwohnern (Art 127a Abs 1 B-VG); darunter kommt für eine Gemeinde mit weniger Einwohnern der Weg über das begründete
    Ersuchen der Landesregierung oder den Beschluss des Landtages in Betracht (Abs 7 und 8; er hängt an einer auffälligen Entwicklung bei Schulden
    oder Haftungen und höchstens zwei Ersuchen im Jahr). Die Grenze gilt im Modell für jede Einwohnerzahl (`gemeinde_zugang_gdw`). Annahme: Es geht um die Gebarung der Gemeinde selbst. -/
theorem frage_gemeinde_9999 :
    gemeindeZugang 9999 = .nurAufErsuchenOderBeschluss ∧ gemeindeZugang 10000 = .unmittelbar := by
  decide

open BVG.RechnungshofPruefung in
/-- **Frage:** Ein Land hält 49,99 Prozent an einer GmbH, betreibt sie nicht selbst, und ob es sie tatsächlich beherrscht, ist ungeklärt. Darf der
    Rechnungshof sie prüfen?
    **Antwort:** Offen. Unter 50 vH und ohne Betreiben entscheidet allein die tatsächliche Beherrschung (Art 127 Abs 3 Satz 2 B-VG, sinngemäß nach
    Art 126b Abs 2); ist sie ungeklärt, bleibt die Prüfbarkeit offen. Mit genau 50 vH wäre es ein Ja, auch bei offener Beherrschung (zweiter Teil des Lean-Satzes). Annahmen: Das Land ist der einzige
    Rechtsträger, und die Beteiligung bezieht sich auf das Stamm-, Grund- oder Eigenkapital. -/
theorem frage_gmbh_49_99 :
    unternehmungPruefbar ⟨4999, false, .offen⟩ = .offen ∧ unternehmungPruefbar ⟨5000, false, .offen⟩ = .ja := by
  decide

open BVG.RechnungshofPruefung in
/-- **Frage:** Ein Landtag hat 37 Mitglieder. Darf die Landesverfassung vorsehen, dass 13 Abgeordnete einen besonderen Akt der Gebarungsüberprüfung
    verlangen können?
    **Antwort:** Nein. Die Anzahl darf ein Drittel der Mitglieder nicht übersteigen (Art 127 Abs 7 Satz 1 B-VG); ein Drittel von 37 sind 12,33, also
    sind höchstens 12 zulässig (`verlangen_anzahl_gdw`: genau die Anzahlen bis `mitglieder / 3`). -/
theorem frage_landtag_37 :
    verlangenAnzahlZulaessig 37 12 = true ∧ verlangenAnzahlZulaessig 37 13 = false := by
  decide

end AustrianLawLean.Fragen.RechnungshofPruefung
