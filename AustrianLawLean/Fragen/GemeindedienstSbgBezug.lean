import AustrianLawLean.SbgGVBG.Vorrueckung
import AustrianLawLean.SbgGVBG.Bezug
import AustrianLawLean.SbgGVBG.Ruhezeit
import AustrianLawLean.SbgGVBG.Nebengebuehren
import AustrianLawLean.SbgGVBG.Mandat

/-!
# Fragen: Vorrücken, Gehalt, Überstunden und Ruhezeit bei Salzburger Gemeinden

Beispielfragen zum Gemeinde-Vertragsbedienstetengesetz 2001 (Salzburg). Die Antworten gelten im Modell (siehe die Dateiköpfe) und für
die genannten Zeitpunkte. Die Stadt Salzburg ist nicht erfasst. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindedienstSbgBezug

open AustrianLawLean SbgGVBG

/-- **Frage:** Sie werden am 1. Jänner 2027 von einer Salzburger Gemeinde aufgenommen, ohne anrechenbare Vordienstzeiten. Rücken Sie
schon am 1. Jänner 2028 vor?
**Antwort:** Nein. Vorgerückt wird bei Salzburger Gemeinden alle zwei Jahre, ohne Hemmung das erste Mal am 1. Jänner 2029. -/
theorem frage_vorrueckung_sbg_gemeinde :
    Vorrueckung.vorrueckungstermin ⟨2027, 1, 1⟩ 1 = some ⟨2029, 1, 1⟩ := by decide +kernel

/-- **Frage:** Sie haben sieben Jahre studiert und werden 2027 von einer Salzburger Gemeinde aufgenommen. Zählen diese Jahre fest
mit 55 % von höchstens fünf Jahren?
**Antwort:** Offen. Der Text lässt zu, dass die fünf Jahre den Zeitraum oder die Anrechnung begrenzen. Außerdem zählt das Studium
nur, wenn es dienstverwandt ist und Sie es rechtzeitig mitgeteilt und belegt haben. -/
theorem frage_studium_sbg : Vorrueckung.dienstverwandtHundertstel ⟨2027, 1, 1⟩ .hochschule 84 = none := by decide +kernel

/-- **Frage:** Ihre Salzburger Gemeinde überweist das Gehalt für Mai 2027 erst am 17. Mai, weil der 15. ein Samstag ist. Ist das rechtzeitig?
**Antwort:** Nein. Ist der 15. kein Arbeitstag, ist am Arbeitstag davor zu zahlen, hier am 14. Mai. -/
theorem frage_gehalt_samstag : Bezug.monatsauszahlung 2027 5 none = some ⟨2027, 5, 14⟩ := by decide +kernel

/-- **Frage:** Sie beginnen am 17. Februar 2027 bei einer Salzburger Gemeinde und sind damit nur 12 Tage in diesem Monat beschäftigt. Bekommen Sie 12/28 des
Monatsgehalts?
**Antwort:** Nein. Jeder Tag zählt mit einem Dreißigstel, bei 3 000 Euro also 1 200 Euro. -/
theorem frage_teilmonat : Bezug.teilbezugCent 300000 12 = 120000 := by decide

/-- **Frage:** Sie haben am 15. März 2027 bei einer Salzburger Gemeinde Arbeit geleistet, die nicht bezahlt wurde. Können Sie den Anspruch noch am 1. April 2030
geltend machen?
**Antwort:** Nein. Er verjährt drei Jahre nach der Leistung (ohne Hemmung oder Unterbrechung). -/
theorem frage_verjaehrung_sbg : Bezug.nichtVerjaehrt ⟨2027, 3, 15⟩ ⟨2030, 4, 1⟩ = some .nein := by decide +kernel

/-- **Frage:** Sie leiten ein Gemeindeamt in Salzburg. Haben Sie nach diesem Gesetz einen festen Anspruch auf elf Stunden Ruhe zwischen zwei
Diensten?
**Antwort:** Nein. Die Ruhezeitregeln gelten für Gemeindeamtsleitungen nicht. -/
theorem frage_amtsleitung :
    Ruhezeit.tagesruheGenuegt ⟨2027, 1, 1⟩ { Ruhezeit.musterStellung with amtsleitung := true } 660 = none := by decide +kernel

/-- **Frage:** Zählt bei einer Salzburger Gemeinde die Rufbereitschaft zu Ihrer Dienstzeit?
**Antwort:** Nein. Gemeint ist die Bereitschaft selbst, nicht ein tatsächlicher Einsatz. -/
theorem frage_rufbereitschaft_sbg : Ruhezeit.zaehltAlsDienstzeit ⟨2027, 1, 1⟩ .rufbereitschaft = some false := by decide +kernel

/-- **Frage:** Sie arbeiten bei einer Salzburger Gemeinde Teilzeit und leisten am Montag, dem 3. August 2026, eine bezahlte Mehrstunde um 23 Uhr. Beträgt der Zuschlag nur 25 %?
**Antwort:** Nein. Seit dem 16. Juli 2026 sind es in der Nacht 75 %. -/
theorem frage_nachtmehrstunde : Nebengebuehren.zuschlag ⟨2026, 8, 3⟩ .mehrstunde true = some 75 := by decide +kernel

/-- **Frage:** Sie sind seit 25 Jahren im Dienst einer Salzburger Gemeinde. Bekommen Sie die Jubiläumszuwendung sicher?
**Antwort:** Nein, sicher ist das nicht. Die Gemeinde kann sie gewähren. -/
theorem frage_jubilaeum_sbg :
    Nebengebuehren.gewaehrung ⟨2027, 1, 1⟩ { Nebengebuehren.musterAnlass with dienstjahre := 25 } 25 = .offen := by decide +kernel

/-- **Frage:** Sie arbeiten bei einer Salzburger Gemeinde und kandidieren für die Gemeindevertretung. Bekommen Sie nach § 57 freie Zeit für den Wahlkampf?
**Antwort:** Nein. § 57 nennt nur Bundespräsident, Nationalrat, Europäisches Parlament, Landtag und den direkt gewählten
Bürgermeister. -/
theorem frage_kandidatur : Mandat.freieZeitKandidatur .gemeindevertretung = false := by decide

end AustrianLawLean.Fragen.GemeindedienstSbgBezug
