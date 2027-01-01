import AustrianLawLean.NOeStrG.Anrainer
import AustrianLawLean.BgldStrG.Anrainer
import AustrianLawLean.SbgStrG.Anrainer
import AustrianLawLean.SbgStrG.Einmuendungen

/-!
# Fragen: Nachbarn und Anrainer an Straßen in Niederösterreich, Burgenland und Salzburg

Beispielfragen an die Module `NOeStrG.Anrainer`, `BgldStrG.Anrainer` und `SbgStrG.Anrainer` (Widmung, Planungsgebiete, Pflichten der
Nachbarn, Anschlüsse, Strafen). Die Antworten gelten unter den Annahmen der Dateiköpfe und übernehmen Wertungen nur, wie der Aufrufer sie
nennt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenAnrainerOst

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Niederösterreich -/

open AustrianLawLean.NOeStrG.Anrainer in
/-- **Frage:** Gilt Ihr Privatweg in Niederösterreich heute als Gemeindestraße, wenn seit dem 10. Mai 1996 alle möglichen Leute darüber gehen?
    **Antwort:** Ja, wenn sie auch weiter gehen und für den Weg ein Verkehrsbedürfnis besteht, seit dem 10. Mai 2026. Haben Sie die Leute zwischendurch abgewiesen, beginnen die 30 Jahre in Niederösterreich neu. -/
theorem frage_noe_privatweg :
    istGemeindestrasse musterBenuetzung ⟨2026, 12, 26⟩ = some ja
      ∧ istGemeindestrasse musterBenuetzung ⟨2026, 5, 10⟩ = some ja
      ∧ istGemeindestrasse { musterBenuetzung with widersetzungen := [⟨2023, 6, 1⟩] } ⟨2026, 6, 1⟩ = some nein := by
  decide +kernel

open AustrianLawLean.NOeStrG.Anrainer in
/-- **Frage:** Dürfen Sie in Niederösterreich zubauen, wenn Ihr Grundstück im Planungsgebiet für eine Landesstraße liegt und auf Ihr Ersuchen seit sechs Wochen nichts kommt?
    **Antwort:** Nein, in Niederösterreich gilt Schweigen hier nicht als Zustimmung. Sie können bei der Behörde eine Ausnahmebewilligung beantragen. Anders ist es nur, wenn die Verordnung nicht mehr gilt oder Ihr Vorhaben nicht darunter fällt. -/
theorem frage_noe_planungsgebiet_schweigen :
    darfGebautWerden musterVerordnung musterVorhaben false ⟨2026, 3, 18⟩ = some nein
      ∧ behoerdeAnrufbar AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht
          AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 2, 3⟩ ⟨2026, 3, 18⟩ false = some ja := by
  decide +kernel

open AustrianLawLean.NOeStrG.Anrainer in
/-- **Frage:** Bekommen Sie in Niederösterreich nach dem Straßengesetz eine Vergütung, wenn Wasser von der Landesstraße Ihre Wiese dauerhaft schädigt?
    **Antwort:** Offen, denn Niederösterreich nennt die Vergütung nur für Arbeiten und Vorkehrungen, nicht für den Wasserabfluss. Den flächenmäßigen Abfluss müssen Sie dulden. Ansprüche nach anderem Recht sind nicht geprüft. -/
theorem frage_noe_wasser :
    duldungspflicht (.wasser true) = ja ∧ schadensfolge (.wasser true) true = .nichtGeregelt := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BgldStrG.Anrainer in
/-- **Frage:** Bekommen Sie im Burgenland Schadenersatz, wenn Straßenbauarbeiten die Nutzung Ihres Grundstücks wesentlich beeinträchtigen und niemanden ein Verschulden trifft?
    **Antwort:** Nein, im Burgenland gibt es ohne Verschulden Ersatz nur für Sachschäden an Bauwerken und für eine nicht bloß vorübergehende oder unerhebliche Beeinträchtigung Ihres Wassers. Gibt es solche Schäden, ersetzt Ihnen die Straßenverwaltung sie. -/
