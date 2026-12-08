import AustrianLawLean.GemeindeAbg.Hundeabgabe
import AustrianLawLean.GemeindeAbg.Parkabgabe
import AustrianLawLean.GemeindeAbg.Gebrauchsabgabe
import AustrianLawLean.GemeindeAbg.Vergnuegungssteuer

/-!
# Fragen: Gemeindeabgaben I (Hundeabgabe, Parkabgabe, Gebrauchsabgabe, Vergnügungssteuer)

Beispielfragen an die Module von AP 126. Die Antworten gelten im Modell (siehe Dateikopf der Module): Der Satz der Gemeinde ist Eingabe, das Landesgesetz gibt den Rahmen. Wo kein Landesgesetz gefunden wurde, steht „nicht gefunden“, nicht „gibt es nicht“.
Stand 7.12.2026, Fassung ab 1.1.2027 des Wiener Gebrauchsabgabegesetzes. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Gemeindeabgaben1

/-! ## Die Hundeabgabe für den ersten Hund in der Steiermark -/

open GemeindeAbg.Hundeabgabe in
/-- **Frage:** Meine Gemeinde in der Steiermark will für meinen ersten Hund (ein Familienhund) 120 Euro Hundeabgabe im Jahr. Ist das zulässig?
    **Antwort:** Nein: Nach dem Steiermärkischen Hundeabgabegesetz 2013 muss der Satz für den ersten Hund zwischen 60 und 100 Euro liegen, 120 Euro sind unzulässig. 100 Euro wären gerade noch zulässig, 59,99 Euro nicht. Die Befreiungen und die Ermäßigung mit Begleithundeprüfung wurden hier nicht angewendet. Ob das Land die Gemeinden unter die Ermächtigung „ohne Rücksicht auf ihre Höhe“ des § 17 Abs 3 Z 2 FAG 2024 drücken darf, ist nicht geklärt; das Modell wendet die Landesgrenzen an. -/
theorem frage_hund_stmk :
    abgabe .steiermark familienhund 0 12000 = .satzUnzulaessig ∧ abgabe .steiermark familienhund 0 10000 = .betrag 10000 ∧
    abgabe .steiermark familienhund 0 5999 = .satzUnzulaessig := by
  decide

/-! ## Gibt es eine Höchstgrenze für Parkgebühren? -/

open GemeindeAbg.Parkabgabe in
/-- **Frage:** Hat das Land Salzburg die Parkgebühr in einer Kurzparkzone nach oben begrenzt?
    **Antwort:** Nein: Im gelesenen Wortlaut gibt es für die Kurzparkzone keine Höchstgrenze (die Gemeinde setzt den Tarif durch Verordnung fest). Außerhalb der Kurzparkzone, auf gebührenpflichtigen Parkplätzen, ist der Satz in Salzburg mit 70 Cent je halbe Stunde begrenzt: 71 Cent wären unzulässig. -/
theorem frage_parkgebuehr_salzburg :
    (rahmen .salzburg 2027 .kurzparkzone).map (·.max) = some none ∧
    abgabe .salzburg 2027 .ausserhalb pkw 70 30 = .betrag 70 ∧ abgabe .salzburg 2027 .ausserhalb pkw 71 30 = .satzUnzulaessig := by
  decide

/-! ## Der Schanigarten in Wien ab 2027 -/

open GemeindeAbg.Gebrauchsabgabe in
/-- **Frage:** Wird die Gebrauchsabgabe für einen Schanigarten in Wien (Zone 1, 20 m², acht Monate) im Jahr 2027 höher sein als nach der Fassung des Gesetzes vom 7. Dezember 2026?
    **Antwort:** Ja: Tarif D Post 2 steigt am 1. Jänner 2027 von 24,50 auf 25,70 Euro je begonnenen m² und Monat in der Zone 1 (Valorisierung nach § 17b); das sind 3 920 Euro nach der Fassung vom 7. 12. 2026 und 4 112 Euro ab 1. 1. 2027. Die Zone nach Anlage II ist hier angenommen. -/
theorem frage_schanigarten_wien :
    wienBetrag .dez2026 .z1 .schanigarten 20 8 = .betrag 392000 ∧ wienBetrag .ab2027 .z1 .schanigarten 20 8 = .betrag 411200 := by
  decide

/-! ## Die Lampe am Haus in Wien (Anlage I, Issue 118) -/

open GemeindeAbg.Gebrauchsabgabe in
/-- **Frage:** Steht im Wiener Gebrauchsabgabegesetz, dass für eine Lampe, die in den öffentlichen Luftraum ragt, null Euro Gebrauchsabgabe anfallen?
    **Antwort:** Nein: Die Lampe steht seit LGBl. Nr. 3/2026 in Anlage I Z 22 (bisher Tarif B Post 20), für Anlage I enthält der Tarif keine Tarifpost. Das Modell sagt deshalb weder „null Euro“ noch einen Betrag (`keinTarifpost`); für bestehende Erlaubnisse ist die Abgabepflicht ab 1. Jänner 2026 von Gesetzes wegen entfallen. Ob für neue Nutzungen eine Abgabe entsteht, folgt aus dem Wortlaut nicht ausdrücklich. -/
theorem frage_lampe_wien :
    wienBetrag .dez2026 .z1 .lampe 1 12 = .keinTarifpost 22 ∧ wienBetrag .dez2026 .z1 .lampe 1 12 ≠ .betrag 0 := by
  decide

/-! ## Die Karte um 10 Euro in Salzburg und in Kärnten -/

open GemeindeAbg.Vergnuegungssteuer in
/-- **Frage:** Ist die Vergnügungssteuer bei einem Satz von 25 Hundertteilen für eine Karte um 10 Euro (ohne Umsatzsteuer, mit der Abgabe) in Salzburg gleich hoch wie in Kärnten?
    **Antwort:** Nein: Salzburg bemisst vom Preis einschließlich der Abgabe, Kärnten ohne die Abgabe. Die Abgabe beträgt in Salzburg 2,50 Euro, in Kärnten 2 Euro. Das Höchstausmaß von 25 Hundertteilen vom Preis mit Abgabe steht in Spannung zum FAG 2024 (nicht geklärt). -/
theorem frage_karte_salzburg_kaernten :
    abgabeAusKartenpreis .salzburg 1000 25 = 250 ∧ abgabeAusKartenpreis .kaernten 1000 25 = 200 := by
  decide

end AustrianLawLean.Fragen.Gemeindeabgaben1
