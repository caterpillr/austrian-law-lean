import AustrianLawLean.WrTanzG.Erloeschen
import AustrianLawLean.WrTanzG.Anerkennung
import AustrianLawLean.StmkTanzG.Fortbetrieb
import AustrianLawLean.StmkTanzG.Anerkennung
import AustrianLawLean.OoeTanzG.Befugnis

/-!
# Fragen: Tanzschulen in Wien, der Steiermark und Oberösterreich (Verlust der Befugnis, Anerkennung, Verband)

Beispielfragen an die Module `WrTanzG.Erloeschen`, `WrTanzG.Anerkennung`, `StmkTanzG.Fortbetrieb`, `StmkTanzG.Anerkennung` und `OoeTanzG.Befugnis`.
Die Antworten gelten im Modell (siehe Dateikopf der Module) und für die dort genannten Fassungen. Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Fragen zu Verlust der Befugnis, Anerkennung und Verband der Tanzschulen (Wien, Steiermark, Oberösterreich) | `frage_wien_rauchen`, `frage_wien_sprache`, `frage_stmk_verband`

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

namespace AustrianLawLean.Fragen.TanzschulenVertiefung

open WrTanzG.Erloeschen in
/-- **Frage:** Darf in der Pause Ihrer Tanzschule in Wien im Saal, den die Gäste betreten, geraucht werden?
**Antwort:** Nein, in den für Besucherinnen und Besucher zugänglichen Räumen der Unterrichtsstätte gilt Rauchverbot (§ 14 Abs 4 Wiener Tanzschulgesetz 1996). Wer es nicht durchsetzt oder dort selbst raucht (§ 29 Abs 2 Z 5), muss mit bis zu 2 100 Euro Strafe rechnen. -/
theorem frage_wien_rauchen :
    rauchverbot ⟨2027, 1, 1⟩ true = some .ja ∧ rahmen ⟨2027, 1, 1⟩ .rauchen = some ⟨210000, 202⟩ := by decide

open WrTanzG.Anerkennung in
/-- **Frage:** Ihre ausländische Ausbildung wurde in Wien anerkannt und Sie haben ein Deutschzeugnis auf Niveau B1. Reicht das für die Sprache?
**Antwort:** Ja, mit nachgewiesenem B1 liegen die nötigen Deutschkenntnisse jedenfalls vor (§ 18 Abs 3 Wiener Tanzschulgesetz 1996). -/
theorem frage_wien_sprache :
    sprachkenntnisse ⟨2027, 1, 1⟩ true .offen = some .ja := by decide

open WrTanzG.Anerkennung in
/-- **Frage:** Sie haben in einem EU-Staat ohne Regelung für diesen Beruf zehn Monate lang Tanzunterricht gegeben und wollen in Wien vorübergehend unterrichten. Genügt das für die Qualifikation?
**Antwort:** Nein, sind dort weder der Beruf noch die Ausbildung dazu geregelt, braucht es mindestens ein Jahr Ausübung in den letzten zehn Jahren (§ 25 Abs 2 Wiener Tanzschulgesetz 1996). -/
theorem frage_wien_dienstleistung :
    dienstleistungZulaessig ⟨2027, 1, 1⟩ .ja true false 10 = some .nein := by decide

open WrTanzG.Erloeschen in
/-- **Frage:** Sie führen eine Tanzschule in Wien und beheben wesentliche Mängel im Saal trotz Aufforderung der Behörde nicht. Muss Ihnen
die Befugnis entzogen werden?
**Antwort:** Nicht unbedingt. Ein Entziehungsgrund liegt vor, die Behörde kann aber stattdessen den Betrieb auf Zeit untersagen, wenn
das für künftig korrektes Verhalten genügt (§ 12 Wiener Tanzschulgesetz 1996). -/
theorem frage_wien_maengel :
    entziehungsgrundVorliegt ⟨2027, 1, 1⟩ { unauffaellig with wesentlicheMaengel := .ja, trotzAufforderungNichtBehoben := true } = some .ja ∧
    WrTanzG.Betrieb.zeitweiseUntersagbar .z5 .ja = .ja := by decide

open StmkTanzG.Anerkennung in
/-- **Frage:** Sie sind geprüfte Tanzlehrerin in der Steiermark, arbeiten in keiner Tanzschule und haben beim Verband keinen Antrag
gestellt. Haben Sie Stimmrecht?
**Antwort:** Nicht sicher. Einerseits sind alle Tanzlehrerinnen ordentliche Mitglieder, andererseits wird man ohne Tanzschule auf Antrag
außerordentliches Mitglied ohne Stimmrecht (§ 20 Abs 2 und 3 Steiermärkisches Tanzschulgesetz 2014). -/
theorem frage_stmk_verband :
    (mitgliedsart ⟨2027, 1, 1⟩ lehrerOhneSchule).map stimmrecht = some .offen := by decide

open StmkTanzG.Anerkennung in
/-- **Frage:** Sie sind Tanzlehrer in der Steiermark und haben einen Fortbildungslehrgang in München besucht. Zählt er?
**Antwort:** Ja, Lehrgänge in EU-, EWR-Staaten oder der Schweiz gelten, Sie müssen ihn aber dem Verband melden (§ 12 Abs 2
Steiermärkisches Tanzschulgesetz 2014). -/
theorem frage_stmk_lehrgang : lehrgangZaehlt ⟨2027, 1, 1⟩ true = some .ja := by decide +kernel

open StmkTanzG.Fortbetrieb in
/-- **Frage:** Ihr Verein in der Steiermark betreibt keine Tanzschule. Darf er sich geschäftlich „Tanzschule“ nennen?
**Antwort:** Nein, die Bezeichnung ist im geschäftlichen Verkehr den Inhaberinnen und Inhabern von Tanzschulen vorbehalten (§ 8
Steiermärkisches Tanzschulgesetz 2014). -/
theorem frage_stmk_bezeichnung : bezeichnungZulaessig ⟨2027, 1, 1⟩ false true = some .nein := by decide

open OoeTanzG.Befugnis in
/-- **Frage:** Sie veranstalten in Ihrer Tanzschule in Oberösterreich eine reine Tanzparty ohne Unterricht. Ist das erlaubt?
**Antwort:** Nein, Veranstaltungen müssen vorwiegend dem Unterricht und der Übung dienen; eine reine Unterhaltungsveranstaltung ist eine Verwaltungsübertretung (§ 11 Abs 1 und § 13 Abs 1 Z 4 Oö. Tanzschulgesetz 2010). -/
theorem frage_ooe_party :
    unterhaltungsveranstaltungUebertretung ⟨2027, 1, 1⟩ .nein .ja = some .ja := by decide

end AustrianLawLean.Fragen.TanzschulenVertiefung
