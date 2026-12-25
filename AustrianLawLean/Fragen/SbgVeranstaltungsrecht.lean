import AustrianLawLean.SbgVAG.Bewilligung
import AustrianLawLean.SbgVAG.Staetten
import AustrianLawLean.SbgVAG.Verbote
import AustrianLawLean.SbgVAG.Strafen

/-!
# Fragen: Salzburger Veranstaltungsgesetz 2026 (Bewilligung, Stätten, Verbote, Strafen)

Beispielfragen an `SbgVAG.Bewilligung`, `SbgVAG.Staetten`, `SbgVAG.Verbote` und `SbgVAG.Strafen`. Die Antworten gelten im
Modell (Tatsachen als Eingaben, Lesarten in den Dateiköpfen) für öffentliche, unter das Gesetz fallende Veranstaltungen (§ 1;
private Feiern fallen nicht darunter) im Land Salzburg im Jahr 2027 in der am
25. Dezember 2026 geltenden Fassung. Alle Zahlen und Fälle sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgVeranstaltungsrecht

open AustrianLawLean.SbgVAG
open AustrianLawLean.Grundlagen.Wertung

/-- **Frage:** Sie führen einen Wanderzirkus, der aufs Umherziehen ausgerichtet ist und in Salzburg nur gelegentlich spielt. Ihre
technischen Anlagen können Menschen gefährden. Brauchen Sie eine Bewilligung der Salzburger Landesregierung?
    **Antwort:** Ja, außer Sie haben schon eine solche Bewilligung eines anderen Bundeslandes oder eine gleichwertige aus
der EU oder dem EWR. -/
theorem frage_zirkus_bewilligung :
    Bewilligung.bewilligungspflichtig Bewilligung.heute true true .ja = some .ja ∧
    Bewilligung.gesonderteBewilligungNoetig Bewilligung.heute .ja true false .nein = some .nein ∧
    Bewilligung.gesonderteBewilligungNoetig Bewilligung.heute .ja false true .ja = some .nein ∧
    Bewilligung.gesonderteBewilligungNoetig Bewilligung.heute .ja false false .nein = some .ja := by decide +kernel

/-- **Frage:** Sie wurden am 1. Juli 2022 und am 1. März 2025 wegen Verstößen gegen Veranstaltungsrecht bestraft. Die Salzburger
Behörde prüft am 15. Juni 2027 Ihren Antrag auf eine Bewilligung. Gelten Sie als zuverlässig?
    **Antwort:** Nein. Mehr als eine solche Strafe in den letzten fünf Jahren schließt die Zuverlässigkeit aus. Ab dem 2. Juli
2027 zählt die erste Strafe nicht mehr. Am 1. Juli 2027 ist das offen. -/
theorem frage_sbgvag_zweimal_bestraft :
    Bewilligung.persoenlich Bewilligung.heute
      { Bewilligung.beispielPerson with bestrafungen := [⟨.veranstaltungsrecht, ⟨2022, 7, 1⟩⟩, ⟨.veranstaltungsrecht, ⟨2025, 3, 1⟩⟩] } =
      some .nein ∧
    Bewilligung.mehrAlsEinmalBestraft ⟨2027, 7, 1⟩ false
      [⟨.veranstaltungsrecht, ⟨2022, 7, 1⟩⟩, ⟨.veranstaltungsrecht, ⟨2025, 3, 1⟩⟩] = .offen ∧
    Bewilligung.mehrAlsEinmalBestraft ⟨2027, 7, 2⟩ false
      [⟨.veranstaltungsrecht, ⟨2022, 7, 1⟩⟩, ⟨.veranstaltungsrecht, ⟨2025, 3, 1⟩⟩] = .nein := by decide +kernel

/-- **Frage:** Sie haben für Ihre Veranstaltung eine Bewilligung aus der Schweiz. In Salzburg ist die Veranstaltung
bewilligungspflichtig. Brauchen Sie trotzdem eine Salzburger Bewilligung?
    **Antwort:** Ja. Befreit sind Sie nur mit einer Bewilligung eines anderen österreichischen Bundeslandes oder mit einer
gleichwertigen aus der EU oder dem EWR. Die Schweiz gehört nicht dazu. -/
theorem frage_schweizer_bewilligung :
    Bewilligung.gesonderteBewilligungNoetig Bewilligung.heute .ja false false .ja = some .ja ∧
    Bewilligung.gesonderteBewilligungNoetig Bewilligung.heute .ja true false .ja = some .nein ∧
    Bewilligung.gesonderteBewilligungNoetig Bewilligung.heute .ja false true .ja = some .nein := by decide +kernel

/-- **Frage:** Sie wollen in Salzburg vier Spielautomaten nebeneinander fest in einem Raum aufstellen, der zu keinem Gasthaus
und keinem anderen Betrieb gehört. Brauchen Sie dafür eine genehmigte Veranstaltungsstätte?
    **Antwort:** Ja. Ohne Genehmigung gehen nur bis zu drei Automaten in räumlichem Zusammenhang. Ausgenommen ist auch die
