import AustrianLawLean.TirVAG.Anmeldung
import AustrianLawLean.VbgVAG.Bewilligung
import AustrianLawLean.SbgVAG.Anmeldung

/-!
# Fragen: Landes-Veranstaltungsgesetze (Tirol, Vorarlberg, Salzburg)

Beispielfragen an `TirVAG.Anmeldung`, `VbgVAG.Bewilligung` und `SbgVAG.Anmeldung`. Die Antworten gelten im Modell (Tatsachen als
Eingaben, Lesarten in den Dateiköpfen) für öffentliche Veranstaltungen im Jahr 2027 in den am 23. Dezember 2026 geltenden
Fassungen. Alle Zahlen sind erfunden. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.LandesVeranstaltungenRest

/-! ## Veranstaltungsgesetze der Länder (Tirol, Vorarlberg, Salzburg) -/

/-- **Frage:** Ich organisiere in Tirol ein öffentliches Fest am 15. Juni 2027 mit 1.200 gleichzeitig erwarteten Personen. Reicht
es, wenn die Anmeldung am 18. Mai 2027 bei der Behörde einlangt?
    **Antwort:** Nein: Bei mehr als 1.000 gleichzeitig erwarteten Personen beträgt die Frist sechs Wochen (§ 6 Abs 2 lit a). Anzumelden ist
    beim Bürgermeister, in Innsbruck beim Stadtmagistrat; reicht das Fest über mehrere Gemeinden eines Bezirks, bei der
    Bezirkshauptmannschaft, über mehrere Bezirke bei der Landesregierung (§ 25 Abs 1). -/
theorem frage_tirol_fest_1200 :
    TirVAG.Anmeldung.rechtzeitig (TirVAG.Anmeldung.beispielFest 1200) TirVAG.Anmeldung.beispielBeginn
      { jahr := 2027, monat := 5, tag := 18 } = .nein := by
  decide +kernel

/-- **Frage:** Ich mache in Tirol am 15. Juni 2027 Straßenmusik mit 50 Zuhörern. Reicht es, wenn die Anmeldung am 8. Juni 2027
einlangt?
    **Antwort:** Ja: Für Straßenmusik genügt eine Woche (§ 6 Abs 2 lit b). Anzumelden ist beim Bürgermeister, in Innsbruck beim
    Stadtmagistrat; bei mehreren Gemeinden bei der Bezirkshauptmannschaft, bei mehreren Bezirken bei der Landesregierung (§ 25 Abs 1). -/
theorem frage_tirol_strassenmusik :
    TirVAG.Anmeldung.rechtzeitig (TirVAG.Anmeldung.beispielStrassenmusik 50) TirVAG.Anmeldung.beispielBeginn
      { jahr := 2027, monat := 6, tag := 8 } = .ja := by
  decide +kernel

/-- **Frage:** Ich ziehe in Vorarlberg mit einem Fahrgeschäft umher, bei dem mit erheblichen Gefährdungen durch die Technik zu
rechnen ist. Brauche ich eine Bewilligung?
    **Antwort:** Ja: Die Bewilligung erteilt die Bezirkshauptmannschaft (§ 5 Abs 1), wenn die Veranstaltung öffentlich ist und unter das Gesetz fällt (§ 1). Die Frage nimmt an,
    dass weder eine Bewilligung eines anderen Bundeslandes (§ 5 Abs 2) noch eine frühere Berechtigung (§ 15) vorliegt. -/
theorem frage_vorarlberg_schaustellung :
    VbgVAG.Bewilligung.bewilligungspflichtig VbgVAG.Bewilligung.beispielTag VbgVAG.Bewilligung.beispielSchaustellung
      = some .ja := by
  decide +kernel

/-- **Frage:** Ich veranstalte in Vorarlberg erwerbsmäßig ein Geldspiel, dessen Ausgang überwiegend vom Geschick abhängt, um mehr
als geringe Beträge. Ist das verboten?
    **Antwort:** Ja: nach § 9 Abs 1, sofern weder eine typische Warenausspielung (Abs 2) vorliegt noch eine Verordnung das Spiel
    ausnimmt (Abs 3). Für Spielapparate und Glücksspiel gilt nicht dieses Gesetz, sondern anderes Recht (§ 1 Abs 3). -/
theorem frage_vorarlberg_geschicklichkeitsspiel :
    VbgVAG.Bewilligung.spielVerboten VbgVAG.Bewilligung.beispielTag VbgVAG.Bewilligung.beispielSpiel = some .ja := by
  decide +kernel

/-- **Frage:** Ich organisiere in Salzburg ein Turnier mit 2.001 gleichzeitig erwarteten teilnehmenden Personen; es ist
anmeldepflichtig. Ist das eine Großveranstaltung?
    **Antwort:** Ja: mehr als 2.000 (§ 3 Abs 2); bei genau 2.000 wäre es eine Kleinveranstaltung. Eine Großveranstaltung meldet man bei der
    Bezirksverwaltungsbehörde an, in Gemeinden, in denen die Landespolizeidirektion Sicherheitsbehörde erster Instanz ist, bei dieser (§ 13
    Abs 1). -/
theorem frage_salzburg_turnier :
    SbgVAG.Anmeldung.istGrossveranstaltung SbgVAG.Anmeldung.beispielTag 2001 = some true := by
  decide +kernel

/-- **Frage:** Ich reiche in Salzburg die Anmeldung sechs Werktage vor einem Konzert ein (den Einreichtag mitgezählt), und nichts
Außergewöhnliches oder Unvorhersehbares hat mich an der Frist gehindert. Ist das rechtzeitig?
    **Antwort:** Nein: § 14 Abs 1 verlangt sieben Werktage. Angemeldet wird ein kleines Konzert (bis 2.000 Personen) beim Bürgermeister, ein
    größeres bei der Bezirksverwaltungsbehörde; in Gemeinden, in denen die Landespolizeidirektion Sicherheitsbehörde erster Instanz ist,
    jeweils bei dieser (§ 13 Abs 1). Ob der Samstag als Werktag zählt, sagt das Gesetz an dieser Stelle nicht. -/
theorem frage_salzburg_konzert_werktage :
    SbgVAG.Anmeldung.rechtzeitig SbgVAG.Anmeldung.beispielTag 6 .nein = some .nein := by
  decide +kernel

/-- **Frage:** Darf am Karfreitag 2027 in Salzburg eine Veranstaltung stattfinden, die den Charakter des Tages nicht stört, aber
geeignet ist, religiöse Gefühle der Bevölkerung zu verletzen?
    **Antwort:** Nein: § 23 Abs 1 verbietet sie schon deshalb. -/
theorem frage_salzburg_karfreitag :
    SbgVAG.Anmeldung.verbotenNachAbs1 { jahr := 2027, monat := 3, tag := 26 } .nein .ja = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.LandesVeranstaltungenRest