theorem frage_bgld_bauarbeiten :
    schadenersatz musterEinwirkung = nein
      ∧ schadenersatz { musterEinwirkung with sachschadenAnBauwerk := true } = ja := by
  decide

open AustrianLawLean.BgldStrG.Anrainer in
/-- **Frage:** Droht Ihnen im Burgenland eine Strafe, wenn Sie Ihre Regenrinne ohne Zustimmung weiterhin auf die Gemeindestraße ableiten?
    **Antwort:** Ja, im Burgenland sind bis zu 2.000 Euro möglich, solange Sie den Zustand aufrecht erhalten. Ist die Tat auch gerichtlich oder straßenpolizeilich zu ahnden, gilt diese Strafe nicht. -/
theorem frage_bgld_dachwasser :
    strafrahmen .verstoss34 { musterUmstaende with zustandAufrecht := true } ⟨2026, 1, 1⟩ = some (.bisEuro 2000)
      ∧ strafrahmen .verstoss34 musterUmstaende ⟨2026, 1, 1⟩ = some .nichtNach41 := by
  decide +kernel

open AustrianLawLean.BgldStrG.Anrainer in
/-- **Frage:** Dürfen Sie im Burgenland Ihr nicht eingezäuntes Feld bis an die Straße quer pflügen?
    **Antwort:** Nein, im Burgenland darf bis 4 m Abstand nur parallel zur Straße gepflügt werden. Für eingefriedete oder weiter entfernte Flächen sagt diese Vorschrift nichts. -/
theorem frage_bgld_pfluegen :
    pfluegenErlaubt false 300 false = some false ∧ pfluegenErlaubt false 500 false = none
      ∧ pfluegenErlaubt true 300 false = none := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgStrG.Anrainer in
/-- **Frage:** Müssen Sie es in Salzburg melden, wenn Sie versehentlich eine Leitplanke an einer Landesstraße beschädigen?
    **Antwort:** Ja, in Salzburg ist das unverzüglich der Polizei oder der Straßenverwaltung zu melden. Wer das unterlässt, muss mit bis zu 2.200 Euro Strafe rechnen. Ob nach anderen Gesetzen weitere Pflichten gelten, ist nicht geprüft. -/
theorem frage_sbg_leitplanke :
    strafbar44 .fahrlaessig nein ⟨2026, 1, 1⟩ = some ja ∧ strafbar44 .fahrlaessig ja ⟨2026, 1, 1⟩ = some nein
      ∧ hoechststrafe ja = some 2200 := by
  decide +kernel

open AustrianLawLean.SbgStrG.Einmuendungen in
/-- **Frage:** Muss das Land in Salzburg Ihrer neuen Zufahrt zu einer Landesstraße zustimmen, wenn sie weder den Straßenbau noch den
    Verkehr stört?
    **Antwort:** Innerhalb einer geschlossenen Ortschaft ja, wenn auch keine wesentlichen Nachteile für die Leistungsfähigkeit zu
    erwarten sind (§ 26 Abs 2, seit 23. Dezember 2026). Außerorts reicht das nicht: Die Aufschließung muss wirtschaftlich vertretbar
    nur über die Landesstraße möglich und der Verkehrsfluss uneingeschränkt stabil bleiben, und dann darf das Land zustimmen.
    Verweigert es, entscheidet auf Antrag die Straßenrechtsbehörde. -/
theorem frage_sbg_zufahrt :
    zustimmungVoraussetzungen musterAnschluss true ⟨2027, 1, 4⟩ = some ja
      ∧ zustimmungVoraussetzungen { musterAnschluss with nurUeberLandesstrasse := nein } false ⟨2027, 1, 4⟩ = some nein
      ∧ strassenrechtsbehoerdeEntscheidet ⟨2027, 1, 4⟩ true true = some true := by
  decide

end AustrianLawLean.Fragen.StrassenAnrainerOst
