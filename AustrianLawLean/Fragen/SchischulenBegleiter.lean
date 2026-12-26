import AustrianLawLean.SbgSSchG.Begleiter
import AustrianLawLean.SbgSSchG.Ausbildung
import AustrianLawLean.KtnSSchG.Ausbildung
import AustrianLawLean.KtnSSchG.Gesellschaft
import AustrianLawLean.KtnSSchG.Aufsicht

/-!
# Fragen: Schibegleiter, Ausbildung und Aufsicht in Salzburg und Kärnten

Beispielfragen an die Module `SbgSSchG/Begleiter.lean`, `SbgSSchG/Ausbildung.lean`, `KtnSSchG/Ausbildung.lean`,
`KtnSSchG/Gesellschaft.lean` und `KtnSSchG/Aufsicht.lean`. Die Antworten gelten im Modell zu den Schischulgesetzen in der
Fassung vom 26. Dezember 2026 (siehe Dateikopf der Module, besonders die als Lesart markierten Stellen). Keine
Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchischulenBegleiter

open AustrianLawLean.Grundlagen.Wertung.Wertung

open SbgSSchG.Begleiter in
/-- **Frage:** Sie führen in Salzburg als Schibegleiter gegen Entgelt 14 Gäste auf einer markierten Piste. Geht das?
    **Antwort:** Offen. Bis zwölf Gäste ist es zulässig. 13 bis 15 sind nur ausnahmsweise und kurzfristig erlaubt, wenn besondere Gründe vorliegen; ob das hier so ist, muss beurteilt werden. -/
theorem frage_sbg_vierzehn_gaeste :
    gruppeZulaessig ⟨2026, 1, 10⟩ .piste 14 offen offen offen = some offen ∧
    gruppeZulaessig ⟨2026, 1, 10⟩ .piste 14 ja ja offen = some ja := by decide

open SbgSSchG.Begleiter in
/-- **Frage:** Sie sind in Salzburg Schibegleiter mit Alpinlehrgang, ohne Schiführerprüfung. Dürfen Sie mit Gästen eine Abfahrt abseits des Pistenbereichs machen, die nicht in der Nähe einer markierten Piste verläuft?
    **Antwort:** Nein. Mit dem Alpinlehrgang allein dürfen Sie nur auf markierten Pisten und auf bestimmten Abfahrten in deren Nähe führen. Weitergehende Schitouren richten sich nach dem Bergsportführergesetz. -/
theorem frage_sbg_abseits :
    gelaendeZulaessig ⟨2026, 1, 10⟩ true .darueberHinaus = some nein := by decide

open SbgSSchG.Begleiter in
/-- **Frage:** Ihr letzter Fortbildungskurs als Schibegleiter in Salzburg war am 1. März 2023. Ist die Pflicht im Sommer 2026 noch erfüllt?
    **Antwort:** Offen. Bis 1. März 2026 war sie erfüllt. Danach lässt der Text ‚mindestens alle drei Jahre‘ offen, ob nach Kalenderjahren gezählt wird; ab 2027 ist sie nicht mehr erfüllt, außer die Behörde hat um ein Jahr aufgeschoben oder Sie haben auch eine Schischulbewilligung. -/
theorem frage_sbg_kurs :
    fortbildung ⟨2023, 3, 1⟩ ⟨2026, 7, 1⟩ false false = some (.erfuellt offen) := by decide

open SbgSSchG.Ausbildung in
/-- **Frage:** Sie haben vor der staatlichen Schilehrerausbildung in Salzburg schon zwei Saisonen unterrichtet. Kann Ihnen das die ganzen sechs Monate Praxis während der Ausbildung ersparen?
    **Antwort:** Nein. Nachgesehen werden höchstens vier Monate; mindestens zwei Monate müssen Sie während der Ausbildung an einer inländischen Schischule arbeiten. -/
theorem frage_sbg_praxis_ganz :
    praxisErbracht ⟨2026, 1, 10⟩ 0 12 ja = some nein ∧ praxisErbracht ⟨2026, 1, 10⟩ 2 12 ja = some ja := by decide

