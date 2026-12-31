import AustrianLawLean.GSVG.Pflicht
import AustrianLawLean.GSVG.Ausnahmen
import AustrianLawLean.GSVG.BeginnEnde
import AustrianLawLean.GSVG.Freiwillig

/-!
# Fragen: Selbständig und sozialversichert

Beispielfragen an die Module zu den §§ 2 bis 14 GSVG. Die Antworten gelten im Modell (siehe Dateikopf der Module; Lesarten
sind dort ausgewiesen), Stand 31.12.2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GewerblichVersichert

/-! ## Kleines Unternehmen und Ausnahme -/

open GSVG.Ausnahmen in
/-- **Frage:** Ich habe in Österreich ein Einzelunternehmen mit Gewerbeschein, bin 30, mache 2026 40 000 Euro Umsatz und
    5 000 Euro Gewinn und war in den letzten fünf Jahren höchstens zwölf Monate so versichert. Kann ich aus der Kranken-
    und Pensionsversicherung der Selbständigen heraus?
    **Antwort:** Ja, auf Antrag: Als Kleinunternehmerin oder Kleinunternehmer sind Sie ausgenommen, wenn der Umsatz bis
    55 000 Euro und der Gewinn bis 6 613,20 Euro im Jahr bleibt. Stellt sich nachher heraus, dass das nicht stimmt, fällt
    die Ausnahme rückwirkend weg (§ 4 Abs 1 Z 7 GSVG). -/
theorem frage_gsvg_kleinunternehmer :
    kleinunternehmer 55110 ⟨true, true, 4000000, 500000, 0, false, 30, 0⟩ = .ja ∧
    kleinunternehmer 55110 ⟨true, false, 4000000, 500000, 0, false, 30, 0⟩ = .nein ∧
    wegfallImNachhinein 55110 4000000 700000 = .ja := by decide

open GSVG.Ausnahmen in
/-- **Frage:** Mein Gewerbe in Österreich ruht seit 2020, ich melde das erst am 15. September 2026. Ab wann gilt die
    Ausnahme von der Versicherung?
    **Antwort:** Höchstens 18 Monate vor der Meldung, hier ab 15. März 2025, wenn Sie in dieser Zeit keine Leistungen aus
    dem Versicherungszweig bezogen haben. Mit einem Leistungsbezug wirkt sie nicht zurück (§ 4 Abs 1 Z 1 GSVG; so gelesen). -/
theorem frage_gsvg_ruhen :
    ruhenWirktAb ⟨2020, 1, 1⟩ ⟨2026, 9, 15⟩ false = ⟨2025, 3, 15⟩ ∧
    ruhenWirktAb ⟨2020, 1, 1⟩ ⟨2026, 9, 15⟩ true = ⟨2026, 9, 15⟩ := by decide +kernel

/-! ## Anmelden und Weiterversichern -/

open GSVG.BeginnEnde in
/-- **Frage:** Ich arbeite in Österreich seit 4. Mai 2026 als Neue Selbständige, habe mich nicht rechtzeitig gemeldet und
    komme 2026 über die Versicherungsgrenze. Ab wann bin ich versichert?
    **Antwort:** Dann ab 1. Jänner 2026, außer Sie machen glaubhaft, dass Sie erst später begonnen haben. Bei rechtzeitiger
    Meldung zählt der tatsächliche Beginn am 4. Mai (§ 6 Abs 4 Z 1 GSVG). -/
theorem frage_gsvg_spaete_anmeldung :
    beginnNeu ⟨2026, 5, 4⟩ false 2026 none = ⟨2026, 1, 1⟩ ∧ beginnNeu ⟨2026, 5, 4⟩ true 2026 none = ⟨2026, 5, 4⟩ := by
  decide

open GSVG.Freiwillig in
/-- **Frage:** Ich bin am 31. März 2026 aus der österreichischen Pensionsversicherung der Selbständigen ausgeschieden. Bis wann kann ich mich
    freiwillig weiterversichern?
    **Antwort:** Bis Ende September 2026, wenn Sie die Vorversicherungszeiten erfüllen. Mit mindestens 60
    Versicherungsmonaten geht es jederzeit (§ 12 GSVG). -/
theorem frage_gsvg_weiterversicherung_frist :
    pvFrist ⟨2026, 3, 31⟩ ⟨2026, 9, 30⟩ 24 = .ja ∧ pvFrist ⟨2026, 3, 31⟩ ⟨2026, 10, 1⟩ 24 = .nein ∧
    pvFrist ⟨2026, 3, 31⟩ ⟨2029, 1, 1⟩ 60 = .ja := by decide +kernel

/-! ## Gesellschaft und freie Berufe -/

open GSVG.Pflicht in
/-- **Frage:** Ich bin Kommanditistin einer KG in Österreich, die Mitglied der Wirtschaftskammer ist. Bin ich deshalb
    pflichtversichert?
    **Antwort:** Das ist offen: Als Gesellschafterin allein nicht, denn das Gesetz nennt nur die OG-Gesellschafter und die
    unbeschränkt haftenden Gesellschafter. Arbeiten Sie selbst betrieblich mit, kann eine Versicherung als Neue
    Selbständige in Frage kommen, aber nur, wenn Ihr Gesellschaftsverhältnis nach dem 30. Juni 1998 begründet wurde
    (§ 2 Abs 1 Z 2 und 4, § 276 Abs 4 GSVG). -/
theorem frage_gsvg_kommanditist :
    z2 ⟨false, .kommanditist, true, false, false⟩ = false ∧ z2 ⟨false, .komplementaer, true, false, false⟩ = true ∧
    z4 ⟨true, true, false, some ⟨1998, 6, 30⟩⟩ = false ∧ z4 ⟨true, true, false, some ⟨1998, 7, 1⟩⟩ = true := by
  decide

open GSVG.Ausnahmen in
/-- **Frage:** Ich bin selbständige Rechtsanwältin in Österreich. Muss ich für diese Tätigkeit auch in die
    Pensionsversicherung nach dem GSVG?
    **Antwort:** Nein, wenn die Tätigkeit eine Neue Selbständigkeit ist: Die Kammerzugehörigen sind für die
    Pensionsversicherung durch Verordnung ausgenommen. Das gilt auch für Ziviltechniker; bei anderen Kammern ist es offen
    (§ 5 Abs 1 GSVG; BGBl. II Nr. 522/2004 und 534/2004). -/
theorem frage_gsvg_rechtsanwalt :
    pvVerordnet .rechtsanwaelte true ⟨2026, 6, 1⟩ = .ja ∧ pvVerordnet .ziviltechniker true ⟨2026, 6, 1⟩ = .ja ∧
    pvVerordnet .andere true ⟨2026, 6, 1⟩ = .offen ∧ pvVerordnet .rechtsanwaelte false ⟨2026, 6, 1⟩ = .nein := by decide

end AustrianLawLean.Fragen.GewerblichVersichert
