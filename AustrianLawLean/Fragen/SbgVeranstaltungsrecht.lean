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
    **Antwort:** Ja: Er gilt als im Umherziehen abgehalten, weil das Unternehmen seiner Art nach darauf abgestellt ist (§ 4 Abs 2),
    und verwendet betriebstechnische Einrichtungen, die Leben und Gesundheit gefährden können (§ 4 Abs 1). -/
theorem frage_zirkus_bewilligung :
    Bewilligung.bewilligungspflichtig Bewilligung.heute true true .ja = some .ja := by decide +kernel

/-- **Frage:** Ich bin vor knapp fünf Jahren und vor zwei Jahren wegen Übertretungen veranstaltungsrechtlicher Bestimmungen bestraft
worden. Bekomme ich 2027 eine Bewilligung?
    **Antwort:** Nein: Mehr als eine solche Bestrafung innerhalb der letzten fünf Jahre schließt die Zuverlässigkeit aus (§ 6
    Abs 3 lit b). Das Modell rechnet vom Tag der Beurteilung zurück. -/
theorem frage_zweimal_bestraft :
    Bewilligung.persoenlich Bewilligung.heute
      { Bewilligung.beispielPerson with bestrafungen := [⟨.veranstaltungsrecht, ⟨2022, 7, 1⟩⟩, ⟨.veranstaltungsrecht, ⟨2025, 3, 1⟩⟩] } =
      some .nein := by decide +kernel

/-- **Frage:** Ich habe eine Bewilligung für diese Veranstaltung aus der Schweiz. Brauche ich in Salzburg trotzdem eine?
    **Antwort:** Ja: § 6 Abs 5 nennt nur Bewilligungen anderer Bundesländer und gleichwertige Bewilligungen aus der EU oder dem EWR,
    nicht solche aus der Schweiz. -/
theorem frage_schweizer_bewilligung :
    Bewilligung.gesonderteBewilligungNoetig Bewilligung.heute false false .ja = some .ja := by decide +kernel

/-- **Frage:** Ich stelle vier Spielautomaten nebeneinander in einem Raum auf, der weder zu einem Gastgewerbe noch zu einer anderen
Betriebsstätte gehört. Brauche ich dafür eine genehmigte Veranstaltungsstätte?
    **Antwort:** Ja: Genehmigungsfrei sind nur bis zu drei Spielapparate in räumlichem Zusammenhang (§ 17 Abs 2 lit c). Ob das Lokal
    zudem eine Spielhalle in der Verbotszone ist, richtet sich nach § 18 Abs 3. -/
theorem frage_vier_apparate :
    Staetten.genehmigungspflichtig Staetten.heute (.spielapparate 4 false) .nein .nein = some .ja := by decide +kernel

/-- **Frage:** Eine Spielhalle mit vier Automaten, in die man Münzen einwirft, aber nichts gewinnen kann, liegt genau 500 m von einer
Schule. Ist der Ort gesperrt?
    **Antwort:** Offen: Verboten ist die Spielhalle im Umkreis von 500 m (§ 18 Abs 3), ob genau 500 m dazugehören, sagt der Text
    nicht. Automaten, an denen um Geld gespielt wird, wären schon nach § 22 Abs 1 lit b verboten. -/
theorem frage_spielhalle_500m :
    Staetten.spielhallenVerbot Staetten.heute 4 500 = some .offen := by decide +kernel

/-- **Frage:** Darf ein Lokal in Salzburg eine allgemein zugängliche Schaumparty veranstalten?
    **Antwort:** Nein: Schaum- und Styroporparties sind verboten (§ 22 Abs 1 lit c). Eine private Feier mit geladenen Gästen ist
    keine öffentliche Veranstaltung im Sinn des § 1 und wird hier nicht beurteilt. -/
theorem frage_schaumparty : Verbote.darbietungVerboten Verbote.heute .schaumparty = some .ja := by decide +kernel

/-- **Frage:** Darf ich einen Automaten aufstellen, an dem man Geld gewinnen oder verlieren kann und der nicht unter das
Glücksspielrecht fällt?
    **Antwort:** Nein: Er ist ein Geldspielapparat und damit verboten (§ 22 Abs 1 lit b, Abs 2). Ausgenommen wären nur
    Warenausspielungen nach § 4 Abs 3 GSpG. -/
theorem frage_geldspielautomat :
    Verbote.apparatVerboten Verbote.heute { Verbote.beispielFlipper with vermoegenswert := true } = some .ja := by decide +kernel

/-- **Frage:** Darf ich mein Konzert im Juli 2027 als Teil der Salzburger Festspiele bewerben, ohne Mitwirkung des Festspielfonds?
    **Antwort:** Nein: Die Bezeichnung ist verboten, und zwischen 15. Juni und 15. September scheidet auch eine Ausnahme der
    Landesregierung aus (§ 24 Abs 1). -/
theorem frage_festspiele_juli :
    Verbote.bezeichnung [⟨2027, 7, 20⟩] false .ja .nein = some .verbotenOhneAusnahme := by decide +kernel

/-- **Frage:** Die Erstaufführung einer Revue löst Bedenken aus, die auch Auflagen nicht beseitigen könnten. Darf die Behörde sie
deswegen nach § 15 untersagen?
    **Antwort:** Nein: Die Erstaufführung eines Films, einer Revue oder eines Varietés darf nicht wegen der Gefährdung (§ 15 Abs 1
    lit c) untersagt werden (§ 15 Abs 3). Verbote nach § 22 und eine ungeeignete Stätte gelten weiter. -/
theorem frage_erstauffuehrung :
    Strafen.untersagen Strafen.heute { Strafen.beispielVorhaben with erstauffuehrung := true, gefaehrdung := .ja } = some .nein := by
  decide +kernel

/-- **Frage:** Droht mir beim Aufstellen eines verbotenen Spielapparats eine Freiheitsstrafe?
    **Antwort:** Ja: Statt der Geldstrafe von 1.500 bis 22.000 Euro kann eine Freiheitsstrafe bis zu sechs Wochen verhängt werden,
    bei erschwerenden Umständen auch beides (§ 30 Abs 1 lit j, Abs 2). Unter welchen Voraussetzungen eine Freiheitsstrafe verhängt
    oder die Mindeststrafe unterschritten werden darf, regelt das Verwaltungsstrafgesetz (§§ 11, 20 VStG). -/
theorem frage_strafe_spielapparat :
    Strafen.rahmen Strafen.heute .j = some ⟨(some 150000, 2200000), 6⟩ := by
  rw [Strafen.strafrahmen_faelle]; rfl

end AustrianLawLean.Fragen.SbgVeranstaltungsrecht
