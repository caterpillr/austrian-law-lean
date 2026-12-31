import AustrianLawLean.ASVG.Auszahlung104
import AustrianLawLean.ASVG.Entziehung99
import AustrianLawLean.ASVG.Ruhen89
import AustrianLawLean.ASVG.Zuschlaege113

/-!
# Fragen: Leistungen der Sozialversicherung beziehen

Beispielfragen an die Module zum Rückfordern, Ruhen, Verfallen, Auszahlen und Berichtigen von Leistungen und zu den Folgen einer versäumten Anmeldung (ASVG).
Die Antworten decken nur, was das Gesetz rechnet; Einzelfälle können anders liegen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Leistungsbezug

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.ASVG

/-! ## Geld zurück oder nach -/

/-- **Frage:** Die Pensionsversicherung in Österreich hat Ihnen zu viel gezahlt. Müssen Sie es zurückzahlen?
    **Antwort:** Nicht in jedem Fall. Zurückfordern kann der Träger nur aus gesetzlichen Gründen, etwa bei falschen Angaben, Verschwiegenem, verletzter Meldepflicht, einem für Sie erkennbaren Fehler oder einem später festgestellten Anspruch auf weiteren Lohn (§ 107 ASVG). Verrechnen oder einbehalten darf er in manchen Fällen auch ohne solche Gründe, etwa beim Jahresausgleich der Anteilspension, bei Vorschüssen oder wenn für dieselbe Zeit eine neue Leistung anfällt (§§ 92, 100, 103 ASVG). Macht er die Rückforderung nicht binnen drei Jahren ab Kenntnis geltend, ist sie verjährt. -/
theorem frage_zuviel_gezahlt :
    Auszahlung104.tatbestand .geldleistung ⟨nein, nein, nein, nein⟩ nein = nein ∧
    Auszahlung104.tatbestand .geldleistung ⟨nein, nein, ja, nein⟩ nein = ja ∧
    Auszahlung104.tatbestand .geldleistung ⟨nein, nein, nein, nein⟩ ja = ja ∧
    Auszahlung104.rueckforderung .geldleistung ⟨ja, nein, nein, nein⟩ nein nein ⟨2027, 3, 4⟩ ⟨2030, 3, 5⟩ = nein ∧
    Ruhen89.jahresausgleich 300 500 = .aufrechnen 200 ∧ Entziehung99.einbehalt 30000 100000 = (30000, 70000) ∧
    Auszahlung104.aufrechnungZulaessig .vorschuss false false false = true ∧
    Auszahlung104.aufrechnungZulaessig .gleichzeitigZuUnrecht false false false = true := by
  decide +kernel

/-- **Frage:** Ein österreichischer Sozialversicherungsträger hat sich vor Jahren in einem Bescheid zu Ihren Ungunsten geirrt. Bekommen Sie nachgezahlt?
    **Antwort:** Ja, wenn es ein wesentlicher Irrtum über den Sachverhalt oder ein offenkundiges Versehen war. Dann wird ab dem Tag, an dem es sich ausgewirkt hat, richtiggestellt (§ 101 ASVG). Das gilt für Geldleistungen und Bescheide, nicht für Gerichtsurteile. Ob alte fällige Raten noch bezahlt werden, ist damit nicht gesagt. -/
theorem frage_irrtum_nachzahlung :
    Entziehung99.herzustellen true true ja ja nein = ja ∧ Entziehung99.herzustellen true true ja nein ja = ja ∧
    Entziehung99.herzustellen true false ja ja ja = nein ∧ Entziehung99.herzustellen false true ja ja ja = nein := by decide

/-! ## Haft, Ausland, Tod -/

/-- **Frage:** Was passiert in Österreich mit Ihrer Pension, wenn Sie in Haft kommen?
    **Antwort:** Die Pension ruht bei einer Freiheitsstrafe oder bestimmten strafrechtlichen Unterbringung von mehr als einem Monat (§ 89 ASVG). Untersuchungshaft lässt sie nicht ruhen. Die halbe Pension samt Kinderzuschüssen können Angehörige im Inland bekommen, die bei Ihrem Tod Anspruch auf eine Hinterbliebenenpension hätten. Im elektronisch überwachten Hausarrest ruht sie nicht. -/
theorem frage_haft_pension :
    Ruhen89.haftRuht .pv true .freiheitsstrafe false false ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = true ∧
    Ruhen89.haftRuht .pv true .freiheitsstrafe false false ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = false ∧
    Ruhen89.haftRuht .pv true .untersuchungshaft false false ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = false ∧
    Ruhen89.haftRuht .pv true .freiheitsstrafe true false ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = false ∧
    Ruhen89.angehoerigenRenteBerechtigt true true false = true ∧ Ruhen89.angehoerigenRenteHoehe 120000 15000 = 75000 := by
  decide +kernel

