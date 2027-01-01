import AustrianLawLean.UrhG.Schutzdauer
import AustrianLawLean.UrhG.Nutzung
import AustrianLawLean.UrhG.Bildnis
import AustrianLawLean.MedienG.Impressum
import AustrianLawLean.MedienG.Gegendarstellung

/-!
# Fragen: Urheber-, Bild- und Medienrecht

Beispielfragen an die Module von AP 30 (Urheberrechtsgesetz, Mediengesetz, E-Commerce-Gesetz). Die
Antworten gelten im Modell (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Urheberrecht

/-! ## Schutzfristen -/

open UrhG.Schutzdauer in
/-- **Frage:** Eine Schriftstellerin ist 1955 gestorben. Sind ihre Romane im Jahr 2026 noch
    urheberrechtlich geschützt?
    **Antwort:** Nein, das Urheberrecht endet siebzig Jahre nach dem Tod (§ 60 Abs 1 UrhG); das Todesjahr
    zählt nicht mit (§ 64), der Schutz endete also mit Ablauf des Jahres 2025. Bei einem Tod im Jahr 1956
    wäre es noch bis Ende 2026 geschützt. -/
theorem roman_2026 :
    geschuetzt 2026 1955 dauerWerk = false ∧ geschuetzt 2026 1956 dauerWerk = true := by
  decide

open UrhG.Schutzdauer in
/-- **Frage:** Mein Großvater hat 1970 ein einfaches Foto aufgenommen, das nie veröffentlicht wurde.
    Ist es im Jahr 2026 noch geschützt?
    **Antwort:** Nein, das Schutzrecht an Lichtbildern erlischt fünfzig Jahre nach der Aufnahme (§ 74
    Abs 6 UrhG), also mit Ablauf des Jahres 2020. Würde es 1980 veröffentlicht, wäre es bis Ende 2030
    geschützt. Das gilt für das einfache Lichtbild, nicht für ein Lichtbildwerk (das hat siebzig Jahre
    nach dem Tod). -/
theorem foto_1970 :
    geschuetzt 2026 1970 dauerLichtbild = false ∧ geschuetzt 2020 1970 dauerLichtbild = true ∧
    endeLichtbild 1970 (some 1980) = 2030 := by
  decide

/-! ## Kopieren und Zitieren -/

open UrhG.Nutzung in
/-- **Frage:** Darf ich eine Datei, die ich rechtmäßig gekauft habe, für mich privat auf mein Handy
    kopieren? Und wenn ich sie von einer offensichtlich illegalen Tauschbörse lade?
    **Antwort:** Ja, die einzelne Privatkopie einer natürlichen Person auf einem anderen Träger als
    Papier ist nach § 42 Abs 4 UrhG zulässig; aus einer offensichtlich rechtswidrig öffentlich
    zugänglich gemachten Vorlage aber nein (§ 42 Abs 5). **Annahmen:** Bei der rechtmäßig gekauften Datei ist die Vorlage nicht
    offensichtlich rechtswidrig (`vorlageOffensichtlichRechtswidrig := .nein`), bei der offensichtlich illegalen Tauschbörse ist
    sie es (`.ja`); ohne diese Entscheidung bliebe das Ergebnis `abs5Offen` (nicht entschieden), weder „zulässig“ noch „unzulässig“. -/
theorem privatkopie_handy :
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .nein } = .zulaessigAbs4 ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat, vorlageOffensichtlichRechtswidrig := .ja } = .keineSchrankeAbs5 ∧
    pruefePrivatkopie { traeger := .andere, gebrauch := .privat } = .abs5Offen := by
  decide

open UrhG.Nutzung in
/-- **Frage:** Unsere Lehrerin kopiert für die Klasse mit 25 Schülern einen Zeitschriftenartikel in 25
    Stück auf Papier. Darf sie das auch mit dem Arbeitsheft des Schulbuchverlags machen?
    **Antwort:** Ja für den Artikel (§ 42 Abs 6 UrhG: Vervielfältigung in der für die Klasse
    erforderlichen Anzahl, im gerechtfertigten Umfang); nein für das Arbeitsheft, denn Werke, die ihrer
    Beschaffenheit und Bezeichnung nach zum Schul- oder Unterrichtsgebrauch bestimmt sind, sind
    ausgenommen. -/
theorem lehrerin_kopiert :
    pruefeSchulgebrauch { bildungseinrichtung := true, zweckUnterricht := true, anzahl := 25, erforderlicheAnzahl := 25, umfangGerechtfertigt := true, traeger := .papier, computerprogramm := false } = .zulaessigAbs6 ∧
    pruefeSchulgebrauch { bildungseinrichtung := true, zweckUnterricht := true, anzahl := 25, erforderlicheAnzahl := 25, umfangGerechtfertigt := true, traeger := .papier, computerprogramm := false, fuerSchulgebrauchBestimmt := true } = .schulgebrauchswerkAusgenommen := by
  decide

