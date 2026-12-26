import AustrianLawLean.NOeStrG.Anrainer
import AustrianLawLean.BgldStrG.Anrainer
import AustrianLawLean.SbgStrG.Anrainer

/-!
# Fragen: Nachbarn und Anrainer an Straßen in Niederösterreich, Burgenland und Salzburg

Beispielfragen an die Module `NOeStrG.Anrainer`, `BgldStrG.Anrainer` und `SbgStrG.Anrainer` (Widmung, Planungsgebiete, Pflichten der
Nachbarn, Anschlüsse, Strafen). Die Antworten gelten im Modell (siehe Dateiköpfe) und übernehmen Wertungen nur, wie der Aufrufer sie
nennt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StrassenAnrainerOst

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Niederösterreich -/

open AustrianLawLean.NOeStrG.Anrainer in
/-- **Frage:** Über meinen Privatweg in Niederösterreich gehen seit dem 10. Mai 1996 alle möglichen Leute. Gilt er jetzt als Gemeindestraße?
    **Antwort:** Offen bzw. ja, je nach Tag: Nach 30 Jahren ununterbrochener Benützung durch einen nicht bestimmbaren Personenkreis und
    bei bejahtem Verkehrsbedürfnis ab dem 10. 5. 2026 ja (§ 7 Abs 1). Wer drei Jahre vorher die Leute abgewiesen hat, hat die Frist
    unterbrochen (VwGH 2004/05/0164): dann nein. Die Angaben zur Benützung sind hier angenommen. -/
theorem frage_noe_privatweg :
    istGemeindestrasse musterBenuetzung ⟨2026, 5, 10⟩ = some ja
      ∧ istGemeindestrasse musterBenuetzung ⟨2026, 5, 9⟩ = some offen
      ∧ istGemeindestrasse { musterBenuetzung with widersetzungen := [⟨2023, 6, 1⟩] } ⟨2026, 6, 1⟩ = some nein := by
  decide +kernel

open AustrianLawLean.NOeStrG.Anrainer in
/-- **Frage:** Mein Grundstück in Niederösterreich liegt im Landesstraßenplanungsgebiet. Ich habe um Zustimmung zu einem Zubau gebeten, seit sechs Wochen
    kommt nichts. Darf ich bauen?
    **Antwort:** Nein, solange die Verordnung gilt und das Vorhaben erfasst ist (nicht schon vorher anhängig, keine
    Flurverfassungsmaßnahme): Anders als beim Bauabstand nach § 13b gibt es in § 6 keine Zustimmung durch Schweigen. Sie können bei der
    Behörde um die Ausnahmebewilligung ansuchen (§ 6 Abs 4 Satz 3). Beispiel: Ersuchen am 3. 2. 2026, ab 18. 3. 2026 ist der Antrag
    möglich. -/
theorem frage_noe_schweigen :
    darfGebautWerden musterVerordnung musterVorhaben false ⟨2026, 3, 18⟩ = some nein
      ∧ behoerdeAnrufbar AustrianLawLean.Grundlagen.Fristende.Regel.zivilrecht
          AustrianLawLean.Grundlagen.Fristende.kalender2026 ⟨2026, 2, 3⟩ ⟨2026, 3, 18⟩ false = some ja := by
  decide +kernel

open AustrianLawLean.NOeStrG.Anrainer in
/-- **Frage:** Das Wasser von der Landesstraße in Niederösterreich läuft auf meine Wiese und richtet bleibende Schäden an. Bekomme ich nach dem
    Straßengesetz eine Vergütung?
    **Antwort:** Offen. Den flächenmäßigen Abfluss müssen Sie dulden (§ 14 Abs 2 Z 3); die Vergütungsregel in § 14 Abs 4 nennt nur
    Arbeiten und Vorkehrungen, nicht den Wasserabfluss. Ansprüche nach anderem Recht prüft das Modell nicht. -/
theorem frage_noe_wasser :
    duldungspflicht (.wasser true) = ja ∧ schadensfolge (.wasser true) true = .nichtGeregelt := by
  decide

/-! ## Burgenland -/