/-- **Frage:** Bekommen Sie Ihre österreichische Pension auch im Ausland weiter?
    **Antwort:** Ja, der Aufenthalt im Ausland allein lässt die Pension nicht ruhen (§ 89 ASVG). Beim Krankengeld kommt es auf das Land an: In der EU, im EWR und in der Schweiz geht Unionsrecht vor, dort ruht es nicht bloß wegen Ihres Aufenthalts. Sonst ruht es, außer ein Abkommen bestimmt anderes oder die Kasse stimmt zu. Für die Ausgleichszulage gelten eigene Regeln. -/
theorem frage_ausland :
    Ruhen89.auslandRuht .pv .geld true nein false = nein ∧ Ruhen89.auslandRuht .kv .geld true nein false = ja ∧
    Ruhen89.auslandRuht .kv .geld true nein true = nein ∧ Ruhen89.auslandRuht .kv .geld true ja false = nein ∧
    Ruhen89.auslandRuht .kv .geld true offen false = offen := by decide

/-- **Frage:** Jemand stirbt in Österreich, und eine Pension oder andere Leistung der Sozialversicherung ist noch nicht ausgezahlt. Wer bekommt sie?
    **Antwort:** Zuerst der Ehegatte, die Ehegattin oder eingetragene Partner, dann Kinder, Wahlkinder, Stiefkinder, Eltern und Geschwister (§ 107a ASVG). Sie müssen mit der verstorbenen Person im selben Haushalt gelebt haben. Sonst geht das Geld an die Verlassenschaft oder die Erben. -/
theorem frage_letzte_pension :
    Auszahlung104.bezugsrang (fun r => if r = .ehegatteOderPartner then 1 else 0) = some .ehegatteOderPartner ∧
    Auszahlung104.bezugsrang (fun r => if r = .stiefkinder ∨ r = .eltern then 1 else 0) = some .stiefkinder ∧
    Auszahlung104.bezugsrang (fun _ => 0) = none := by decide

/-! ## Fristen und Zahlungen -/

/-- **Frage:** Bis wann müssen Sie in Österreich eine Arztrechnung bei der Krankenkasse einreichen?
    **Antwort:** Innerhalb von 42 Monaten ab der Behandlung (§ 102 ASVG). Danach ist der Anspruch auf Erstattung verloren. Wurde Ihre Versicherung erst später festgestellt, haben Sie zumindest zwei Jahre ab der Rechtskraft. -/
theorem frage_rechnung_einreichen :
    Auszahlung104.erstattungRechtzeitig ⟨2027, 1, 4⟩ none ⟨2030, 7, 4⟩ = ja ∧
    Auszahlung104.erstattungRechtzeitig ⟨2027, 1, 4⟩ none ⟨2030, 7, 5⟩ = nein ∧
    Auszahlung104.erstattungRechtzeitig ⟨2027, 1, 4⟩ (some ⟨2029, 9, 3⟩) ⟨2031, 9, 3⟩ = ja := by decide +kernel

/-- **Frage:** Wann kommen in Österreich die 13. und 14. Pension?
    **Antwort:** Mit der Pension für April und für Oktober (§ 105 ASVG). Bei Unfallrenten sind es April und September. Die erste Sonderzahlung ist bei Pensionen kleiner, wenn Sie in den Monaten davor noch keine Pension hatten. -/
theorem frage_pension_sonderzahlung :
    Auszahlung104.sonderzahlungsmonat .pension 4 = true ∧ Auszahlung104.sonderzahlungsmonat .pension 10 = true ∧
    Auszahlung104.sonderzahlungsmonat .unfallrente 9 = true ∧ Auszahlung104.sonderzahlung .pension 120000 0 true 2 = 40000 := by
  refine ⟨by decide, by decide, by decide, by decide +kernel⟩

/-! ## Nicht angemeldet -/

/-- **Frage:** Was kostet es in Österreich, wenn Sie jemanden nicht vor Arbeitsbeginn bei der Sozialversicherung anmelden?
    **Antwort:** Es droht eine Geldstrafe von 730 bis 2 180 Euro, im Wiederholungsfall bis 5 000 Euro (§ 111 ASVG). Wird die Person bei einer Kontrolle angetroffen, kann noch ein Beitragszuschlag von 400 Euro je Person und 600 Euro für den Prüfeinsatz kommen (§ 113 ASVG). Beim ersten Mal mit geringem Verschulden und unbedeutenden Folgen kann die Strafe bis auf 365 Euro sinken; unter den Mindestbetrag kann sie auch bei beträchtlich überwiegenden Milderungsgründen gehen. -/
theorem frage_dienstnehmer_nicht_angemeldet :
    Zuschlaege113.strafrahmen false false = some (73000, 218000) ∧ Zuschlaege113.strafrahmen true false = some (218000, 500000) ∧
    Zuschlaege113.zuschlag ⟨2027, 1, 4⟩ true .pruefOrgan 1 = some (40000, 60000) ∧
    Zuschlaege113.mindeststrafe true ja ja nein = some 36500 ∧ Zuschlaege113.mindeststrafe false nein nein ja = some 109000 := by decide +kernel

end AustrianLawLean.Fragen.Leistungsbezug
