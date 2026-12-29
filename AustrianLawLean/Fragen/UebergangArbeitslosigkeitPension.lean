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

/-- **Frage:** Ich war beim Bund beschäftigt, nach § 1 Abs 2 lit a oder b AlVG von der
    Arbeitslosenversicherungspflicht ausgenommen, bin am 30. Juni 2025 ohne Ruhebezug
    ausgeschieden, arbeitslos, arbeitsfähig und arbeitswillig, kann und darf eine Beschäftigung aufnehmen, hätte
    Anwartschaft und Bezugsdauer für Arbeitslosengeld, bin nicht gesperrt, habe weder eine Altersleistung noch die
    Voraussetzungen einer Alterspension und habe einen Antrag gestellt. Ist mir Überbrückungshilfe zu gewähren?
    **Antwort:** Ja, dem Grunde nach (§ 1 Abs 1 ÜHG), solange noch kein AlVG-Anspruch erworben ist (§ 3). -/
theorem frage_ueberbrueckung : anspruch beispiel (d 2025 7 1) = .zuGewaehren := by decide

/-- **Frage:** Gleiche Lage, aber ich habe noch keinen Antrag gestellt. Bekomme ich die Hilfe schon?
    **Antwort:** Nein, noch nicht: Sie wird „auf Antrag“ gewährt. Eine Antragsfrist nennt § 1 nicht. -/
theorem frage_ueberbrueckung_ohne_antrag : anspruch { beispiel with antrag := false } (d 2025 7 1) = .antragNoetig := by
  decide

/-- **Frage:** Ab dem 1. August 2025 habe ich einen eigenen Anspruch auf Arbeitslosengeld nach dem AlVG. Gibt es die
    Überbrückungshilfe am 2. August noch?
    **Antwort:** Nein (§ 3 ÜHG). -/
theorem frage_ueberbrueckung_alvg :
    anspruch { beispiel with alvgAnspruchAb := some (d 2025 8 1) } (d 2025 8 2) = .nichtZuGewaehren := by decide

/-- **Frage:** Ich war bei einem Arbeitgeber beschäftigt, den weder § 1 noch § 6 ÜHG nennt, etwa einem privaten
    Unternehmen. Steht nach dem ÜHG fest, dass ich nichts bekomme?
    **Antwort:** Offen: Das ÜHG nennt diesen Dienstgeber nicht und gibt daraus nichts; ob anderes Recht, etwa das AlVG,
    etwas gibt, prüft das Modell nicht. -/
theorem frage_ueberbrueckung_sonst :
    anspruch { beispiel with dienstgeber := .sonst } (d 2025 7 1) = .nichtGeregelt := by decide

/-- **Frage:** Meine letzte öffentlich-rechtliche Dienstzeit beim Bund dauerte 363 Tage, ich brauche 364 für die Anwartschaft und war davor
    100 Tage arbeitslosenversichert. Zählen die 100 Tage mit, wenn alles in die Rahmenfrist des § 14 AlVG fällt?
    **Antwort:** Ja: Die Zeit beträgt dann 463 Tage (§ 2 Abs 2 ÜHG). -/
theorem frage_zurechnung : anwartschaftsZeit 363 100 364 = 463 := by decide

/-- **Frage:** Ich habe die Überbrückungshilfe ausgeschöpft und würde jetzt Notstandshilfe bekommen. Ist mir die
    erweiterte Hilfe zu gewähren?
    **Antwort:** Offen: Sie „kann“ gewährt werden, darüber entscheidet die Stelle im Ermessen (§ 1 Abs 2 ÜHG). -/
theorem frage_erweitert : erweitert true true ja ja = .ermessen := by decide

end UeberbrG

section SUG
open AustrianLawLean.SUG.Anspruch

/-- **Frage:** Ich bin am 2. Juli 1970 geboren, mein Dienstverhältnis in einem knappschaftlichen Betrieb endet am
    2. Jänner 2024, ich beantrage am selben Tag, erfülle die Zeiten und die Wartezeit, bin arbeitsfähig, -willig und
    -los, und das AMS kann mir nichts Zumutbares vermitteln. Gibt es Sonderunterstützung?
    **Antwort:** Ja, dem Grunde nach (§ 1 Abs 1 und § 1a SUG): Die Altersgrenze 2024 ist 53 Jahre und 6 Monate.
    Ruhen (§ 2), das Ende durch eine Pension (§ 4) und Sperren (§ 13 mit dem AlVG) sind damit nicht geprüft. -/
