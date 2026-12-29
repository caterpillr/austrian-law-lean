import AustrianLawLean.StmkStrG.Oeffentlichkeit
import AustrianLawLean.StmkStrG.Traeger
import AustrianLawLean.StmkStrG.Enteignungsverfahren

/-!
# Fragen: Wege, Zufahrten und Straßenbau in der Steiermark

Beispielfragen zum Steiermärkischen Landes-Straßenverwaltungsgesetz 1964. Die Antworten gelten im Modell (Stand der Texte: 29. Dezember
2026). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkStrassenOeffentlich

open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StmkStrG

/-- **Frage:** Ein Weg in der Steiermark führt als einzige Zufahrt zu bewohnten Häusern. Alle benützen ihn seit 20 Jahren frei, gewidmet
    wurde er nie. Ist er eine öffentliche Straße?
    **Antwort:** Ja, wenn die Benützung allgemein, ohne Einschränkung und unabhängig vom Willen des Grundeigentümers war (§ 2 Abs 1;
    zehn Jahre und die einzige Zufahrt nach dem Verwaltungsgerichtshof). -/
theorem frage_zufahrt_oeffentlich : Oeffentlichkeit.oeffentlich Oeffentlichkeit.musterZufahrt = ja := by decide

/-- **Frage:** Sie benützen in der Steiermark seit 30 Jahren einen Weg über fremden Grund, um bequemer spazieren zu gehen. Niemand hat Sie
    je daran gehindert. Ist der Weg deshalb öffentlich?
    **Antwort:** Nein. Die lange Benützung allein genügt nicht, es braucht auch ein dringendes Verkehrsbedürfnis (§ 2 Abs 1). -/
theorem frage_spazierweg :
    Oeffentlichkeit.oeffentlich
      { Oeffentlichkeit.musterZufahrt with uebungMonate := 360, einzigeZufahrtBebaut := false, dringenderBedarf := nein } = nein := by
  decide

/-- **Frage:** Sie wollen in der Steiermark ein Fest auf einer öffentlichen Straße feiern und sie dafür absperren. Dürfen Sie das ohne
    die Straßenverwaltung?
    **Antwort:** Nein. Jede Benützung für einen anderen als den bestimmungsgemäßen Zweck braucht die Zustimmung der Straßenverwaltung
    (§ 54 Abs 1). Weitere Bewilligungen, etwa nach der StVO, sind damit nicht geprüft. -/
theorem frage_strassenfest : Oeffentlichkeit.benuetzungGestattet false false = false := by decide

/-- **Frage:** Die Gemeinde will in der Steiermark eine Gemeindestraße auflassen. Ihr Haus wäre danach nicht mehr erreichbar. Darf sie
    das?
    **Antwort:** Nein. Die Auflassung darf das Recht der Anlieger auf Zugang nicht beeinträchtigen (§ 8 Abs 5). -/
theorem frage_auflassung : Traeger.auflassungGemeindestrasseZulaessig ja = nein := by decide

/-- **Frage:** Für eine neue Landesstraße in der Steiermark soll Ihr Grund enteignet werden. Zählt bei der Entschädigung, dass Sie an dem
    Grund besonders hängen?
    **Antwort:** Nein. Der Wert der besonderen Vorliebe bleibt außer Betracht, ebenso die Werterhöhung durch die neue Straße (§ 50 Abs 2). -/
theorem frage_vorliebe (wert vorliebe werterhoehung : Nat) :
    Enteignungsverfahren.massgeblicherWert (wert + vorliebe + werterhoehung) vorliebe werterhoehung = wert :=
  Enteignungsverfahren.vorliebe_unerheblich _ _ _

/-- **Frage:** Der Verkehr auf einer Landesstraße in der Steiermark stört Sie. Haben Sie als Nachbar aus den Vorsorgepflichten beim
    Straßenbau einen Anspruch auf Lärmschutz?
    **Antwort:** Nein. Diese Vorschrift begründet keine subjektiven Rechte (§ 16a Abs 1). -/
theorem frage_laermschutz : Enteignungsverfahren.nachbarrechtAusVorsorge = false := by decide

/-- **Frage:** Ihre Garage in der Steiermark liegt an einer Straße mit Gehsteig. Brauchen Sie die Zustimmung der Straßenverwaltung, um
    mit dem Auto über den Gehsteig einzufahren?
    **Antwort:** Nein, wenn es kein ausdrückliches Verbot gibt: Das ist eine bestimmungsgemäße Benützung (§ 54 Abs 1 nach dem
    Verwaltungsgerichtshof). -/
theorem frage_garage : Oeffentlichkeit.gehsteigUeberfahrenBestimmungsgemaess false = some true := by decide

end AustrianLawLean.Fragen.StmkStrassenOeffentlich
