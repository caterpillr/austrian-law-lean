import AustrianLawLean.KSVFG.Anspruch
import AustrianLawLean.KSVFG.Zuschuss

/-!
# Fragen: Beitragszuschuss für selbständige Künstlerinnen und Künstler

Beispielfragen an `KSVFG.Anspruch` und `KSVFG.Zuschuss` (Beträge 2026: Geringfügigkeitsgrenze 551,10 Euro, Zuschuss
1 896 Euro nach der Verordnung BGBl. II Nr. 446/2012 in der Fassung BGBl. II Nr. 372/2017). Die Antworten gelten im Modell
(siehe Dateikopf der Module; der Anspruch dem Grunde nach ist vom Fonds mit Bescheid festgestellt, die Verweise auf
„§ 5 Abs. 2 Z 2 ASVG“ sind als Monatsgrenze gelesen), Stand 13. 12. 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Kuenstler

/-! ## Mindesteinkünfte und Obergrenze -/

open KSVFG.Anspruch in
/-- **Frage:** Ich bin Musikerin, nach dem GSVG pflichtversichert, der Fonds hat meinen Anspruch dem Grunde nach festgestellt
    und ich habe den Antrag gestellt. Habe ich 2026 mit Einnahmen von 6 613,20 Euro aus meiner künstlerischen Tätigkeit die
    Mindesteinkünfte erreicht, und mit 6 613,19 Euro?
    **Antwort:** Ja bei 6 613,20 Euro (das Zwölffache von 551,10 Euro), Nein bei 6 613,19 Euro: Dann fehlen die
    Mindesteinkünfte (§ 17 Abs 1 Z 2 K-SVFG), außer die Durchrechnung über drei Jahre oder der Entfall in den ersten fünf
    Jahren hilft. -/
theorem frage_mindest :
    maengel geringfuegigkeit2026 { beispiel with kuenstlerisch := 661320 } = some [] ∧
    maengel geringfuegigkeit2026 { beispiel with kuenstlerisch := 661319 } = some [Mangel.mindesteinkuenfteFehlen] :=
  mindest_genau_ksvfg

open KSVFG.Anspruch in
/-- **Frage:** Ich habe 2026 gesamte Einkünfte von 36 000 Euro und kein Kind. Bekomme ich noch den Zuschuss?
    **Antwort:** Nein: Die gesamten Einkünfte dürfen das 65-fache von 551,10 Euro (35 821,50 Euro) nicht überschreiten
    (§ 17 Abs 1 Z 4 K-SVFG). Mit einem Kind mit Anspruch auf Familienbeihilfe liegt die Grenze um 3 306,60 Euro höher
    (39 128,10 Euro, Abs 6), dann Ja (die übrigen Voraussetzungen vorausgesetzt). -/
theorem frage_obergrenze :
    obergrenzeEingehalten geringfuegigkeit2026 { beispiel with gesamteinkuenfte := 3600000, kinder := 0 } = false ∧
    obergrenzeEingehalten geringfuegigkeit2026 { beispiel with gesamteinkuenfte := 3600000, kinder := 1 } = true :=
  ober_kind_beispiel

open KSVFG.Anspruch in
/-- **Frage:** Ich verdiene als Autorin zusätzlich mit Lesungen und Workshops im selben Kunstbereich viel mehr als
    6 613,20 Euro, aber nichts mit dem Schreiben selbst. Genügt das für die Mindesteinkünfte eines vollen Jahres?
    **Antwort:** Nein, für sich allein nicht: Einnahmen aus selbständigen künstlerischen Nebentätigkeiten zählen nur bis zur
    Hälfte der Untergrenze (3 306,60 Euro, § 17 Abs 5 Z 3 K-SVFG). Durchrechnung über drei Jahre oder der Entfall nach Abs 8
    können die Voraussetzung trotzdem erfüllen. -/
theorem frage_nebentaetigkeit (n : Nat) :
    untergrenzeErreicht geringfuegigkeit2026
      { beispiel with kuenstlerisch := 0, nebentaetigkeit := n } = false :=
  nebentaetigkeit_allein_volljahr _ (by decide) _ rfl rfl rfl rfl

