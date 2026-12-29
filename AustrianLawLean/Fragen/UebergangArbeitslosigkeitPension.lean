import AustrianLawLean.UeberbrG.Anspruch
import AustrianLawLean.SUG.Anspruch
import AustrianLawLean.SUG.Leistung

/-!
# Fragen: Leistungen bei Arbeitslosigkeit und auf dem Weg in die Pension

Beispielfragen an die Module `UeberbrG/Anspruch` (Überbrückungshilfengesetz) sowie `SUG/Anspruch` und `SUG/Leistung`
(Sonderunterstützungsgesetz). Die Antworten gelten im Modell (siehe Dateikopf der Module).
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UebergangArbeitslosigkeitPension

open AustrianLawLean.Grundlagen.Wertung.Wertung

private def d (j m t : Nat) : AustrianLawLean.Grundlagen.Datum := { jahr := j, monat := m, tag := t }

section UeberbrG
open AustrianLawLean.UeberbrG.Anspruch

/-- **Frage:** Ich bin beim Bund am 30. Juni 2025 ausgeschieden, war nicht arbeitslosenversichert, bin arbeitslos und
    habe am 1. Juli den Antrag gestellt. Bekomme ich in Österreich Überbrückungshilfe?
    **Antwort:** Ja, wenn auch die übrigen Voraussetzungen wie beim Arbeitslosengeld erfüllt sind. Dazu gehören etwa
    genügend Vorzeiten und keine Sperre. Haben Sie schon einen eigenen Anspruch auf Arbeitslosengeld, endet die Hilfe. -/
theorem frage_ueberbrueckung : anspruch beispiel (d 2025 7 1) = .zuGewaehren := by decide

/-- **Frage:** Ich habe noch keinen Antrag auf Überbrückungshilfe gestellt. Bekomme ich die Hilfe schon?
    **Antwort:** Nein. Sie gibt es nur auf Antrag. Stellen Sie ihn sofort, denn die Hilfe gebührt frühestens ab dem
    Antrag (§ 17 AlVG). -/
theorem frage_ueberbrueckung_ohne_antrag :
    anspruch { beispiel with antragstag := none } (d 2025 7 1) = .antragNoetig := by decide

/-- **Frage:** Ich bin beim Bund am 30. Juni 2025 ausgeschieden und stelle den Antrag auf Überbrückungshilfe erst am
    1. September. Bekomme ich sie auch für Juli und August?
    **Antwort:** Nein. Die Hilfe gebührt frühestens ab dem Antrag. Nur in engen Ausnahmen, etwa bei einem Fehler der
    Behörde, ist mehr möglich. -/
theorem frage_ueberbrueckung_spaet :
    anspruch { beispiel with antragstag := some (d 2025 9 1) } (d 2025 7 1) = .vorAntrag := by decide

/-- **Frage:** Ab dem 1. August 2025 habe ich in Österreich einen eigenen Anspruch auf Arbeitslosengeld. Gibt es die
    Überbrückungshilfe am 2. August noch?
    **Antwort:** Nein. Sobald Sie einen eigenen Anspruch auf Arbeitslosengeld erwerben, endet die Überbrückungshilfe. -/
theorem frage_ueberbrueckung_alvg :
    anspruch { beispiel with alvgAnspruchAb := some (d 2025 8 1) } (d 2025 8 2) = .nichtZuGewaehren := by decide

/-- **Frage:** Ich war bei einem privaten Unternehmen in Österreich beschäftigt. Bekomme ich die Überbrückungshilfe für
    ehemalige Bundesbedienstete?
    **Antwort:** Das Gesetz dazu nennt private Unternehmen nicht. Es gibt Ihnen deshalb nichts, verbietet aber auch nichts.
    Fragen Sie beim Arbeitsmarktservice nach dem Arbeitslosengeld. -/
theorem frage_ueberbrueckung_sonst :
    anspruch { beispiel with dienstgeber := .sonst } (d 2025 7 1) = .nichtGeregelt := by decide

/-- **Frage:** Meine Dienstzeit beim Bund in Österreich dauerte 363 Tage, ich brauche 364. Davor war ich 100 Tage
    arbeitslosenversichert. Zählen die 100 Tage mit?
    **Antwort:** Ja. Ihre Zeit beträgt dann 463 Tage. Voraussetzung ist, dass alles in den Zeitraum fällt, der für die
    Anwartschaft zählt. -/
theorem frage_zurechnung : anwartschaftsZeit 363 100 364 = 463 := by decide

/-- **Frage:** Meine Überbrückungshilfe ist ausgeschöpft und ich würde jetzt Notstandshilfe bekommen. Muss mir in
    Österreich die erweiterte Hilfe gewährt werden?
    **Antwort:** Nein, ein Muss gibt es nicht. Die Stelle kann die erweiterte Hilfe gewähren und entscheidet nach ihrem
    Ermessen. Stellen Sie dafür einen Antrag. -/
theorem frage_erweitert : erweitert true true ja ja = .ermessen := by decide

end UeberbrG

