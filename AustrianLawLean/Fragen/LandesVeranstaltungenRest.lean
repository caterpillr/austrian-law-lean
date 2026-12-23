import AustrianLawLean.TirVAG.Anmeldung
import AustrianLawLean.VbgVAG.Bewilligung
import AustrianLawLean.SbgVAG.Anmeldung

/-!
# Fragen: Landes-Veranstaltungsgesetze (Tirol, Vorarlberg, Salzburg)

Beispielfragen an `TirVAG.Anmeldung`, `VbgVAG.Bewilligung` und `SbgVAG.Anmeldung`. Die Antworten gelten im Modell (siehe
Dateikopf der Module: Tatfragen als Eingaben, Wochen zu sieben Tagen, Werktage als Zahl, Lesarten). Die Fragen setzen eine
öffentliche Veranstaltung voraus, die nicht unter eine Ausnahme fällt. Alle Zahlen sind erfunden. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesVeranstaltungenRest

/-! ## Veranstaltungsgesetze der Länder (Tirol, Vorarlberg, Salzburg) -/

/-- **Frage:** Ich organisiere in Tirol ein öffentliches Fest mit 1.200 erwarteten Besuchern am 15. Juni 2027. Reicht es,
wenn die Anmeldung am 18. Mai 2027 bei der Behörde eingeht?
    **Antwort:** Nein: Bei mehr als 1.000 erwarteten Personen beträgt die Anmeldefrist sechs Wochen (§ 6 Abs 2 lit a), also
    spätestens am 4. Mai 2027. Am 18. Mai ist die Anmeldung zu spät. -/
theorem frage_tirol_fest_1200 :
    TirVAG.Anmeldung.rechtzeitig { besucher := 1200, beeintraechtigung := false, ausnahmeListe := false, art := .grund } TirVAG.Anmeldung.beispielBeginn { jahr := 2027, monat := 5, tag := 18 } = .nein := by
  decide +kernel

/-- **Frage:** Ich mache in Tirol am 15. Juni 2027 Straßenmusik vor einem Geschäft. Reicht es, wenn die Anmeldung am
8. Juni 2027 eingeht?
    **Antwort:** Ja: Für Straßenmusik genügt eine Woche (§ 6 Abs 2 lit b); die Anmeldung am 8. Juni ist eine Woche vor dem
    Auftritt eingegangen. -/
theorem frage_tirol_strassenmusik :
    TirVAG.Anmeldung.rechtzeitig { besucher := 5, beeintraechtigung := false, ausnahmeListe := false, art := .strassenmusik } TirVAG.Anmeldung.beispielBeginn { jahr := 2027, monat := 6, tag := 8 } = .ja := by
  decide +kernel

/-- **Frage:** Ich betreibe in Vorarlberg mit einem Fahrgeschäft im Umherziehen eine Schaustellung, bei der mit erheblichen
Gefährdungen durch technische Anlagen zu rechnen ist. Brauche ich eine Bewilligung?
    **Antwort:** Ja: Die Veranstaltung bedarf einer Bewilligung (nach Abs 3 und 4 wird sie erteilt, sofern die Voraussetzungen vorliegen; die Ausnahme nach Abs 2 für fremde Bewilligungen ist nicht geprüft). Die Bewilligungspflicht gilt, wenn die Schaustellung im Umherziehen
    stattfindet und mit erheblichen Gefährdungen zu rechnen ist (§ 5 Abs 1). Eine Theatervorführung ohne solche Gefahr braucht
    keine. -/
theorem frage_vorarlberg_schaustellung :
    VbgVAG.Bewilligung.bewilligungspflichtig { umherziehend := true, erheblicheGefaehrdung := true, artAusListe := true, vortragTheaterMusik := false } = true := by
  decide +kernel

/-- **Frage:** Ich veranstalte in Vorarlberg erwerbsmäßig ein Spiel, bei dem Geld gewonnen werden kann. Der Ausgang hängt
überwiegend vom Geschick der Spieler ab, und es geht nicht nur um geringe Beträge. Ist das erlaubt?
    **Antwort:** Nein: Dieses Spiel ist nach § 9 Abs 1 verboten. Die Ausnahme für typische Warenausspielungen im
    Schaustellergeschäft (§ 9 Abs 2) gilt nicht. -/
theorem frage_vorarlberg_geschicklichkeitsspiel :
    VbgVAG.Bewilligung.spielVerboten { erwerbsmaessig := true, gewinnInAussicht := true, zufallUeberwiegend := false, nurGeringeBetraege := false, warenausspielungSchaustell := false } = true := by
  decide +kernel

/-- **Frage:** Ich organisiere in Salzburg ein Sportturnier mit 2.001 gleichzeitig erwarteten Teilnehmenden. Ist das eine
Kleinveranstaltung?
    **Antwort:** Nein: Mehr als 2.000 gleichzeitig erwartete teilnehmende Personen machen eine Großveranstaltung (§ 3 Abs 2).
    Bei genau 2.000 wäre es noch eine Kleinveranstaltung. -/
theorem frage_salzburg_turnier :
    SbgVAG.Anmeldung.istGrossveranstaltung 2001 = true := by
  decide +kernel

/-- **Frage:** Ich will in Salzburg ein Konzert halten und reiche die Anmeldung sieben Werktage vor dem Beginn ein. Ist das
rechtzeitig, auch ohne außergewöhnliche Umstände?
    **Antwort:** Ja: Die Anmeldung ist spätestens sieben Werktage vor der Veranstaltung zu erstatten (§ 14 Abs 1); mit sechs
    Werktagen wäre sie ohne außergewöhnliche Umstände zu spät. -/
theorem frage_salzburg_konzert_werktage :
    SbgVAG.Anmeldung.rechtzeitig 7 false = true := by
  decide +kernel

/-- **Frage:** Am Karfreitag in Salzburg soll eine Ballveranstaltung stattfinden, die den Charakter des Tages nicht stört und
die religiösen Gefühle der Bevölkerung nicht verletzen kann. Ist das verboten?
    **Antwort:** Nein: Nach § 23 Abs 1 ist die Abhaltung am Karfreitag nur verboten, wenn sie den Charakter des Tages stört
    oder die religiösen Gefühle verletzen kann. Hier beides nicht (Annahme der Frage). -/
theorem frage_salzburg_karfreitag :
    SbgVAG.Anmeldung.karfreitagVerboten true false = false := by
  decide +kernel

end AustrianLawLean.Fragen.LandesVeranstaltungenRest
