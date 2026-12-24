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
    **Antwort:** Nur zum Teil. Für viele Regeln, etwa die Reform von 2010, zählt der Tag, an dem das Gericht die Wiederaufnahme beschließt (§ 273 Insolvenzordnung); dort gilt neues Recht. Bei anderen Änderungen nennt das Gesetz nur die Eröffnung (§§ 279 und 282), und ob dann die Wiederaufnahme zählt, ist nicht geklärt. Manchmal zählt auch der Tag eines Antrags oder eines Geschäfts. Lassen Sie eine Anwältin oder einen Anwalt prüfen, welches Recht für Ihre Frage gilt. -/
theorem frage_konkurs_wieder_aufgenommen :
    Novelle.novelle2006.anwendbar ⟨⟨2005, 6, 1⟩, some ⟨2027, 1, 11⟩, none⟩ = some .besteht ∧ Novelle.novelle2006.anwendbar ⟨⟨2005, 6, 1⟩, none, none⟩ = some .ausgeschlossen ∧ InsolvenzUebergang.Neuerung.reform2010.gilt ⟨2027, 1, 11⟩ = true ∧ InsolvenzUebergang.Neuerung.reform2017.gilt ⟨2027, 1, 11⟩ = true ∧
    InsolvenzUebergang.Neuerung.privatkonkurs2021.gilt ⟨2005, 6, 1⟩ = false ∧ InsolvenzUebergang.Neuerung.privatkonkurs2021.gilt ⟨2027, 1, 11⟩ = true ∧ InsolvenzUebergang.Neuerung.abschoepfung2021.gilt ⟨2027, 2, 1⟩ = true ∧ InsolvenzUebergang.Neuerung.anfechtung2010.gilt ⟨2005, 3, 1⟩ = false := by
  decide

/-- **Frage:** Ich suche einen Firmenkonkurs, der 1998 eröffnet wurde. Finde ich die Bekanntmachung im Internet in der Ediktsdatei?
    **Antwort:** Nein, die Eröffnung von 1998 steht dort nicht; erst Beschlüsse ab 1. Jänner 2000 kamen in die Datei. Die Eröffnung hing an der Gerichtstafel und stand im Amtsblatt zur Wiener Zeitung und im Zentralblatt für das Firmenbuch (Art XII der Novelle von 1997 zur Konkursordnung). War die Firma im Firmenbuch, holen Sie am besten einen Auszug mit den alten, gelöschten Eintragungen. Sonst suchen Sie in der Wiener Zeitung von 1998 oder fragen beim damaligen Konkursgericht nach. -/
theorem frage_konkurs_1998_finden :
    let b : Bekanntmachung := ⟨false, false, false, true⟩
    b.gebot ⟨1998, 6, 15⟩ .ediktsdatei = some .nein ∧ b.gebot ⟨1998, 6, 15⟩ .gerichtstafel = some .muss ∧ b.gebot ⟨1998, 6, 15⟩ .amtsblatt = some .muss ∧ b.gebot ⟨1998, 6, 15⟩ .zentralblatt = some .muss ∧ b.gebot ⟨2000, 1, 1⟩ .ediktsdatei = some .muss := by
  decide

end AustrianLawLean.Fragen.InsolvenzAlteVerfahren
