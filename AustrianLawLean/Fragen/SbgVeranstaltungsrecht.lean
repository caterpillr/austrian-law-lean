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

/-- **Frage:** Braucht ein Wanderzirkus, der in Salzburg nur gelegentlich spielt und mit technischen Anlagen arbeitet, die
Menschen gefährden können, eine Bewilligung der Landesregierung?
    **Antwort:** Ja, in Salzburg gilt er als im Umherziehen abgehalten, weil das Unternehmen seiner Art nach darauf abgestellt ist (§ 4 Abs 2),
    und verwendet betriebstechnische Einrichtungen, die Leben und Gesundheit gefährden können (§ 4 Abs 1). Keine eigene Salzburger Bewilligung braucht, wer die eines anderen Bundeslandes oder eine gleichwertige aus
    der EU oder dem EWR hat (§ 6 Abs 5). -/
theorem frage_zirkus_bewilligung :
    Bewilligung.bewilligungspflichtig Bewilligung.heute true true .ja = some .ja := by decide +kernel

/-- **Frage:** Jemand wurde am 1. Juli 2022 und am 1. März 2025 wegen Übertretungen veranstaltungsrechtlicher Bestimmungen bestraft.
Die Behörde in Salzburg beurteilt den Antrag am 15. Juni 2027. Ist die Person zuverlässig genug für eine Bewilligung?
    **Antwort:** Nein, in Salzburg schließt mehr als eine solche Bestrafung innerhalb der letzten fünf Jahre die Zuverlässigkeit aus
    (§ 6 Abs 3 lit b). Das Modell rechnet vom Tag der Beurteilung zurück; bei einer Beurteilung ab Juli 2027 zählt die erste
    Bestrafung nicht mehr. -/
theorem frage_zweimal_bestraft :
    Bewilligung.persoenlich Bewilligung.heute
      { Bewilligung.beispielPerson with bestrafungen := [⟨.veranstaltungsrecht, ⟨2022, 7, 1⟩⟩, ⟨.veranstaltungsrecht, ⟨2025, 3, 1⟩⟩] } =
      some .nein := by decide +kernel

/-- **Frage:** Sie haben für Ihre Veranstaltung eine Bewilligung aus der Schweiz. In Salzburg ist sie bewilligungspflichtig. Brauchen Sie trotzdem
eine Salzburger Bewilligung?
    **Antwort:** Ja, § 6 Abs 5 nennt in Salzburg nur Bewilligungen anderer Bundesländer und gleichwertige Bewilligungen aus der EU oder dem EWR,
    nicht solche aus der Schweiz. -/
theorem frage_schweizer_bewilligung :
    Bewilligung.gesonderteBewilligungNoetig Bewilligung.heute false false .ja = some .ja := by decide +kernel

/-- **Frage:** Sie stellen vier Spielautomaten nebeneinander in einem Raum auf, der weder zu einem Gastgewerbe noch zu einer anderen
Betriebsstätte gehört, fest und nicht im Umherziehen. Brauchen Sie in Salzburg dafür eine genehmigte Veranstaltungsstätte?
    **Antwort:** Ja, in Salzburg sind nur bis zu drei Spielapparate in räumlichem Zusammenhang oder die im Umherziehen übliche
    Aufstellung genehmigungsfrei (§ 17 Abs 2 lit c). Ob das Lokal
    zudem eine Spielhalle in der Verbotszone ist, richtet sich nach § 18 Abs 3. -/
theorem frage_vier_apparate :
    Staetten.genehmigungspflichtig Staetten.heute (.spielapparate 4 false) .nein .nein = some .ja := by decide +kernel

