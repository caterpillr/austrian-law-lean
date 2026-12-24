import AustrianLawLean.IO.KonkursordnungUebergang

/-!
# Fragen zu alten Konkursen

Übergangsregeln der Konkursordnung von 1989 bis 2009. Die Antworten gelten im Modell (siehe Kopf von `IO.KonkursordnungUebergang`). Keine Rechtsauskunft.
-/

namespace AustrianLawLean.Fragen.InsolvenzAlteVerfahren

open _root_.AustrianLawLean.IO
open _root_.AustrianLawLean.IO.KonkursordnungUebergang

/-- **Frage:** Mein Konkurs wurde 1994 aufgehoben, die Schulden sind geblieben. Kann ich heute noch Privatkonkurs anmelden?
    **Antwort:** Ja, der alte Konkurs steht dem nicht im Weg (Art IV der Novelle von 1993 zur Konkursordnung). Sie müssen aber alle heutigen Voraussetzungen erfüllen, etwa zahlungsunfähig sein. Lassen Sie vorher prüfen, ob manche Schulden schon verjährt sind. Die staatlich anerkannte Schuldenberatung hilft dabei gratis. -/
theorem frage_alter_konkurs_neuer_antrag : fruehererKonkursHindert ⟨1994, 10, 3⟩ = .ausgeschlossen := by
  decide

/-- **Frage:** Ein Konkurs aus dem Jahr 2005 wird heute wieder aufgenommen. Gilt noch das alte Recht?
    **Antwort:** Nein, in der Regel gilt das heutige Recht. Es zählt der Tag, an dem das Gericht die Wiederaufnahme beschließt (§ 273 Insolvenzordnung). Für einzelne Fragen zählt aber ein anderer Tag, zum Beispiel bei der Anfechtung der Tag des Geschäfts. Fragen Sie bei Geschäften aus der Zeit vor der Wiederaufnahme eine Anwältin oder einen Anwalt. -/
theorem frage_konkurs_wieder_aufgenommen :
    Novelle.novelle2006.anwendbar ⟨⟨2005, 6, 1⟩, some ⟨2027, 1, 11⟩, none⟩ = some .besteht ∧ Novelle.novelle2006.anwendbar ⟨⟨2005, 6, 1⟩, none, none⟩ = some .ausgeschlossen ∧ InsolvenzUebergang.Neuerung.reform2010.gilt ⟨2027, 1, 11⟩ = true ∧ InsolvenzUebergang.Neuerung.reform2017.gilt ⟨2027, 1, 11⟩ = true ∧ InsolvenzUebergang.Neuerung.anfechtung2010.gilt ⟨2005, 3, 1⟩ = false := by
  decide

/-- **Frage:** Ich suche einen Firmenkonkurs, der 1998 eröffnet wurde. Finde ich die Bekanntmachung im Internet in der Ediktsdatei?
    **Antwort:** Nein, dort wurden Konkurse erst ab 1. Jänner 2000 bekannt gemacht. Davor hing die Eröffnung an der Gerichtstafel und stand im Amtsblatt zur Wiener Zeitung (Art XII der Novelle von 1997 zur Konkursordnung). Suchen Sie also in den Ausgaben der Wiener Zeitung von 1998. Sie können auch beim damaligen Konkursgericht nachfragen. -/
theorem frage_konkurs_1998_finden :
    let b : Bekanntmachung := ⟨false, false, false, true⟩
    b.gebot ⟨1998, 6, 15⟩ .ediktsdatei = some .nein ∧ b.gebot ⟨1998, 6, 15⟩ .gerichtstafel = some .muss ∧ b.gebot ⟨1998, 6, 15⟩ .amtsblatt = some .muss ∧ b.gebot ⟨2000, 1, 1⟩ .ediktsdatei = some .muss := by
  decide

end AustrianLawLean.Fragen.InsolvenzAlteVerfahren