theorem frage_sug_anspruch : anspruch beispiel = ja := by decide

/-- **Frage:** Ich beantrage erst 2025. Gilt dann die Altersgrenze von 2024 oder die höhere von 2025?
    **Antwort:** Offen: § 1a sagt nicht, welches Jahr zählt; wo beide verschieden ausgehen, lässt das Modell die Frage
    offen. -/
theorem frage_sug_antragsjahr :
    anspruch { beispiel with antragstag := d 2025 1 2 } = offen := by decide

/-- **Frage:** Ich mache den Anspruch erst 2036 geltend. Bekomme ich Sonderunterstützung?
    **Antwort:** Nein: Das SUG gilt nur für Ansprüche, die vor dem 1. Jänner 2036 geltend gemacht werden
    (Art. V Abs 30). -/
theorem frage_sug_2036 : anspruch { beispiel with antragstag := d 2036 1 1 } = nein := by decide

/-- **Frage:** Ich habe die Voraussetzungen ab Samstag, dem 6. Jänner 2024, erfüllt und mich am Montag gemeldet. Gebührt
    die Leistung rückwirkend ab Samstag?
    **Antwort:** Ja, wenn der Anspruch am Samstag nicht geruht hat und der Montag der darauffolgende Werktag ist
    (§ 4 Abs 2 SUG). -/
theorem frage_sug_wochenende : beginn (d 2024 1 6) (d 2024 1 8) false false true = d 2024 1 6 := by decide

/-- **Frage:** Ich habe Sonderunterstützung schon einmal bezogen, bin wieder arbeitslos, arbeitsfähig und arbeitswillig und stelle einen Antrag; die
    Voraussetzungen für eine Pension habe ich nicht. Ist mir der Fortbezug zu gewähren?
    **Antwort:** Ja, dem Grunde nach (§ 6 SUG); Sperren und Ruhen sind nicht geprüft. -/
theorem frage_sug_fortbezug : fortbezug true true true true true false = .zuGewaehren := by decide

/-- **Frage:** Alle Voraussetzungen liegen vor, die Wartezeit ist noch ungeklärt. Gibt es einen Vorschuss?
    **Antwort:** Ja, bis zur Leistungsfeststellung (§ 11 SUG). -/
theorem frage_sug_vorschuss : vorschuss { beispiel with wartezeit := false } false = ja := by decide

end SUG

section Leistung
open AustrianLawLean.SUG.Leistung

/-- **Frage:** Ruht die Sonderunterstützung für die Zeit, für die ich eine Urlaubsersatzleistung bekomme?
    **Antwort:** Ja (§ 2 SUG). -/
theorem frage_sug_urlaubsersatz : ruht false true offen = ja := by decide

/-- **Frage:** Ich bekomme seit November des Vorjahres durchgehend 1 000 Euro im Monat. Sind es im Jahr mehr als 12 000 Euro?
    **Antwort:** Ja, 14 000 Euro, weil April und Oktober je eine Sonderzahlung bringen (§ 5 Abs 4 SUG). -/
theorem frage_sug_jahressumme : jahresSumme (fun _ => 100000) = 1400000 := by decide

/-- **Frage:** Wird mir die Witwenpension auf die Sonderunterstützung angerechnet?
    **Antwort:** Nein (§ 5 Abs 3 SUG). -/
theorem frage_sug_witwenpension : anrechnung 50000 .witwenpension false = 0 := by decide

/-- **Frage:** Ich habe nach Belehrung eine Kontrollmeldung am 2. März 2026 versäumt und keinen triftigen Grund. Bekomme
    ich für den 5. März noch etwas?
    **Antwort:** Nein, bis ich den Fortbezug geltend mache (§ 10 Abs 2 SUG). -/
theorem frage_sug_kontrollmeldung : gesperrt true true nein (d 2026 3 2) none (d 2026 3 5) = ja := by decide

end Leistung

end AustrianLawLean.Fragen.UebergangArbeitslosigkeitPension