section SUG
open AustrianLawLean.SUG.Anspruch

/-- **Frage:** Ich bin am 2. Juli 1970 geboren, mein Dienst in einem Bergbaubetrieb in Österreich endet am 2. Jänner 2024
    und ich beantrage am selben Tag Sonderunterstützung. Bekomme ich sie?
    **Antwort:** Ja, wenn Sie die nötigen Zeiten haben, arbeitslos, arbeitsfähig und arbeitswillig sind und keine zumutbare
    Stelle zu vermitteln ist. Die Altersgrenze ist 2024 bei 53 Jahren und 6 Monaten. Eine Pension oder eine Sperre kann die
    Leistung ausschließen oder ruhen lassen. -/
theorem frage_sug_anspruch : anspruch beispiel = ja := by decide

/-- **Frage:** Ich beantrage die Sonderunterstützung in Österreich erst 2025. Gilt dann die Altersgrenze von 2024 oder
    die höhere von 2025?
    **Antwort:** Das sagt das Gesetz nicht. Erreichen Sie die höhere Grenze, ist es egal. Liegen Sie dazwischen, ist das
    Ergebnis unsicher. Fragen Sie vor dem Antrag beim Arbeitsmarktservice. -/
theorem frage_sug_antragsjahr :
    anspruch { beispiel with antragstag := d 2025 1 2 } = offen := by decide

/-- **Frage:** Ich mache in Österreich erst 2036 Sonderunterstützung geltend. Bekomme ich sie?
    **Antwort:** Nein. Das Gesetz gilt nur für Ansprüche, die vor dem 1. Jänner 2036 geltend gemacht werden. -/
theorem frage_sug_2036 : anspruch { beispiel with antragstag := d 2036 1 1 } = nein := by decide

/-- **Frage:** Ich erfülle die Voraussetzungen ab Samstag, dem 6. Jänner 2024, und melde mich am Montag. Bekomme ich die
    Sonderunterstützung in Österreich rückwirkend ab Samstag?
    **Antwort:** Ja, wenn die Leistung am Samstag nicht geruht hat und der Montag der nächste Werktag ist. Melden Sie sich
    am ersten Werktag, sonst gilt erst der Tag Ihres Antrags. -/
theorem frage_sug_wochenende : beginn (d 2024 1 6) (d 2024 1 8) false false true = d 2024 1 6 := by decide

/-- **Frage:** Ich habe in Österreich schon Sonderunterstützung bezogen, bin wieder arbeitslos und beantrage sie erneut.
    Bekomme ich sie weiter?
    **Antwort:** Ja, wenn Sie arbeitsfähig und arbeitswillig sind und die Voraussetzungen für eine Pension noch nicht
    erfüllen. Eine Sperre oder ein Ruhen kann dazukommen. -/
theorem frage_sug_fortbezug : fortbezug true true true true true false = .zuGewaehren := by decide

/-- **Frage:** Alles ist erfüllt, nur die Wartezeit für die Pension ist in Österreich noch ungeklärt. Bekomme ich einen
    Vorschuss?
    **Antwort:** Ja. Bis die Leistung festgestellt ist, bekommen Sie einen Vorschuss. -/
theorem frage_sug_vorschuss : vorschuss { beispiel with wartezeit := false } false = ja := by decide

end SUG

section Leistung
open AustrianLawLean.SUG.Leistung

/-- **Frage:** Ruht meine Sonderunterstützung in Österreich für die Zeit einer Urlaubsersatzleistung?
    **Antwort:** Ja. Für diese Zeit ruht die Sonderunterstützung. -/
theorem frage_sug_urlaubsersatz : ruht false true offen = ja := by decide

/-- **Frage:** Ich bekomme in Österreich seit November des Vorjahres 1 000 Euro Sonderunterstützung im Monat. Sind das im
    Jahr mehr als 12 000 Euro?
    **Antwort:** Ja. Brutto sind es 14 000 Euro, weil es im April und im Oktober je eine Sonderzahlung gibt. Abgezogen
    werden der Krankenversicherungsbeitrag und ein Einbehalt für die Pensionsversicherung. -/
theorem frage_sug_jahressumme : jahresSumme (fun _ => 100000) = 1400000 := by decide

/-- **Frage:** Wird in Österreich meine Witwenpension auf die Sonderunterstützung angerechnet?
    **Antwort:** Nein. Die Witwenpension wird nicht angerechnet. -/
theorem frage_sug_witwenpension : anrechnung 50000 .witwenpension false = 0 := by decide

/-- **Frage:** Ich habe in Österreich trotz Belehrung am 2. März 2026 eine Kontrollmeldung ohne guten Grund versäumt.
    Bekomme ich für den 5. März noch etwas?
    **Antwort:** Nein. Sie bekommen nichts, bis Sie den Fortbezug geltend machen. Melden Sie sich sofort. -/
theorem frage_sug_kontrollmeldung : gesperrt true true nein (d 2026 3 2) none (d 2026 3 5) = ja := by decide

end Leistung

end AustrianLawLean.Fragen.UebergangArbeitslosigkeitPension