open AustrianLawLean.BgldStrG.Anrainer in
/-- **Frage:** Die Straßenbauarbeiten vor meinem Haus im Burgenland beeinträchtigen die Nutzung wesentlich. Bekomme ich Schadenersatz,
    obwohl niemand etwas falsch gemacht hat?
    **Antwort:** Nein, außer es gibt Sachschäden an Bauwerken oder die Nutzung von Grund- oder Quellwasser ist weder bloß vorübergehend
    noch unerheblich beeinträchtigt (§ 34 Abs 6); dann nur, soweit es um diese Schäden geht. Angenommen ist hier: wesentliche Beeinträchtigung, kein Verschulden. -/
theorem frage_bgld_bauarbeiten :
    schadenersatz musterEinwirkung = nein
      ∧ schadenersatz { musterEinwirkung with sachschadenAnBauwerk := true } = ja := by
  decide

open AustrianLawLean.BgldStrG.Anrainer in
/-- **Frage:** Ich habe die Regenrinne meines Daches im Burgenland auf die Gemeindestraße geleitet und lasse es so. Droht eine Strafe?
    **Antwort:** Ja, bis zu 2.000 Euro, wenn das gegen § 34 verstößt (angenommen: ohne Zustimmung), der Zustand aufrecht erhalten wird und
    die Tat nicht gerichtlich oder straßenpolizeilich zu ahnden ist (§ 34 Abs 1, § 41 lit h). -/
theorem frage_bgld_dachwasser :
    strafrahmen .verstoss34 { musterUmstaende with zustandAufrecht := true } ⟨2026, 1, 1⟩ = some (.bisEuro 2000)
      ∧ strafrahmen .verstoss34 musterUmstaende ⟨2026, 1, 1⟩ = some .nichtNach41 := by
  decide +kernel

open AustrianLawLean.BgldStrG.Anrainer in
/-- **Frage:** Ich habe im Burgenland nicht eingezäunte Felder an der Straße. Darf ich quer zur Straße pflügen?
    **Antwort:** Nein, innerhalb von 4 m nur parallel (§ 34 Abs 5). Weiter entfernt oder eingefriedet sagt diese Vorschrift nichts. -/
theorem frage_bgld_pfluegen :
    pfluegenErlaubt false 300 false = some false ∧ pfluegenErlaubt false 500 false = none
      ∧ pfluegenErlaubt true 300 false = none := by
  decide

/-! ## Salzburg -/

open AustrianLawLean.SbgStrG.Anrainer in
/-- **Frage:** Ich habe in Salzburg beim Zurücksetzen versehentlich eine Leitplanke an einer Landesstraße beschädigt. Muss ich das
    melden?
    **Antwort:** Ja, wenn die Beschädigung nur fahrlässig war: Unterbleibt die unverzügliche Meldung bei der Bundespolizei oder der
    Straßenverwaltung, ist das eine Verwaltungsübertretung mit Geldstrafe bis 2.200 Euro (§ 44 Abs 1). Pflichten nach der StVO prüft
    das Modell nicht. -/
theorem frage_sbg_leitplanke :
    strafbar44 .fahrlaessig nein ⟨2026, 1, 1⟩ = some ja ∧ strafbar44 .fahrlaessig ja ⟨2026, 1, 1⟩ = some nein
      ∧ hoechststrafe ja = some 2200 := by
  decide +kernel

open AustrianLawLean.SbgStrG.Anrainer in
/-- **Frage:** Eine neue Zufahrt in eine Salzburger Landesstraße: Muss die Landesstraßenverwaltung zustimmen, wenn der Verkehr nicht
    beeinträchtigt wird?
    **Antwort:** Ja, wenn auch die Interessen des Straßenbaus nicht beeinträchtigt werden (§ 26 Abs 2). Ob das so ist, ist eine Wertung;
    steht sie noch offen, bleibt auch die Antwort offen. -/
theorem frage_sbg_zufahrt :
    zustimmungZuErteilen nein nein ⟨2026, 1, 1⟩ = some ja ∧ zustimmungZuErteilen nein offen ⟨2026, 1, 1⟩ = some offen := by
  decide +kernel

end AustrianLawLean.Fragen.StrassenAnrainerOst
