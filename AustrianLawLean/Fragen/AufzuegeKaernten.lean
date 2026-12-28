import AustrianLawLean.KtnAG.Verfahren
import AustrianLawLean.KtnAG.Personen
import AustrianLawLean.KtnAG.Strafen

/-!
# Fragen: Aufzug in Kärnten einbauen, umbauen und betreuen

Beispielfragen an die Module des Kärntner Aufzugsgesetzes zu Einbau, Umbau, Betreuung und Strafen. Die Antworten gelten im
Modell (siehe Dateikopf der Module) für die dort genannte Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.AufzuegeKaernten

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.KtnAG.Geltung AustrianLawLean.KtnAG.Verfahren AustrianLawLean.KtnAG.Personen AustrianLawLean.KtnAG.Strafen

/-- **Frage:** Ich habe in meinem Einfamilienhaus in Kärnten einen Treppenlift (Treppenschrägaufzug) und niemand sonst hat
    Zugang. Muss ein Aufzugsprüfer ihn jedes Jahr überprüfen?
    **Antwort:** Nein, nach § 1 Abs 4 K-AG gilt für nicht allgemein zugängliche Treppenschrägaufzüge § 8 nicht. Die
    Abnahmeprüfung (§ 7) gilt aber sinngemäß. -/
theorem frage_privater_treppenlift :
    bestimmungGilt ⟨2027, 1, 1⟩ true .p8 = some false ∧ bestimmungGilt ⟨2027, 1, 1⟩ true .p7 = some true := by decide

/-- **Frage:** Ich will in einem bestehenden Aufzug in Kärnten den Antrieb gegen eine andere Antriebsart tauschen. Muss vorher
    ein Aufzugsprüfer eine Vorprüfung machen?
    **Antwort:** Ja, die Änderung der Antriebsart ist eine wesentliche Änderung (§ 6 Abs 5 lit h), und vor ihr ist die
    Vorprüfung durchführen zu lassen (§ 6 Abs 1). -/
theorem frage_antrieb_tauschen :
    wesentlich ⟨2027, 1, 1⟩ { musterKeine with antriebsart := true } .offen = .ja ∧
      vorpruefungNoetig ⟨2027, 1, 1⟩ false .ja = .ja := by decide

/-- **Frage:** Nach einem wesentlichen Umbau meines Aufzugs liegt das Prüfzeugnis über die Abnahmeprüfung noch beim Prüfer und ist nicht im
    Aufzugsbuch hinterlegt. Darf ich fahren?
    **Antwort:** Nein, die Anlage darf erst nach Ausstellung **und** Hinterlegung des Zeugnisses in Betrieb (§ 7 Abs 2). -/
theorem frage_zeugnis_nicht_hinterlegt : inbetriebnahmeZulaessig ⟨2027, 1, 1⟩ true true false = some false := by decide

/-- **Frage:** Reicht es, ein Betreuungsunternehmen schriftlich zu beauftragen, wenn mein Aufzug an kein Notrufleitsystem
    angeschlossen ist?
    **Antwort:** Nein, der Anschluss an ein Leitsystem für Fernnotrufe ist eine Voraussetzung (§ 13 Abs 1 lit a). Ohne
    Unternehmen ist ein Hebeanlagenwärter zu bestellen (§ 11 Abs 2). -/
theorem frage_ohne_leitsystem :
    unternehmenBeauftragbar ⟨2027, 1, 1⟩ true false .ja true false = .nein ∧
      betreuungSichergestellt ⟨2027, 1, 1⟩ false false = some false := by decide

/-- **Frage:** Ich habe einen HTL-Abschluss in Maschinenbau und drei Jahre im Aufzugsbau gearbeitet. Kann ich in Kärnten als
    Aufzugsprüfer bestellt werden?
    **Antwort:** Offen. Die Dauer von 36 Monaten genügt, aber zusätzlich müssen die Richtung passen (Maschinenbau tut das), die
    Praxis die in § 15 Abs 2 lit b genannten Tätigkeiten umfassen und in zeitlichem Zusammenhang mit der Ausbildung stehen, der
    Antrag schriftlich sein und Sie Ihre besondere Befähigung nachweisen sowie verlässlich und wirtschaftlich unabhängig sein (§ 15 Abs 1, 2 und 5). Sind alle erfüllt, sind
    Sie zu bestellen. -/
theorem frage_htl_als_pruefer :
    bestellbar ⟨2027, 1, 1⟩
        { musterBewerbung with besondereBefaehigung := .offen, zusammenhang := .offen, verlaesslich := .offen } = .offen ∧
      bestellbar ⟨2027, 1, 1⟩ musterBewerbung = .ja ∧
      bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with praxisDauerMonate := 35 } = .nein := by decide

/-- **Frage:** Ich betreibe einen Aufzug in Kärnten und lasse einen festgestellten Mangel nicht beheben. Kann die Strafe höher
    als 7 500 Euro sein?
    **Antwort:** Ja. Die Pflicht zur unverzüglichen Behebung nach § 9 Abs 1 fällt für die Betreiberin oder den Betreiber unter
    § 16 Abs 1 lit b mit Geldstrafe bis 15 000 Euro. -/
theorem frage_mangel_nicht_behoben : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p9abs1 = some 15000 := by decide

end AustrianLawLean.Fragen.AufzuegeKaernten
