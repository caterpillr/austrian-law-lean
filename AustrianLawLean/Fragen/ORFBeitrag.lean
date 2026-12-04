import AustrianLawLean.ORFBeitrG.Beitragspflicht
import AustrianLawLean.ORFBeitrG.Befreiung
import AustrianLawLean.ORFBeitrG.Verfahren
import AustrianLawLean.BgldKFBG.Kulturfoerderungsbeitrag
import AustrianLawLean.Rundfunkabgabe

/-!
# Fragen: ORF-Beitrag

Beispielfragen an die Module von AP 46. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ORFBeitrag

/-! ## ORF-Beitrag: Pflicht, Befreiung, Landesabgabe und Zahlung -/

open ORFBeitrG.Beitragspflicht in
/-- **Frage:** In unserer Wohnung sind meine Frau, mein erwachsener Sohn und ich mit Hauptwohnsitz gemeldet,
    dazu die zwölfjährige Tochter. Müssen wir den ORF-Beitrag viermal zahlen?
    **Antwort:** Nein, im Modell nach § 3 Abs 2 ORFBeitrG nicht: Die Gemeldeten sind Gesamtschuldner, der
    ORF-Beitrag von 15,30 Euro im Monat ist je Adresse nur einmal zu entrichten. -/
theorem frage_familie_zahlt_einmal :
    privatMonat { personen := [{ alter := 45 }, { alter := 44 }, { alter := 20 }, { alter := 12 }] }
      = 1530 := by
  decide

open ORFBeitrG.Beitragspflicht in
/-- **Frage:** Ich habe am 15. März meinen Hauptwohnsitz in der neuen Wohnung angemeldet. Muss ich schon für
    den März zahlen?
    **Antwort:** Nein, im Modell nach § 8 Abs 1 ORFBeitrG nicht: Die Beitragspflicht beginnt am Ersten des
    Folgemonats, also am 1. April. -/
theorem frage_beginn_im_folgemonat :
    zahltImMonat 3 none 3 = false ∧ zahltImMonat 3 none 4 = true := by
  decide

open ORFBeitrG.Befreiung in
/-- **Frage:** Ich bin Lehrling und lebe mit meinem Partner in einer Mietwohnung; unser gemeinsames
    Haushaltsnettoeinkommen beträgt 1 700 Euro im Monat. Kann ich 2026 vom ORF-Beitrag befreit werden, wenn
    wir 600 Euro Miete zahlen?
    **Antwort:** Ja, im Modell: Lehrlinge sind nach § 5 Abs 1 Z 8 ORFBeitrG auf Antrag zu befreien. Das
    Einkommen liegt über der Grenze (Richtsatz für Alleinstehende 2026 plus 12 %, 1 465,39 Euro), aber nach dem Abzug der
    Miete (mehr als die Pauschale von 500 Euro) bleiben 1 100 Euro. -/
theorem frage_lehrling_befreiung :
    pruefen .bis2027 richtsatz2026 170000 (some 60000) true (some .lehrling) = .befreit := by
  decide

open ORFBeitrG.Befreiung in
/-- **Frage:** Ich beziehe Arbeitslosengeld, habe aber nie einen Antrag auf Befreiung gestellt. Bin ich
    trotzdem befreit?
    **Antwort:** Nein, im Modell nach § 5 Abs 1 ORFBeitrG nicht: Die Befreiung gibt es nur auf Antrag. -/
theorem frage_ohne_antrag :
    pruefen .bis2027 richtsatz2026 100000 none false (some .arbeitslosenversicherung) = .keinAntrag := by
  decide

open Rundfunkabgabe Grundlagen in
/-- **Frage:** Ich wohne im Burgenland und zahle den ORF-Beitrag. Kommt eine Landesabgabe dazu, und wie viel
    ist das im Monat?
    **Antwort:** Ja, im Modell: Das Burgenland erhebt den Kulturförderungsbeitrag von 30 % des ORF-Beitrags,
    gerundet auf zehn Cent, bei 15,30 Euro also 4,60 Euro im Monat (zusammen 19,90 Euro). Für Wien lässt das
    Modell die Frage offen. -/
theorem frage_burgenland_kulturfoerderung :
    landesabgabePrivatMonat .burgenland 1530 = some 460 ∧
    gesamtPrivatMonat .burgenland 1530 = some 1990 ∧
    landesabgabePrivatMonat .wien 1530 = none := by
  decide

open ORFBeitrG.Verfahren in
/-- **Frage:** Die Zahlungsaufforderung wurde mir am 1. Dezember zugestellt, ich habe am 15. Dezember
    gezahlt. War das rechtzeitig?
    **Antwort:** Ja, im Modell nach § 17 Abs 4 ORFBeitrG: Die Zahlung ist innerhalb von 14 Tagen ab Zustellung zu
    leisten; am 15. Dezember sind 14 Tage vergangen, am 16. Dezember wäre sie zu spät. -/
theorem frage_zahlungsfrist :
    zahlungRechtzeitig 14 = true ∧ zahlungRechtzeitig 15 = false := by
  decide

end AustrianLawLean.Fragen.ORFBeitrag