open UrhG.Nutzung in
/-- **Frage:** Ich schreibe eine Rezension und zitiere drei Sätze aus dem veröffentlichten Buch, um mich
    damit auseinanderzusetzen. Darf ich das? Und darf ich ein fremdes Foto aus dem Buch nur zur
    Illustration meines Beitrags übernehmen?
    **Antwort:** Ja für das Zitat (§ 42f Abs 1 UrhG: veröffentlichtes Werk, Zweck des Zitats, Umfang
    durch den Zweck gerechtfertigt). Nein für das bloß illustrierende Foto: ihm fehlt der Zitatzweck
    (nach OGH RS0124069 genügt die Illustration nicht), im Modell ist `zitatzweck` dann false. -/
theorem rezension_zitat :
    pruefeZitat ⟨true, true, true⟩ = .zulaessigAbs1 ∧
    pruefeZitat ⟨true, false, true⟩ = .keinZitatzweck := by
  decide

/-! ## Bildnisschutz -/

open UrhG.Bildnis in
/-- **Frage:** Ein Verein stellt ein Foto von mir, auf dem ich beim Feiern sehr unvorteilhaft aussehe,
    ohne meine Zustimmung auf seine öffentliche Website. Darf er das?
    **Antwort:** Nein, wenn dadurch meine berechtigten Interessen verletzt werden (§ 78 Abs 1 UrhG;
    ob das so ist, ist eine Wertung, hier angenommen: ja). Hätte ich zugestimmt und deckt die Zustimmung
    Zweck und Rahmen, ist es nicht verboten (OGH RS0078128). -/
theorem foto_auf_website :
    pruefe { oeffentlich := true, abgebildeterLebt := true, verfahrensverwendung := .nein, geschuetzterAngehoeriger := false, interessenAbgebildeterVerletzt := true }
      = .verboten ∧
    pruefe { oeffentlich := true, abgebildeterLebt := true, verfahrensverwendung := .nein, geschuetzterAngehoeriger := false, interessenAbgebildeterVerletzt := true, zustimmungDeckt := true } = .zugestimmt := by
  decide

/-! ## Impressum und Gegendarstellung -/

open MedienG.Impressum in
/-- **Frage:** Ich betreibe eine private Website über meine Hobbys, ohne Berichterstattung oder
    politischen Inhalt. Muss ich eine „Blattlinie“ veröffentlichen und meine Beteiligungen angeben?
    **Antwort:** Nein, bei einer Website, die nur den persönlichen Lebensbereich darstellt und nicht
    geeignet ist, die öffentliche Meinungsbildung zu beeinflussen, sind nur Name, gegebenenfalls
    Unternehmensgegenstand und Wohnort oder Sitz anzugeben (§ 25 Abs 5 MedienG). Betreibt jemand eine
    Website mit meinungsbildendem Inhalt, gilt die volle Offenlegung samt Blattlinie. -/
theorem private_website :
    (offenlegung .website false).map (·.contains .blattlinie) = some false ∧
    (offenlegung .website true).map (·.contains .blattlinie) = some true := by
  decide

open MedienG.Gegendarstellung in
/-- **Frage:** Eine Zeitung hat am 4. Dezember 2026 über mich einen unwahren Satz verbreitet („Er hat
    seine Firma 2025 verkauft“, überprüfbar, ich bin direkt betroffen). Mein Begehren auf
    Gegendarstellung langt am 4. Februar 2027 bei der Redaktion ein. Hat die Frist noch gehalten? Und
    am 5. Februar 2027?
    **Antwort:** Ja am 4. Februar 2027 (zwei Monate nach Ablauf des Tages der Veröffentlichung, § 11 Abs
    1 Z 10 MedienG, Fristende nach § 902 Abs 2 ABGB); nein am 5. Februar 2027, da zu spät. Ob die
    Gegendarstellung inhaltlich wahr ist, entscheidet sich nach § 11 Abs 1 Z 4, nicht nach der Frist. -/
theorem gegendarstellung_frist :
    pruefe { periodischesMedium := true, pruefbar := true, nichtBlossMeinung := true, nichtBlossAllgemeinBetroffen := true } ⟨2026, 12, 4⟩ ⟨2027, 2, 4⟩ [] = .anspruch ∧
    pruefe { periodischesMedium := true, pruefbar := true, nichtBlossMeinung := true, nichtBlossAllgemeinBetroffen := true } ⟨2026, 12, 4⟩ ⟨2027, 2, 5⟩ [] = .ausgeschlossen .verspaetet := by
  decide

end AustrianLawLean.Fragen.Urheberrecht
