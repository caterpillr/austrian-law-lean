import AustrianLawLean.ABGB.Auslegung
import AustrianLawLean.StGB.Analogieverbot
import AustrianLawLean.BStMG.VignetteAuslegung

/-!
# Fragen: Auslegung und Lückenfüllung

Beispielfragen an die Module von AP 173. Die Antworten gelten im Modell (siehe Dateikopf der Module). Wo die Lage (Lücke, Planwidrigkeit,
Vergleichbarkeit) vorausgesetzt wird, ist sie Parameter und kein Befund über das Gesetz. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Auslegung

/-! ## Strafrecht: Analogie und Wortsinn -/

open StGB.Analogieverbot ABGB.Auslegung in
/-- **Frage:** Ein Gericht möchte eine Strafbestimmung auf einen ähnlichen Fall erweitern, den der mögliche Wortsinn der Bestimmung nicht mehr deckt.
    Darf es den Täter bestrafen?
    **Antwort:** Nein, im Modell begründet eine Analogie keine Strafbarkeit: Der Fall wird von der erweiterten Lesart zwar erfasst, liegt aber außerhalb
    des äußersten Wortsinns und ist nicht strafbar (§ 1 Abs 1 StGB; OGH RS0107583). Für reine Verfahrensvorschriften im Strafverfahren gilt das
    nicht (RS0088780),
    für Eingriffe in Rechte von Personen aber schon (§ 5 Abs 1 StPO; OGH 15 Os 180/13d). Nächster Schritt: mit einer
    Verteidigerin oder einem Verteidiger klären, ob die Verurteilung oder die Maßnahme auf einer solchen Erweiterung beruht. -/
theorem frage_analogie_strafrecht :
    (lageStrafrecht.mitAnalogie rahmenBsp.ueblich).erfasst 3 = true ∧
    strafbar rahmenBsp (lageStrafrecht.mitAnalogie rahmenBsp.ueblich) 3 = false ∧
    analogieZuLasten .materiellesStrafrecht = .verboten ∧ analogieZuLasten .strafverfahrenOhneEingriff = .erlaubt ∧
    analogieZuLasten .strafverfahrenEingriff = .verboten := by
  decide

open StGB.Analogieverbot ABGB.Auslegung StPO.Verfahrensgrundsaetze ZPO.Prozessfaehigkeit in
/-- **Frage:** Die Kriminalpolizei hält eine Zwangsmaßnahme für nötig, aber das Gesetz, das dazu ermächtigt, erfasst den Fall mit seinem
    Wortlaut nicht mehr. Darf sie es auf den ähnlichen Fall ausdehnen?
    **Antwort:** Nein. In Rechte von Personen darf nur eingegriffen werden, soweit es gesetzlich ausdrücklich vorgesehen ist (§ 5 Abs 1 Satz 1
    StPO); der Oberste Gerichtshof leitet daraus ab, dass die Analogie bei Grundrechtseingriffen verboten ist (15 Os 180/13d). Ob Beweise aus
    einer solchen Maßnahme trotzdem verwendet werden dürfen, ist eine andere, hier nicht beantwortete Frage. Nächster Schritt: mit der
    Verteidigung klären, welches Rechtsmittel offensteht, etwa der Einspruch wegen Rechtsverletzung (§ 106 StPO, sechs Wochen ab Kenntnis). -/
theorem frage_analogie_zwangsmassnahme :
    analogieZuLasten .strafverfahrenEingriff = .verboten ∧
    eingriffZulaessig (befugnisVorgesehen lageStrafrecht.rahmen (lageStrafrecht.mitAnalogie rahmenBsp.ueblich) 3) true = .ausgeschlossen := by
  decide

open StGB.Analogieverbot ABGB.Auslegung in
/-- **Frage:** Und wenn der Fall noch im äußersten möglichen Wortsinn der Strafbestimmung liegt, darf das Gericht die Bestimmung dann weit auslegen?
    **Antwort:** Ja, bis zur Wortsinngrenze: Ein Fall zwischen üblichem und äußerstem Wortsinn ist unter der weiten Lesart strafbar, unter der üblichen
    nicht (OGH RS0088691: „begrenzt“ extensive Auslegung ist zulässig, exzessive nicht). -/
