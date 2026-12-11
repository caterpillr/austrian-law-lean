import AustrianLawLean.IFG.Pflicht
import AustrianLawLean.IFG.Geheimhaltung
import AustrianLawLean.IFG.Zugang
import AustrianLawLean.IFG.Verfahren

/-!
# Fragen: Informationsfreiheit

Beispielfragen an die Module von AP 68 (Informationsfreiheitsgesetz). Die Antworten gelten im Modell
(siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Informationsfreiheit

/-! ## Informationsfreiheit: Veröffentlichung -/

open AVG.Fristen IFG.Pflicht in
/-- **Frage:** Meine Gemeinde hat 4 200 Einwohner und hat im Oktober 2026 einen Bauvertrag über 150 000 Euro
    abgeschlossen. Muss sie ihn ins Internet stellen? **Antwort:** Nein, Gemeinden mit weniger als
    5 000 Einwohnern sind nicht zur Veröffentlichung verpflichtet; sie dürfen es aber (§ 4 Abs 1 Satz 2 IFG). -/
theorem frage_kleine_gemeinde_vertrag :
    pflicht (.verwaltung (some 4200))
      { entstehung := tagNr 2026 10 1, vertragswertCent := some 15000000 } = .freiwillig := by
  decide

open AVG.Fristen IFG.Pflicht in
/-- **Frage:** Die Stadt mit 12 000 Einwohnern hat am 1. Oktober 2026 einen Vertrag über 120 000 Euro
    geschlossen. Muss sie ihn von sich aus veröffentlichen? **Antwort:** Ja, Verträge ab 100 000 Euro sind
    jedenfalls von allgemeinem Interesse (§ 2 Abs 2 IFG) und nach dem 1. September 2025 entstanden
    (§ 20 Abs 3 IFG), sofern kein Geheimhaltungsgrund besteht und ein allgemeines Interesse (noch) angenommen werden kann (§ 4 Abs 1 IFG).
    **Wertungsannahme:** `interesseAngenommen := Wertung.ja`; ohne diese Entscheidung bleibt das Modell offen
    (`Pflicht.offenInteresse`). -/
theorem frage_stadt_vertrag :
    pflicht (.verwaltung (some 12000))
      { entstehung := tagNr 2026 10 1, vertragswertCent := some 12000000, interesseAngenommen := .ja } = .pflicht := by
  decide

/-! ## Informationsfreiheit: Antrag und Frist -/

open AVG.Fristen IFG.Verfahren in
/-- **Frage:** Ich beantrage am Freitag, 4. Dezember 2026, bei der Gemeinde Zugang zu einer Information.
    Bis wann muss sie antworten? **Antwort:** Bis Montag, 4. Jänner 2027: Die vier Wochen enden am
    Freitag, 1. Jänner 2027, Neujahr, und die Frist läuft dann bis zum nächsten Werktag (§ 8 Abs 1 IFG
    mit § 33 Abs 2 AVG). -/
theorem frage_frist_gemeinde :
    zugangsfristEnde kalender2026 (tagNr 2026 12 4) = tagNr 2027 1 4 := by
  decide

open IFG.Zugang in
/-- **Frage:** Darf ich einen Antrag auf Information bei der Gemeinde auch telefonisch stellen? **Antwort:**
    Ja, der Zugang kann schriftlich, mündlich oder telefonisch beantragt werden (§ 7 Abs 1 IFG); bei
    unklarem Antrag kann nur die schriftliche Ausführung aufgetragen werden (§ 7 Abs 2). -/
theorem frage_telefonisch_gemeinde :
    entscheide (.verwaltung (some 4200)) { schriftlich := false } = .voll := by
  decide

open IFG.Zugang IFG.Pflicht in
/-- **Frage:** Darf ich bei einer GmbH der Stadt (unter der Kontrolle des Rechnungshofes, 100 vH
    Beteiligung) telefonisch eine Information verlangen? **Antwort:** Nein, bei privaten Informationspflichtigen
    ist der Antrag schriftlich einzubringen, als Antrag nach dem IFG zu bezeichnen und die Identität
    glaubhaft zu machen (§ 13 Abs 4 IFG). -/
theorem frage_telefonisch_gmbh :
    entscheide (.privat { stiftungFondsAnstalt := false, rechnungshofKontrolle := true, beteiligungVH := 100 })
      { schriftlich := false } = .formmangelPrivat := by
  decide

/-! ## Informationsfreiheit: Rechtsschutz und Kosten -/

open AVG.Fristen IFG.Verfahren in
/-- **Frage:** Ich habe am 8. Jänner 2027 schriftlich einen Bescheid verlangt, weil die Gemeinde mir den
    Zugang verweigert hat. Kann ich am 8. März 2027 Säumnisbeschwerde erheben? **Antwort:** Nein, der Bescheid
    ist binnen zwei Monaten zu erlassen (bis Montag, 8. März 2027); erst ab 9. März ist die
    Säumnisbeschwerde erhebbar (§ 11 Abs 1 und 2 IFG, § 8 VwGVG). -/
theorem frage_saeumnis_8_maerz :
    saeumnisbeschwerdeErhebbar kalender2026
      { eingelangt := ⟨2027, 1, 8⟩, schriftlich := true, nichtGewaehrt := true } false (tagNr 2027 3 8)
      = false := by
  decide

end AustrianLawLean.Fragen.Informationsfreiheit
