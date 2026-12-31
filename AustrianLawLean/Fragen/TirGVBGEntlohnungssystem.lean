import AustrianLawLean.TirGVBG.Erfahrungsanstieg
import AustrianLawLean.TirGVBG.Stufenwechsel
import AustrianLawLean.TirGVBG.Kinderbetreuungszulagen
import AustrianLawLean.TirGVBG.Jahreszuwendung

/-!
# Fragen: Pflege und Kinderbetreuung bei Tiroler Gemeinden (Entlohnungsstufen, Höherstufung, Zulagen)

Beispielfragen an die Module `TirGVBG/Erfahrungsanstieg`, `TirGVBG/Stufenwechsel`, `TirGVBG/Kinderbetreuungszulagen` und
`TirGVBG/Jahreszuwendung`. Gemeint sind Vertragsbedienstete von Tiroler Gemeinden (außer Innsbruck) und
Gemeindeverbänden nach dem G-VBG 2012 in der am 18. Dezember 2026 geltenden Fassung; die Fragen zu den Stufen betreffen
Gesundheits- und Sozialbetreuungsberufe an Krankenanstalten und in Altenwohn- und Pflegeheimen. Alle Fragen außer jenen zur
Vertretungs- und zur Integrationszulage setzen eine Entlohnung nach dem Schema Gesundheit und Sozialbetreuung voraus (wer vor 2020
begonnen und nicht optiert hat, ist nicht erfasst). Günstigere
Sonderverträge bleiben außer Betracht. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirGVBGEntlohnungssystem

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.TirGVBG

/-- **Frage:** Sie arbeiten in einem Pflegeheim einer Tiroler Gemeinde, und Ihr Vorrückungsstichtag im Schema Gesundheit und
    Sozialbetreuung ist der 1. April 2028. Rücken Sie am 1. Jänner 2030 in die zweite Stufe vor?
    **Antwort:** Nein, voraussichtlich erst am 1. Juli 2030; bei einem Stichtag am 31. März 2028 wäre es der 1. Jänner
    2030. -/
theorem frage_stufe_zwei :
    Erfahrungsanstieg.terminStufe ⟨2028, 4, 1⟩ 2 = ⟨2030, 7, 1⟩ ∧
      Erfahrungsanstieg.terminStufe ⟨2028, 3, 31⟩ 2 = ⟨2030, 1, 1⟩ := Erfahrungsanstieg.termin_grenze_maerz.symm

/-- **Frage:** Sie fangen am 15. März 2026 in einem Pflegeheim einer Tiroler Gemeinde an, und acht Jahre Berufserfahrung werden angerechnet. Bekommen Sie die
    Aufzahlung nach zehn Jahren erst im Jahr 2036, wenn Sie keinen Karenzurlaub nehmen, der nicht zählt?
    **Antwort:** Nein, die angerechnete Zeit zählt mit: schon ab 1. April 2028. -/
theorem frage_aufzahlung :
    Erfahrungsanstieg.aufzahlungAb ⟨2026, 3, 15⟩ 96 0 = some ⟨2028, 4, 1⟩ :=
  Erfahrungsanstieg.aufzahlung_ab_vordienst.1

/-- **Frage:** Ihre Tiroler Gemeinde versetzt Sie auf eine Stelle mit niedrigerer Entlohnungsklasse, weil die Verwaltung umgebaut
    wird, und Sie haben nicht zugestimmt. Sinkt Ihr Monatsentgelt sofort?
    **Antwort:** Nein. Ohne einen Grund nach § 130 Abs 2 bekommen Sie das bisherige Entgelt weiter, bis das neue es
    erreicht. -/
theorem frage_rueckstufung_organisation :
    Stufenwechsel.entgeltNachRueckstufung ⟨2026, 3, 1⟩ Stufenwechsel.musterOhneGrund false 320000 300000 1 = .bedingt 320000 :=
  Stufenwechsel.bedingte_rueckstufung 320000 300000 (by decide)

/-- **Frage:** Sie wechseln bei einer Tiroler Gemeinde in eine andere Verwendung derselben Entlohnungsklasse, und nach der neuen Rechnung stünden Sie
    eine Stufe tiefer. Verlieren Sie die Stufe?
    **Antwort:** Nein, die Stufe bleibt; die nächste Vorrückung wird hinausgeschoben. -/
theorem frage_gleiche_klasse : Stufenwechsel.gleicheKlasse 5 4 = (5, true) := by decide

/-- **Frage:** Sie leiten vertretungsweise eine Kindertagesstätte einer Tiroler Gemeinde für 30 Kalendertage. Bekommen Sie dafür die
    Leitungszulage?
    **Antwort:** Nein, erst ab dem 31. Kalendertag, je Tag ein Dreißigstel. -/
theorem frage_vertretungszulage : Kinderbetreuungszulagen.vertretungCent 16180 30 = 0 :=
  Kinderbetreuungszulagen.vertretung_bis_tag_dreissig 16180 30 (by decide)

/-- **Frage:** Sie sind bei einer Tiroler Gemeinde pädagogische Fachkraft (ki1, Stufe 12) in einer Integrationsgruppe mit den besonderen
    Anstellungserfordernissen. Gibt es eine Zulage?
    **Antwort:** Ja, 326,70 Euro im Monat. Das gilt für Monate von Juli bis Dezember 2026; die Beträge für 2027 sind noch nicht
    bekannt. Ob bei Teilzeit weniger gebührt, ist offen. -/
theorem frage_integrationszulage :
    Kinderbetreuungszulagen.integrationCent ⟨2026, 9, 1⟩ .ki1 true true 12 = some 32670 := by decide

/-- **Frage:** Ihr Dienstverhältnis in einem Pflegeheim einer Tiroler Gemeinde endet am 14. Dezember 2026. Müssen Sie auf die jährliche
    Zuwendung bis zum 15. Dezember 2027 warten?
    **Antwort:** Nein, die anteilige Zuwendung ist binnen einem Monat auszuzahlen. -/
theorem frage_zuwendung_frist :
    Jahreszuwendung.zahlungsfrist ⟨2026, 12, 14⟩ =
      some (Fristende.Regel.zivilrecht.ende Fristende.argKalender (⟨2027, 1, 14⟩ : Datum).toTag) :=
  Jahreszuwendung.zuwendung_zahlungsfrist_grenze.1

/-- **Frage:** Ihre Tiroler Gemeinde stuft Sie im Pflegeheim am 1. März 2026 um zwei Entlohnungsklassen höher. Ist das sofort
    dauerhaft?
    **Antwort:** Nein, es gilt ein Jahr lang als befristet; ändert die Gemeinde nichts, ist es ab dem 1. März 2027 unbefristet
    (Lesart zur Zählung). -/
theorem frage_probejahr :
    Stufenwechsel.alsBefristet 8 10 ⟨2026, 3, 1⟩ ⟨2027, 2, 28⟩ = some true ∧
      Stufenwechsel.alsBefristet 8 10 ⟨2026, 3, 1⟩ ⟨2027, 3, 1⟩ = some false :=
  ⟨Stufenwechsel.hoeherstufung_probejahr_grenze.1, Stufenwechsel.hoeherstufung_probejahr_grenze.2.1⟩

end AustrianLawLean.Fragen.TirGVBGEntlohnungssystem
