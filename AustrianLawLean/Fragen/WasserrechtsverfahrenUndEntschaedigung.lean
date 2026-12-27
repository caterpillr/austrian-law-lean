import AustrianLawLean.WRG.Parteien102
import AustrianLawLean.WRG.Zustaendigkeit98
import AustrianLawLean.WRG.Bewilligung109
import AustrianLawLean.WRG.AnzeigeEntschaedigung114

/-!
# Fragen: Wasserrechtsverfahren und Entschädigung

Beispielfragen an die Module zum Wasserrechtsgesetz 1959, §§ 102 bis 117. Die Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.WasserrechtsverfahrenUndEntschaedigung

open AustrianLawLean.WRG.Parteien102 in
/-- **Frage:** Ihr Nachbar beantragt eine wasserrechtliche Bewilligung. Sind Sie als Nachbar automatisch Partei? **Antwort:** Nein. Partei sind Sie erst, wenn Ihre Rechte berührt werden können, etwa an Ihrem Grundwasser oder Ihrem Grundstück, oder wenn eine andere Gruppe des Gesetzes auf Sie zutrifft. -/
theorem frage_nachbar_partei :
    partei Person.niemand .bewilligung = .nein ∧ partei { Person.niemand with rechteBeruehrt := .ja } .bewilligung = .ja := by decide

open AustrianLawLean.WRG.Bewilligung109 in
/-- **Frage:** Eine bewilligte Leitung läuft ein Stück über Ihr Grundstück, und Sie haben im Verfahren nichts gesagt. Haben Sie damit eine Dienstbarkeit eingeräumt? **Antwort:** Nicht unbedingt. Ja, wenn die Beanspruchung für Sie unerheblich ist, niemand eine ausdrückliche Dienstbarkeit beantragt hat und nichts vereinbart wurde; dann gilt sie mit der Bewilligung als eingeräumt. Eine Entschädigung müssen Sie ohne Einigung binnen einem Jahr nach Fertigstellung der Anlage verlangen. -/
theorem frage_leitung_ueber_grundstueck :
    dienstbarkeitFingiert ⟨.ja, .ja, .nein, .nein, .nein, .nein⟩ = .ja ∧ dienstbarkeitFingiert ⟨.ja, .nein, .nein, .nein, .nein, .nein⟩ = .nein ∧
    dienstbarkeitFingiert ⟨.ja, .ja, .nein, .ja, .nein, .nein⟩ = .nein ∧ dienstbarkeitFingiert ⟨.ja, .ja, .nein, .nein, .ja, .nein⟩ = .nein ∧
    dienstbarkeitFingiert ⟨.ja, .ja, .nein, .nein, .nein, .ja⟩ = .nein ∧
    entschaedigungRechtzeitig ⟨2025, 3, 7⟩ ⟨2026, 3, 10⟩ none = .nein := by decide +kernel

open AustrianLawLean.WRG.Parteien102 in
/-- **Frage:** Sie dürfen in einem Gewässer fischen, und jemand will dort eine Anlage bauen. Können Sie die Bewilligung verhindern? **Antwort:** Nein. Sie können Maßnahmen zum Schutz der Fischerei verlangen, und für Vermögensnachteile gebührt eine Entschädigung. Haben Sie außerdem ein anderes Recht, das berührt wird, sind Sie voll Partei. -/
theorem frage_fischerei_einwenden :
    stellung { Person.niemand with fischereiberechtigt := .ja } .bewilligung ⟨.nein, .nein, .nein, .nein⟩ = some .parteiEingeschraenkt ∧
    einwendungsrecht .parteiEingeschraenkt = .nurFischereischutz ∧
    stellung { Person.niemand with fischereiberechtigt := .ja, rechteBeruehrt := .ja } .bewilligung ⟨.nein, .nein, .nein, .nein⟩ = some .partei := by decide

open AustrianLawLean.WRG.Zustaendigkeit98 in
/-- **Frage:** Ein großes Kraftwerk an der Donau läuft, und Sie vermuten Verstöße. Ist für die Kontrolle der Minister zuständig? **Antwort:** Nein. Die laufende Überwachung macht bei solchen Anlagen der Landeshauptmann. Der Minister entscheidet über die Bewilligung. -/
theorem frage_aufsicht_donau :
    behoerde { Sache.leer with donau := .ja, gewaesseraufsicht := .ja } = some .landeshauptmann ∧
    behoerde { Sache.leer with donau := .ja } = some .bundesminister := by decide

open AustrianLawLean.WRG.AnzeigeEntschaedigung114 AustrianLawLean.AVG.Fristen in
/-- **Frage:** Die Wasserrechtsbehörde setzt Ihnen eine zu niedrige Entschädigung fest (Bescheid zugestellt am 5. März 2026). Müssen Sie beim Verwaltungsgericht Beschwerde erheben? **Antwort:** Nein. Sie beantragen die Entscheidung beim Landesgericht, und zwar binnen zwei Monaten: am 5. Mai 2026 noch, am 6. Mai 2026 nicht mehr. -/
theorem frage_entschaedigung_zu_niedrig :
    beschwerdeAnVwgAusgeschlossen .ja = .ja ∧ gerichtRechtzeitig AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 5⟩ (tagNr 2026 5 5) = .ja ∧
    gerichtRechtzeitig AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 3, 5⟩ (tagNr 2026 5 6) = .nein := by decide +kernel

open AustrianLawLean.WRG.Bewilligung109 in
/-- **Frage:** Sie haben die Baufrist für Ihre Anlage zur Wassernutzung versäumt. Ist das Wasserrecht weg? **Antwort:** Ja, außer die Behörde sieht bei der Überprüfung davon ab. Vor Ablauf der Frist können Sie aus triftigen Gründen um Verlängerung ansuchen; danach ist es zu spät. -/
theorem frage_baufrist_versaeumt :
    erloschenBeiFristversaeumnis .ja .ja .nein = .ja ∧ erloschenBeiFristversaeumnis .ja .ja .ja = .nein ∧
    verlaengerung ⟨2026, 3, 5⟩ ⟨2026, 3, 5⟩ none .ja = .kannVerlaengert ∧ verlaengerung ⟨2026, 3, 6⟩ ⟨2026, 3, 5⟩ none .ja = .zuSpaet := by decide +kernel

open AustrianLawLean.WRG.AnzeigeEntschaedigung114 AustrianLawLean.AVG.Fristen in
/-- **Frage:** Sie haben ein Vorhaben angezeigt (am 2. März 2026), und die Behörde meldet sich drei Monate lang nicht. Dürfen Sie loslegen? **Antwort:** Nicht unbedingt. Ja, wenn für das Vorhaben das Anzeigeverfahren vorgesehen ist: Dann gilt die Bewilligung nach Fristablauf als erteilt. Für andere Vorhaben gibt es diese Fiktion nicht. -/
theorem frage_anzeige_ohne_antwort :
    stand114 AustrianLawLean.Grundlagen.Fristende.kalender2026 .ja ⟨2026, 3, 2⟩ none none (tagNr 2026 6 3) = .bewilligtFiktiv ∧
    stand114 AustrianLawLean.Grundlagen.Fristende.kalender2026 .nein ⟨2026, 3, 2⟩ none none (tagNr 2026 6 3) = .nichtAnzeigeverfahren := by decide +kernel

end AustrianLawLean.Fragen.WasserrechtsverfahrenUndEntschaedigung