/-- **Frage:** Eine Spielhalle mit vier Automaten, in die man Münzen einwirft, aber nichts gewinnen kann, liegt genau 500 m von einer
Schule. Ist der Ort gesperrt?
    **Antwort:** Offen. In Salzburg ist die Spielhalle im Umkreis von 500 m (§ 18 Abs 3) verboten; ob genau 500 m dazugehören, sagt der Text
    nicht. Geldspielapparate, die weder dem Glücksspielgesetz noch dem Salzburger Glücksspielautomatengesetz unterliegen, wären außerdem
    schon nach § 22 Abs 1 lit b verboten (ausgenommen Warenausspielungen). -/
theorem frage_spielhalle_500m :
    Staetten.spielhallenVerbot Staetten.heute 4 500 = some .offen := by decide +kernel

/-- **Frage:** Darf ein Lokal in Salzburg eine allgemein zugängliche Schaumparty veranstalten?
    **Antwort:** Nein, in Salzburg sind Schaum- und Styroporparties verboten (§ 22 Abs 1 lit c). Eine private Feier mit geladenen Gästen ist
    keine öffentliche Veranstaltung im Sinn des § 1 und wird hier nicht beurteilt. -/
theorem frage_schaumparty : Verbote.darbietungVerboten Verbote.heute .schaumparty = some .ja := by decide +kernel

/-- **Frage:** Dürfen Sie in Salzburg einen Automaten aufstellen, an dem man Geld gewinnen oder verlieren kann und der nicht unter das
Glücksspielrecht fällt?
    **Antwort:** Nein, in Salzburg ist er als Geldspielapparat verboten (§ 22 Abs 1 lit b, Abs 2). Ausgenommen wären nur
    Warenausspielungen nach § 4 Abs 3 GSpG. -/
theorem frage_geldspielautomat :
    Verbote.apparatVerboten Verbote.heute { Verbote.beispielFlipper with vermoegenswert := true } = some .ja := by decide +kernel

/-- **Frage:** Dürfen Sie Ihr Konzert im Juli 2027 als Teil der Salzburger Festspiele bewerben, ohne Mitwirkung des Festspielfonds?
    **Antwort:** Nein, in Salzburg ist die Bezeichnung verboten, und zwischen 15. Juni und 15. September scheidet auch eine Ausnahme der
    Landesregierung aus (§ 24 Abs 1). -/
theorem frage_festspiele_juli :
    Verbote.bezeichnung [⟨2027, 7, 20⟩] false .ja .nein = some .verbotenOhneAusnahme := by decide +kernel

/-- **Frage:** Die Erstaufführung einer Revue löst Bedenken aus, die auch Auflagen nicht beseitigen könnten. Darf die Behörde in Salzburg sie
deswegen nach § 15 untersagen?
    **Antwort:** Nein, in Salzburg darf die Erstaufführung eines Films, einer Revue oder eines Varietés nicht wegen der Gefährdung (§ 15 Abs 1
    lit c) untersagt werden (§ 15 Abs 3). Verbote nach § 22 und eine ungeeignete Stätte gelten weiter. -/
theorem frage_erstauffuehrung :
    Strafen.untersagen Strafen.heute { Strafen.beispielVorhaben with erstauffuehrung := true, gefaehrdung := .ja } = some .nein := by
  decide +kernel

/-- **Frage:** Droht Ihnen in Salzburg beim Aufstellen eines verbotenen Spielapparats eine Freiheitsstrafe?
    **Antwort:** Ja, in Salzburg kann statt der Geldstrafe von 1.500 bis 22.000 Euro eine Freiheitsstrafe bis zu sechs Wochen verhängt werden,
    bei erschwerenden Umständen auch beides (§ 30 Abs 1 lit j, Abs 2). Unter welchen Voraussetzungen eine Freiheitsstrafe verhängt
    oder die Mindeststrafe unterschritten werden darf, regelt das Verwaltungsstrafgesetz (§§ 11, 20 VStG). -/
theorem frage_strafe_spielapparat :
    Strafen.rahmen Strafen.heute .j = some ⟨(some 150000, 2200000), 6⟩ := by
  rw [Strafen.strafrahmen_faelle]; rfl

end AustrianLawLean.Fragen.SbgVeranstaltungsrecht