open KSVFG.Anspruch in
/-- **Frage:** Ich arbeite erst seit Juli selbständig künstlerisch, habe damit selbst noch nichts eingenommen und mit Workshops im Kunstbereich
    3 306,60 Euro verdient. Reicht das?
    **Antwort:** Offen: Das Gesetz sagt nicht, ob sich beim unterjährigen Beginn auch der Deckel für Nebentätigkeiten (Hälfte „des Betrages gemäß
    Abs. 1 Z 2“) verkürzt. Zählt der Jahresbetrag, ist die Untergrenze von 3 306,60 Euro erreicht; zählt der anteilige, zählen nur 1 653,30 Euro
    (§ 17 Abs 5 Z 3 und Abs 9 K-SVFG; das Modell rechnet die erste Lesart). -/
theorem frage_nebentaetigkeit_halbjahr :
    untergrenzeErreicht geringfuegigkeit2026
      { beispiel with kuenstlerisch := 0, nebentaetigkeit := 330660, monate := 6 } = true ∧
    min 330660 (untergrenzeMonate geringfuegigkeit2026 6 / 2) < untergrenzeMonate geringfuegigkeit2026 6 :=
  deckel_andere_lesart

/-! ## Höhe und Rückzahlung -/

open KSVFG.Zuschuss in
/-- **Frage:** Mein Zuschuss beträgt 1 896 Euro im Jahr, meine Pensionsversicherungsbeiträge nur 1 500 Euro und keine weiteren
    Beiträge. Bekomme ich die vollen 1 896 Euro?
    **Antwort:** Nein: Der Zuschuss gebührt höchstens in der Höhe der Beiträge (§ 18 Abs 4 K-SVFG), hier 1 500 Euro. Hätte ich
    zusätzlich 600 Euro Krankenversicherung, bekäme ich 1 500 Euro für die Pensionsversicherung und 396 Euro für die
    Krankenversicherung, zusammen die vollen 1 896 Euro. -/
theorem frage_zuschuss_hoehe :
    (verteile jahresbetrag 150000 0 0).summe = 150000 ∧
    verteile jahresbetrag 150000 60000 0 = ⟨150000, 39600, 0⟩ :=
  ⟨verteilung_beispiel_ksvfg.2.1, verteilung_beispiel_ksvfg.1⟩

open KSVFG.Zuschuss in
/-- **Frage:** Ich habe 2026 neun Monate künstlerisch gearbeitet und für drei volle Kalendermonate das Ruhen gemeldet.
    Bekomme ich für das ganze Jahr den vollen Zuschuss von 1 896 Euro?
    **Antwort:** Nein: Für volle Kalendermonate des Ruhens besteht kein Anspruch (§ 22a Abs 6 K-SVFG); im Modell gebühren neun
    Zwölftel, 1 422 Euro (die aliquote Kürzung nach § 18 Abs 3 ist als ein Zwölftel je Monat gelesen). -/
theorem frage_ruhen : betrag 2026 12 3 = some 142200 := ruhen_beispiel.1

open KSVFG.Zuschuss in
/-- **Frage:** Die Obergrenze für 2026 liegt bei 35 821,50 Euro, ich hatte gesamte Einkünfte von 36 321,50 Euro und habe den
    Zuschuss von 1 896 Euro schon erhalten. Muss ich alles zurückzahlen?
    **Antwort:** Nein: Die Rückzahlungsverpflichtung besteht nur in der Höhe des Betrags, in dem die Obergrenze überschritten
    wurde (§ 23 Abs 1 K-SVFG), hier 500 Euro. Wäre ich genau bei 35 821,50 Euro gelegen, müsste ich nichts zurückzahlen. -/
theorem frage_rueckzahlung_ksvfg :
    rueckzahlungObergrenze 2026 jahresbetrag 3632150 (KSVFG.Anspruch.obergrenze KSVFG.Anspruch.geringfuegigkeit2026 0) = some 50000 ∧
    rueckzahlungObergrenze 2026 jahresbetrag 3582150 (KSVFG.Anspruch.obergrenze KSVFG.Anspruch.geringfuegigkeit2026 0) = some 0 :=
  ⟨rueckzahlung_beispiel.1, rueckzahlung_obergrenze_genau.1⟩

end AustrianLawLean.Fragen.Kuenstler
