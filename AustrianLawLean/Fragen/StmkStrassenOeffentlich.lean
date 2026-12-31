import AustrianLawLean.StmkStrG.Anrainer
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
    **Antwort:** Ja, wenn die Benützung ununterbrochen, allgemein, ohne Einschränkung und unabhängig vom Willen des Grundeigentümers
    und dritter Personen war und den Weg nicht nur Leute brauchen, die ohnehin ein eigenes Wegerecht haben, samt deren Besuchern,
    Handwerkern und Zustellern (§ 2 Abs 1; zehn Jahre, einzige Zufahrt und
    Wegerechte nach dem Verwaltungsgerichtshof). -/
theorem frage_zufahrt_oeffentlich : Oeffentlichkeit.oeffentlich Oeffentlichkeit.musterZufahrt = ja := by decide

/-- **Frage:** Sie benützen in der Steiermark seit 30 Jahren einen Weg über fremden Grund, um bequemer spazieren zu gehen. Niemand hat Sie
    je daran gehindert. Ist der Weg deshalb öffentlich?
    **Antwort:** Nein. Die lange Benützung allein genügt nicht, es braucht auch ein dringendes Verkehrsbedürfnis (§ 2 Abs 1). Ob Sie
    ein privates Wegerecht ersessen haben, ist eine andere, hier nicht geprüfte Frage. -/
theorem frage_spazierweg :
    Oeffentlichkeit.oeffentlich
      { Oeffentlichkeit.musterZufahrt with uebungMonate := 360, einzigeZufahrt := false, dringenderBedarf := nein } = nein := by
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
    **Antwort:** Nein. Der Wert der besonderen Vorliebe bleibt außer Betracht, ebenso die Werterhöhung durch die neue Straße (§ 50 Abs 2
    des Steiermärkischen Landes-Straßenverwaltungsgesetzes). Halten Sie die Entschädigung für zu niedrig, rufen Sie binnen drei Monaten
    ab der Rechtskraft des Enteignungsbescheides das Landesgericht an. -/
theorem frage_vorliebe (wert vorliebe werterhoehung : Nat) :
    Enteignungsverfahren.massgeblicherWert (wert + vorliebe + werterhoehung) vorliebe werterhoehung = some wert :=
  Enteignungsverfahren.vorliebe_unerheblich _ _ _

/-- **Frage:** Ihr Grund in der Steiermark wurde für eine Landes- oder Gemeindestraße enteignet, und Sie halten die Entschädigung für zu
    niedrig. Was können Sie tun und bis wann?
    **Antwort:** Sie können die Festsetzung der Entschädigung beim Landesgericht begehren, in dessen Sprengel der Grund liegt. Dafür haben
    Sie drei Monate ab der Rechtskraft des Enteignungsbescheides (§ 50 Abs 1 des Landes-Straßenverwaltungsgesetzes mit § 18 Abs 1 und 2
    des Eisenbahn-Enteignungsentschädigungsgesetzes). Mit dem Antrag tritt die Entscheidung der Behörde über die Höhe außer Kraft. -/
theorem frage_entschaedigung_gericht :
    Enteignungsverfahren.anrufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 2⟩ = ja ∧
      Enteignungsverfahren.anrufungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 6, 3⟩ = nein ∧
      Enteignungsverfahren.bescheidEntschaedigungGilt true = nein := by decide +kernel

/-- **Frage:** Der Verkehr auf einer Landesstraße in der Steiermark stört Sie. Haben Sie als Nachbar aus den Vorsorgepflichten beim
    Straßenbau einen Anspruch auf Lärmschutz?
    **Antwort:** Nein. Diese Vorschrift begründet keine subjektiven Rechte (§ 16a Abs 1). Im
    Bewilligungsverfahren für einen Straßenbau können Ihre Interessen als Beteiligte dennoch abzuwägen sein (§ 47 Abs 3). -/
theorem frage_laermschutz : Enteignungsverfahren.nachbarrechtAusVorsorge = false := by decide

/-- **Frage:** Sie wollen in der Steiermark an einer Gemeindestraße mit Gehsteig eine neue Zufahrt zu Ihrer Garage anlegen. Brauchen Sie
    dafür eine Zustimmung?
    **Antwort:** Ja, die der Gemeinde (§ 25a Abs 1). Das spätere Ein- und Ausfahren mit dem PKW über eine zulässige Zufahrt ist ohne
    ausdrückliches Verbot keine besondere Benützung, die nochmals eine Zustimmung bräuchte (§ 54 Abs 1 nach dem Verwaltungsgerichtshof).
    Die Straßenverkehrsordnung ist damit nicht geprüft. -/
theorem frage_garage :
    Anrainer.zustimmungVon .gemeindeflaeche true = some .gemeinde ∧
      Oeffentlichkeit.gehsteigUeberfahrenBestimmungsgemaess false = some true := by decide

end AustrianLawLean.Fragen.StmkStrassenOeffentlich