übliche Aufstellung bei Veranstaltungen im Umherziehen. -/
theorem frage_vier_apparate :
    Staetten.genehmigungspflichtig Staetten.heute (.spielapparate 4 false) .nein .nein = some .ja ∧
    Staetten.genehmigungspflichtig Staetten.heute (.spielapparate 3 false) .nein .nein = some .nein ∧
    Staetten.genehmigungspflichtig Staetten.heute (.spielapparate 4 true) .nein .nein = some .nein := by decide +kernel

/-- **Frage:** Sie planen in Salzburg eine Spielhalle mit vier Münzautomaten, an denen man nichts gewinnen kann. Der Ort liegt
genau 500 m von einer Schule entfernt. Dürfen Sie die Spielhalle dort betreiben?
    **Antwort:** Offen. Spielhallen sind im Umkreis von 500 m um Schulen verboten. Ob genau 500 m noch dazugehören, sagt das
Gesetz nicht. -/
theorem frage_spielhalle_500m :
    Staetten.spielhallenVerbot Staetten.heute 4 500 = some .offen ∧
    Staetten.spielhallenVerbot Staetten.heute 4 499 = some .ja ∧
    Staetten.spielhallenVerbot Staetten.heute 4 501 = some .nein := by decide +kernel

/-- **Frage:** Sie führen in Salzburg ein Lokal. Dürfen Sie dort eine Schaumparty veranstalten, die jeder besuchen kann?
    **Antwort:** Nein. Schaum- und Styroporpartys sind in Salzburg verboten. -/
theorem frage_schaumparty :
    Verbote.darbietungVerboten Verbote.heute .schaumparty = some .ja ∧
    Verbote.darbietungVerboten Verbote.heute .styroporparty = some .ja := by decide +kernel

/-- **Frage:** Sie möchten in Salzburg einen Automaten aufstellen, an dem man Geld gewinnen oder verlieren kann. Er fällt nicht
unter das Glücksspielrecht und dient nicht der Ausspielung von Waren. Dürfen Sie ihn aufstellen?
    **Antwort:** Nein. Solche Geldspielapparate sind in Salzburg verboten. -/
theorem frage_geldspielautomat :
    Verbote.apparatVerboten Verbote.heute { Verbote.beispielFlipper with vermoegenswert := true } = some .ja := by decide +kernel

/-- **Frage:** Sie veranstalten im Juli 2027 in Salzburg ein Konzert ohne Mitwirkung des Salzburger Festspielfonds. Dürfen
Sie es als Teil der Salzburger Festspiele bewerben?
    **Antwort:** Nein. Diesen Namen dürfen nur Veranstaltungen des Festspielfonds und solche mit seiner Mitwirkung tragen. Zwischen
15. Juni und 15. September gibt es davon auch keine Ausnahme. -/
theorem frage_festspiele_juli :
    Verbote.bezeichnung [⟨2027, 7, 20⟩] false .ja .nein = some .verbotenOhneAusnahme ∧
    Verbote.bezeichnung [⟨2027, 7, 20⟩] true .ja .nein = some .frei := by decide +kernel

/-- **Frage:** Sie zeigen in Salzburg eine Revue zum ersten Mal. Es gibt Bedenken für Ruhe und Sicherheit, die auch Auflagen
nicht beseitigen können. Darf die Behörde die Revue deshalb untersagen?
    **Antwort:** Nein. Bei der Erstaufführung eines Films, einer Revue oder eines Varietés zählt dieser Grund nicht. Ein
gesetzliches Verbot oder eine ungeeignete Stätte können trotzdem zur Untersagung führen. -/
theorem frage_erstauffuehrung :
    Strafen.untersagen Strafen.heute { Strafen.beispielVorhaben with erstauffuehrung := true, gefaehrdung := .ja } = some .nein ∧
    Strafen.untersagen Strafen.heute { Strafen.beispielVorhaben with erstauffuehrung := true, verboten := .ja } = some .ja ∧
    Strafen.untersagen Strafen.heute { Strafen.beispielVorhaben with erstauffuehrung := true, staetteUngeeignet := .ja } =
      some .ja := by decide +kernel

/-- **Frage:** Sie stellen in Salzburg einen verbotenen Spielapparat auf. Droht Ihnen eine Haftstrafe?
    **Antwort:** Ja. Statt der Geldstrafe sind bis zu sechs Wochen Haft möglich. Die Geldstrafe liegt zwischen 1.500 und
22.000 Euro. -/
theorem frage_strafe_spielapparat :
    Strafen.rahmen Strafen.heute .j = some ⟨(some 150000, 2200000), 6⟩ := by
  rw [Strafen.sbgvag_strafrahmen_faelle]; rfl

end AustrianLawLean.Fragen.SbgVeranstaltungsrecht