theorem frage_weite_auslegung :
    strafbar rahmenBsp rahmenBsp.ueblich 2 = false ∧ strafbar rahmenBsp rahmenBsp.aeusserst 2 = true := by
  decide

/-! ## Lücken im Gesetz -/

open ABGB.Auslegung Grundlagen.Rechtssatz in
/-- **Frage:** Das Gesetz regelt einen Fall im Privatrecht nicht. Ist eine Analogie zu einer ähnlichen Bestimmung geboten?
    **Antwort:** Ja, wenn erwiesen ist, dass die Unvollständigkeit planwidrig ist, und der Fall mit dem geregelten vergleichbar ist (§ 7 ABGB; OGH
    RS0008845, RS0098756). Ist die Planwidrigkeit nur zweifelhaft, bleibt der Fall im Modell offen; für das Privatrecht gibt es dazu keinen Rechtssatz
    im Lesestand. -/
theorem frage_luecke_privatrecht :
    (lageBsp .privatrecht).behandlung 3 = .analogie ∧ (lageBsp .privatrecht).behandlung 6 = .offen := by
  decide

open ABGB.Auslegung Grundlagen.Rechtssatz in
/-- **Frage:** Im Verwaltungsrecht schweigt das Gesetz zu einem Fall, und es ist zweifelhaft, ob das ein Versehen war. Darf die Behörde dann analog anwenden?
    **Antwort:** Nein. Im öffentlichen Recht gilt eine Lücke im Zweifel als beabsichtigt, dann darf nicht analog angewendet werden. Das sagen
    der Verwaltungsgerichtshof (mindestens 6 Entscheidungen gefunden) und der Oberste Gerichtshof (4 Entscheidungen). -/
theorem frage_luecke_verwaltungsrecht :
    (lageBsp .oeffentlichesRecht).behandlung 6 = .beabsichtigteLuecke ∧ belegt 6 lueckeZweifelOeffentlich = true := by
  decide

/-! ## Das Bundesstraßen-Mautgesetz -/

open BStMG.VignetteAuslegung ABGB.Auslegung Grundlagen.Rechtssatz in
/-- **Frage:** Gelten die Auslegungsregeln der §§ 6, 7 ABGB auch für das Bundesstraßen-Mautgesetz, also für öffentliches Recht?
    **Antwort:** Im Grundsatz ja, aber § 6 ist besser belegt als § 7. Für § 6 (Auslegung nach Wortlaut und Zweck) sagt das der
    Verwaltungsgerichtshof in ständiger Rechtsprechung. Für § 7 (Lücken schließen) lässt er die Analogie zu und ergänzt bei der Verjährung
    ausdrückliche Regeln aus dem bürgerlichen Recht; die natürlichen Rechtsgrundsätze erwähnt er nebenbei. Zum Mautgesetz selbst haben wir keinen
    Rechtssatz gefunden. -/
theorem frage_abgb_im_oeffentlichen_recht :
    belegt 6 geltungParagraph6Oeffentlich = true ∧ belegt 7 geltungParagraph6Oeffentlich = false ∧
    belegt 6 geltungParagraph7Oeffentlich = true := by
  decide

open BStMG.VignetteAuslegung ABGB.Auslegung Grundlagen.Rechtssatz in
/-- **Frage:** Entscheidet die Auslegung, ob die Klebevignette 2026 nach dem 30. November 2026 noch gilt, oder hängt das von der Rangfolge der
    Auslegungsmethoden ab?
    **Antwort:** Im Modell hängt es von der Rangfolge ab (die Auslegung allein entscheidet es nicht): Mit Vorrang des Wortsinns gewinnt die wörtliche Lesart, mit Vorrang des Zwecks die Beginn-Lesart, und bei
    gleichem Rang von Wortsinn und Zusammenhang (Muster des VwGH) bleibt die Frage offen. Eine allgemeine Rangordnung der Methoden gibt es nach OGH RS0008877 nicht. -/
theorem frage_vignette_rangfolge :
    entscheide rangWortsinn argumente = some .wortlaut ∧ entscheide rangZweck argumente = some .beginn ∧
    entscheide rangVwgh argumente = none := by
  decide

end AustrianLawLean.Fragen.Auslegung
