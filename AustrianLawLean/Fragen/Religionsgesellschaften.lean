import AustrianLawLean.BekenntnisgemeinschaftenG.Rechtspersoenlichkeit
import AustrianLawLean.AnerkennungG1874.Anerkennung

/-!
# Fragen: Religionsgesellschaften und religiöse Bekenntnisgemeinschaften

Beispielfragen an die Module `BekenntnisgemeinschaftenG.Rechtspersoenlichkeit` (Rechtspersönlichkeit nach dem Bundesgesetz, Austritt,
Aufhebung) und `AnerkennungG1874.Anerkennung` (gesetzliche Anerkennung nach dem Gesetz RGBl. Nr. 68/1874, Einwendungsfrist, Seelsorger).
Fassung vom 29. Dezember 2026, mit den in den Modulen genannten Lesarten.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Religionsgesellschaften

open AustrianLawLean.Grundlagen AustrianLawLean.BekenntnisgemeinschaftenG AustrianLawLean.AnerkennungG1874

/-- **Frage:** Ihre Glaubensgemeinschaft in Österreich hat 17 999 Angehörige bei 9 000 000 Einwohnern, alles Übrige passt. Reicht das für
    die Anerkennung als Religionsgesellschaft?
    **Antwort:** Nein, es fehlt eine Person. Die Angehörigen müssen mindestens zwei Tausendstel der Bevölkerung sein, hier also 18 000
    (§ 11 Z 1 Bekenntnisgemeinschaftengesetz). -/
theorem frage_zwei_vermille_knapp :
    voraussetzungen11 ⟨2026, 12, 29⟩ ⟨⟨240, 120, 60⟩, ⟨false, 0, 0⟩, 17999, 9000000, true⟩ .ja .ja = .nein ∧
    voraussetzungen11 ⟨2026, 12, 29⟩ ⟨⟨240, 120, 60⟩, ⟨false, 0, 0⟩, 18000, 9000000, true⟩ .ja .ja = .ja := by
  decide

/-- **Frage:** Ihre Gemeinschaft in Österreich erfüllt die Zahlen, die Dauer und die Zweckbindung. Ob sie positiv zu Gesellschaft und
    Staat steht, ist noch nicht beurteilt. Kann sie anerkannt werden?
    **Antwort:** Das ist noch offen. Ohne diese Beurteilung steht die Voraussetzung nicht fest (§ 11 Z 3
    Bekenntnisgemeinschaftengesetz). Danach entscheidet außerdem das Anerkennungsgesetz von 1874. -/
theorem frage_grundeinstellung_offen :
    voraussetzungen11 ⟨2026, 12, 29⟩ ⟨⟨240, 120, 60⟩, ⟨false, 0, 0⟩, 18000, 9000000, true⟩ .offen .ja = .offen := by
  decide

/-- **Frage:** Sie erklären Ihren Austritt aus einer Bekenntnisgemeinschaft in Österreich schriftlich an die Gemeinschaft, nicht an die
    Bezirksverwaltungsbehörde. Sind Sie damit ausgetreten?
    **Antwort:** Das ist offen. Sicher wirksam ist die Erklärung vor der Bezirksverwaltungsbehörde (§ 8 Abs 1
    Bekenntnisgemeinschaftengesetz). Ob andere Wege genügen, regeln die Statuten der Gemeinschaft. -/
theorem frage_austritt_gegenueber_gemeinschaft :
    austrittVorBVB false = .offen ∧ austrittVorBVB true = .ja := by
  decide

/-- **Frage:** Ihre Gemeinschaft in Österreich hat eine unbedenkliche Lehre und Verfassung, aber der Bestand einer Kultusgemeinde ist
    nicht gesichert. Kann sie als Religionsgesellschaft anerkannt werden?
    **Antwort:** Nein. Errichtung und Bestand mindestens einer Kultusgemeinde müssen gesichert sein (§ 1 Z 2 Anerkennungsgesetz 1874).
    Ist das noch ungeklärt, bleibt auch die Antwort offen. -/
theorem frage_anerkennung_ohne_cultusgemeinde :
    anerkennung true ⟨.ja, .ja, .ja, .ja⟩ .nein .offen = .nein ∧ anerkennung true ⟨.ja, .ja, .ja, .ja⟩ .offen .offen = .offen := by
  decide

/-- **Frage:** Ihre Kultusgemeinde hat am 2. März 2026 eine Seelsorgerin bei der Landesbehörde angezeigt, und niemand hat etwas
    eingewendet. Darf sie ab 2. April 2026 angestellt werden?
    **Antwort:** Ja, was die Einwendungen betrifft. Die Behörde hatte dafür 30 Tage, also bis 1. April 2026. Die übrigen
    Voraussetzungen wie Staatsbürgerschaft und Gymnasium bleiben (§ 10 Anerkennungsgesetz 1874), und bei mehr als einer Gemeinde
    die Bestätigung durch den zuständigen Minister (§ 11). -/
theorem frage_seelsorge_ohne_einwendung :
    anstellungFrei ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩ false false = .offen ∧ anstellungFrei ⟨2026, 3, 2⟩ ⟨2026, 4, 2⟩ false false = .ja := by
  decide

/-- **Frage:** Die Anzeige Ihrer Kultusgemeinde ging am 10. März 2020 in Österreich ein, Einwendungen kamen keine. Durften Sie die
    Seelsorgerin am 12. Mai 2020 anstellen?
    **Antwort:** Das ist offen. Die Frist fiel in den Lockdown im Frühjahr 2020, und wie weit sie sich dadurch verlängert hat, ist
    nicht entschieden. Sicher frei war die Anstellung ab 19. Juni 2020. -/
theorem frage_seelsorge_fruehjahr_2020 :
    anstellungFrei ⟨2020, 3, 10⟩ ⟨2020, 5, 12⟩ false false = .offen ∧ anstellungFrei ⟨2020, 3, 10⟩ ⟨2020, 6, 19⟩ false false = .ja := by
  decide +kernel

/-- **Frage:** Eine Kultusgemeinde in Österreich will einen Seelsorger anstellen, der Staatsbürger ist, aber kein Gymnasium
    abgeschlossen hat. Geht das?
    **Antwort:** Nein. Verlangt sind die österreichische Staatsbürgerschaft und das abgeschlossene Gymnasium (§ 10
    Anerkennungsgesetz 1874). -/
theorem frage_seelsorger_ohne_gymnasium :
    seelsorgerBedingungErfuellt true false .ja = .nein ∧ seelsorgerBedingungErfuellt true true .ja = .ja := by
  decide

end AustrianLawLean.Fragen.Religionsgesellschaften