open SbgSSchG.Ausbildung in
/-- **Frage:** Sie werden am 1. März 2026 16 Jahre alt. Dürfen Sie in Salzburg an diesem Tag zur Landesschilehrer-Anwärterprüfung antreten, was Ihr Alter betrifft?
    **Antwort:** Ja. Ab dem 16. Geburtstag ist das Alter erreicht. -/
theorem frage_sbg_anwaerter : alterAnwaerterpruefung ⟨2010, 3, 1⟩ ⟨2026, 3, 1⟩ = some true := by decide

open KtnSSchG.Ausbildung in
/-- **Frage:** Ihr Kind ist 15 und fährt sehr gut Schi. Kann es in Kärnten den Lehrgang zum Schilehrer besuchen und noch mit 15 zur Abschlussprüfung antreten?
    **Antwort:** Nein. Zum Lehrgang darf es mit 15, wenn es die EU-Staatsbürgerschaft oder eine gleichgestellte hat und seine Fertigkeiten einen Abschluss erwarten lassen; zur Abschlussprüfung erst ab dem 16. Geburtstag. -/
theorem frage_ktn_fuenfzehn :
    zulassungLehrgang ⟨2011, 6, 1⟩ ⟨2026, 12, 1⟩ true ja = some ja ∧
    zulassungAbschlusspruefung ⟨2011, 6, 1⟩ ⟨2027, 2, 1⟩ true true ja = some nein := by decide

open KtnSSchG.Ausbildung in
/-- **Frage:** Sie waren sechs Jahre Geschäftsführer einer GmbH. Müssen Sie in Kärnten für die Unternehmerprüfung trotzdem den Lehrgang besuchen?
    **Antwort:** Nein. Mindestens fünf Jahre als Geschäftsführer einer GmbH ersetzen den Lehrgang. Ob damit auch die Abschlussprüfung entfällt, sagt der Text nicht. -/
theorem frage_ktn_gmbh : ersatzNachweis ⟨2026, 1, 1⟩ false false 72 0 = some ja := by decide

open KtnSSchG.Gesellschaft in
/-- **Frage:** Ihre GmbH will in Kärnten eine Schischule betreiben. Der Geschäftsführer gehört dem vertretungsbefugten Organ an und erfüllt die persönlichen Voraussetzungen, hat aber keine Anordnungsbefugnis. Reicht das?
    **Antwort:** Nein. Nach der Lesart des Modells braucht auch ein Organmitglied eine seiner Verwendung entsprechende Anordnungsbefugnis. -/
theorem frage_ktn_gmbh_befugnis :
    geschaeftsfuehrerGenuegt ⟨2026, 1, 1⟩ ⟨.organ, true, nein, ja⟩ = some nein := by decide

open KtnSSchG.Aufsicht in
/-- **Frage:** Sie sind deutsche Staatsbürgerin oder deutscher Staatsbürger und wollen in Kärnten Aufsichtsorgan für den Schiunterricht werden. Geht das nach dem Gesetz?
    **Antwort:** Nein. Das Kärntner Gesetz verlangt dafür die österreichische Staatsbürgerschaft. Ob Unionsrecht etwas anderes verlangt, prüft das Modell nicht. -/
theorem frage_ktn_organ_eu :
    voraussetzungen ⟨2026, 1, 1⟩ { beispielBewerber with oesterreicher := false } = some nein := by decide

open KtnSSchG.Aufsicht in
/-- **Frage:** Eine Person wurde zu fünf Monaten Freiheitsstrafe wegen eines Vergehens gegen die körperliche Unversehrtheit verurteilt. Ist sie in Kärnten als Aufsichtsorgan schon deshalb ausgeschlossen?
    **Antwort:** Nein. Der zwingende Ausschluss greift erst ab sechs Monaten, außer bei Verbrechen gegen Leib und Leben oder Taten gegen fremdes Vermögen. Die Verlässlichkeit wird trotzdem geprüft. -/
theorem frage_ktn_fuenf_monate :
    schliesstAus ⟨false, false, 5, false, ja⟩ = nein := by decide

end AustrianLawLean.Fragen.SchischulenBegleiter
