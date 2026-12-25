import AustrianLawLean.KtnPFG.Raten
import AustrianLawLean.KtnPFG.Wahlwerbung
import AustrianLawLean.SbgPFG.Verwendung
import AustrianLawLean.SbgPFG.Fraktionen
import AustrianLawLean.VbgPFG.Wahl
import AustrianLawLean.VbgPFG.Sanktionen

/-!
# Fragen: Landesparteienförderung, Wahlwerbung, Rückzahlung und Fraktionen

Beispielfragen an die Module `KtnPFG`, `SbgPFG` und `VbgPFG`. Die Antworten gelten im Modell (siehe die Dateiköpfe), mit den
Eingaben, die die Fragen selbst nennen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesParteienfoerderungAusbau

open AustrianLawLean.Grundlagen

open AustrianLawLean.KtnPFG.Wahlwerbung in
/-- **Frage:** Eine Kärntner Landtagspartei gab für die Landtagswahl 2023 insgesamt 500 001 Euro für Wahlwerbung aus, ohne
    Werbung für einzelne Personen. Blieb sie in der erlaubten Höhe?
    **Antwort:** Nein. Die Obergrenze lag damals in Kärnten bei 500 000 Euro. -/
theorem ktn_500001_ueber :
    eingehalten ⟨2023, 1, 1⟩ 1000 1000 ⟨[50000100], []⟩ = some false := by
  decide +kernel

open AustrianLawLean.KtnPFG.Wahlwerbung in
/-- **Frage:** Eine Kärntner Partei gibt für Wahlwerbung mehr aus als erlaubt, legt ihren Bericht aber rechtzeitig vor.
    Kann sie trotzdem ein Jahr lang die Förderung verlieren?
    **Antwort:** Ja, so hat es der Verfassungsgerichtshof zu einer früheren Fassung des Gesetzes gesehen. Der Wortlaut
    selbst nennt nur eine Pflicht und nicht diesen Verlust. -/
theorem ktn_verlust_trotz_bericht : antragsrechtVerloren true .ja = .ja := by
  decide

open AustrianLawLean.KtnPFG.Raten in
/-- **Frage:** Eine Partei scheidet bei der Wahl am 5. März 2023 aus dem Kärntner Landtag aus. Bekommt sie noch die am 1.
    Jänner 2023 fällige Vierteljahreszahlung?
    **Antwort:** Ja, berechnet nach ihren bisherigen Abgeordneten. Zahlungen, die erst nach der Wahl fällig werden,
    bekommt sie nicht mehr. -/
theorem ktn_ausscheiden_rate_davor :
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, true, false, 2, 0⟩ ⟨2023, 1, 1⟩ = some 2 ∧
    mitgliederFuerRate ⟨⟨2023, 3, 5⟩, true, false, 2, 0⟩ ⟨2023, 4, 1⟩ = some 0 := by
  decide +kernel

open AustrianLawLean.SbgPFG.Verwendung in
/-- **Frage:** Jemand spendet einer Salzburger Landtagspartei in einem Jahr 2 000 Euro. Kommt die Spende auf die
    Spendenliste der Partei?
    **Antwort:** Ja. Spenden einer Person mit einer Jahressumme zwischen 500 und 3 500 Euro gehören in Salzburg auf diese
    Liste. -/
theorem sbg_spende_2000 : spendenlistePflicht ⟨2026, 1, 1⟩ 200000 = some .ja := by
  decide +kernel

open AustrianLawLean.SbgPFG.Verwendung in
/-- **Frage:** Jemand spendet einer Salzburger Landtagspartei in einem Jahr genau 500 Euro. Muss die Spende auf die
    Spendenliste?
    **Antwort:** Das ist offen. Das Salzburger Gesetz spricht von Spenden zwischen 500 und 3 500 Euro und sagt nicht, ob
    die Grenzbeträge dazugehören. -/
theorem sbg_spende_500_offen : spendenlistePflicht ⟨2026, 1, 1⟩ 50000 = some .offen := by
  decide +kernel

open AustrianLawLean.SbgPFG.Fraktionen in
/-- **Frage:** Ein Klub im Salzburger Landtag hat sechs Mitglieder, eines davon ist nur nachträglich in den Klub
    aufgenommen. Bekommt er 2026 monatlich 12 769 Euro?
    **Antwort:** Nach dem Betrag im Gesetz ja, nämlich fünfmal 2 553,80 Euro, weil das aufgenommene Mitglied nicht zählt.
    Ob frühere Anpassungen an die Teuerung dazukommen, sagt der Text nicht ausdrücklich. -/
theorem sbg_klub_sechs : monatsbetragCent 2026 gesetzestextBetragCent 6 1 = some 1276900 := by
  decide

open AustrianLawLean.VbgPFG.Wahl in
/-- **Frage:** Eine Fraktion mit zwei Abgeordneten im Vorarlberger Landtag sitzt nicht in der Landesregierung. Bekommt sie
    370 Prozent des Grundbetrags, nach dem die Fraktionsförderung berechnet wird?
    **Antwort:** Nein, sie bekommt 54 Prozent, also 27 Prozent je Mitglied. Die 370 Prozent gibt es erst ab drei
    Mitgliedern. -/
theorem vbg_zwei_mitglieder_54 : prozent 2 false = some 54 ∧ prozent 3 false = some 370 := by
  decide

open AustrianLawLean.VbgPFG.Sanktionen in
/-- **Frage:** Eine Vorarlberger Partei führt Mitgliedsbeiträge von 4 340 Euro im Bericht für 2023 nicht gesondert an,
    erwähnt sie aber an anderer Stelle. Muss sie 13 020 Euro zurückzahlen?
    **Antwort:** Ja, nämlich das Dreifache. Das Landesverwaltungsgericht Vorarlberg hat entschieden, dass es dabei keinen
    Spielraum gibt. -/
theorem vbg_mitgliedsbeitraege_13020 :
    rueckzahlung ⟨2023, 12, 31⟩ (.nichtAusgewiesen 434000) = some 1302000 := by
  decide +kernel

end AustrianLawLean.Fragen.LandesParteienfoerderungAusbau
