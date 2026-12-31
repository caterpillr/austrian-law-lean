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

/-- **Frage:** Sie haben in Ihrem Einfamilienhaus in Kärnten einen Treppenlift, zu dem sonst niemand Zugang hat. Muss ein
    Aufzugsprüfer ihn regelmäßig überprüfen?
    **Antwort:** Nein. Für nicht allgemein zugängliche Treppenschrägaufzüge gilt die regelmäßige Überprüfung nach § 8 nicht (§ 1
    Abs 4 Kärntner Aufzugsgesetz). Die Abnahmeprüfung nach § 7 gilt aber sinngemäß. -/
theorem frage_privater_treppenlift :
    bestimmungGilt ⟨2027, 1, 1⟩ true .p8 = some false ∧ bestimmungGilt ⟨2027, 1, 1⟩ true .p7 = some true := by decide

/-- **Frage:** Sie wollen in einem Aufzug in Kärnten die Antriebsart ändern. Muss vorher ein Aufzugsprüfer eine Vorprüfung machen?
    **Antwort:** Ja. Die Änderung der Antriebsart ist eine wesentliche Änderung, und vor ihr ist die Vorprüfung nötig (§ 6 Abs 1
    und 5 Kärntner Aufzugsgesetz). -/
theorem frage_antrieb_tauschen :
    wesentlich ⟨2027, 1, 1⟩ { musterKeine with antriebsart := true } .offen = .ja ∧
      vorpruefungNoetig ⟨2027, 1, 1⟩ false .ja = .ja := by decide

/-- **Frage:** Nach einem wesentlichen Umbau Ihres Aufzugs in Kärnten liegt das Prüfzeugnis noch beim Prüfer und nicht im Aufzugsbuch.
    Dürfen Sie den Aufzug betreiben?
    **Antwort:** Nein. Er darf erst in Betrieb, wenn das Zeugnis ausgestellt und im Aufzugsbuch hinterlegt ist (§ 7 Abs 2 Kärntner
    Aufzugsgesetz). -/
theorem frage_zeugnis_nicht_hinterlegt : inbetriebnahmeZulaessig ⟨2027, 1, 1⟩ true true false = some false := by decide

/-- **Frage:** Reicht es in Kärnten, ein Betreuungsunternehmen zu beauftragen, wenn Ihr Aufzug an kein Notrufleitsystem angeschlossen
    ist?
    **Antwort:** Nein. Der Anschluss an ein Leitsystem für Fernnotrufe ist Voraussetzung (§ 13 Abs 1 Kärntner Aufzugsgesetz). Ohne
    Unternehmen müssen Sie einen Hebeanlagenwärter bestellen (§ 11 Abs 2). -/
theorem frage_ohne_leitsystem :
    unternehmenBeauftragbar ⟨2027, 1, 1⟩ true false .ja true false = .nein ∧
      betreuungSichergestellt ⟨2027, 1, 1⟩ false false false = some false := by decide

/-- **Frage:** Sie haben die HTL für Maschinenbau abgeschlossen und drei Jahre im Aufzugsbau gearbeitet. Kann man Sie in Kärnten als
    Aufzugsprüfer bestellen?
    **Antwort:** Das ist offen. Die 36 Monate reichen, aber Ihre Praxis muss die genannten Tätigkeiten umfassen, zeitlich zur
    Ausbildung passen, und Sie müssen Befähigung und Verlässlichkeit nachweisen (§ 15 Kärntner Aufzugsgesetz). Außerdem brauchen Sie
    einen schriftlichen Antrag und dürfen nicht wirtschaftlich abhängig sein. Sind alle Voraussetzungen erfüllt, sind Sie zu
    bestellen. -/
theorem frage_htl_als_pruefer :
    bestellbar ⟨2027, 1, 1⟩
        { musterBewerbung with besondereBefaehigung := .offen, zusammenhang := .offen, verlaesslich := .offen } = .offen ∧
      bestellbar ⟨2027, 1, 1⟩ musterBewerbung = .ja ∧
      bestellbar ⟨2027, 1, 1⟩ { musterBewerbung with praxisDauerMonate := 35 } = .nein := by decide

/-- **Frage:** Sie betreiben einen Aufzug in Kärnten und beheben einen festgestellten Mangel nicht. Kann die Strafe höher als 7 500
    Euro sein?
    **Antwort:** Ja. Die Pflicht zur unverzüglichen Behebung trifft Sie als Betreiberin oder Betreiber, und die Geldstrafe geht bis
    15 000 Euro (§§ 9 Abs 1, 16 Abs 1 Kärntner Aufzugsgesetz). -/
theorem frage_mangel_nicht_behoben : hoechststrafe ⟨2027, 1, 1⟩ .betreiber .p9abs1 = some 15000 := by decide

/-- **Frage:** Sie wollen 2027 in Kärnten einen Aufzug einbauen, dessen Konformität in einem bundesrechtlichen Notfallverfahren
    bewertet wurde und der sonst nicht der Aufzüge-Sicherheitsverordnung entspricht. Scheitert der Einbau schon daran?
    **Antwort:** Nein. Ab 1. Jänner 2027 genügt auch, dass der Aufzug den Bestimmungen des Notfallverfahrens entspricht; bis Ende
    2026 reichte das nicht. Die übrigen Anforderungen und Prüfungen bleiben nötig (§ 5 Kärntner Aufzugsgesetz). -/
theorem frage_notfallverfahren :
    inverkehrbringenErfuellt ⟨2027, 1, 1⟩ false true = some true ∧
    inverkehrbringenErfuellt ⟨2026, 12, 31⟩ false true = some false := by decide +kernel

end AustrianLawLean.Fragen.AufzuegeKaernten
