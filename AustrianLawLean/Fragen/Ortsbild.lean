import AustrianLawLean.TirOBG.Strafen
import AustrianLawLean.SbgOBG.Bewilligung
import AustrianLawLean.SbgOBG.Strafen
import AustrianLawLean.StmkOBG.Bewilligung
import AustrianLawLean.KtnOBG.Bewilligung
import AustrianLawLean.KtnOBG.Strafen

/-!
# Fragen: Ortsbild in Tirol, Salzburg, Steiermark und Kärnten

Beispielfragen zu den Modulen `TirOBG.Bewilligung`, `TirOBG.Strafen`, `SbgOBG.Bewilligung`, `SbgOBG.Strafen`,
`StmkOBG.Bewilligung`, `KtnOBG.Bewilligung` und `KtnOBG.Strafen`. Die Antworten gelten im Modell und unter den genannten
Annahmen; andere Vorschriften (etwa das Baurecht) sind nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Ortsbild

open AustrianLawLean.AVG.Fristen

/-- **Frage:** In Tirol will ich im Jänner 2027 an meinem charakteristischen Gebäude außerhalb jeder Schutzzone die Fenster
tauschen; das äußere Erscheinungsbild wird berührt, eine Baubewilligung ist nicht nötig. Brauche ich eine Bewilligung nach dem
Ortsbildschutzgesetz?
**Antwort:** Ja. § 5 Abs 1 lit c SOG 2021 (der Fenstertausch ist eine andere bauliche Maßnahme). -/
theorem tirol_fenster :
    TirOBG.Bewilligung.verfahren ⟨2027, 1, 4⟩ TirOBG.Bewilligung.musterFenster = some .bewilligung := by decide +kernel

/-- **Frage:** Ändert es etwas, wenn für dasselbe Vorhaben eine Baubewilligung nötig ist? Brauche ich dann zusätzlich eine
Bewilligung nach dem Ortsbildschutzgesetz?
**Antwort:** Nein. Die Prüfung läuft im Bauverfahren mit (§ 23 SOG 2021; für die Bewilligung nach § 5 über § 7 Abs 2, eine
Lesart). -/
theorem tirol_im_bauverfahren :
    TirOBG.Bewilligung.verfahren ⟨2027, 1, 4⟩
      { TirOBG.Bewilligung.musterFenster with baubewilligungErforderlich := true } = some .imBauverfahren := by decide +kernel

/-- **Frage:** In Salzburg will ich im Jänner 2027 ein Plakat zu Reklamezwecken anbringen, neu, außerhalb eines
Schutzgebiets und ohne Ausnahme. Muss ich es vorher anzeigen?
**Antwort:** Ja. § 4 Abs 1 des Salzburger Ortsbildschutzgesetzes 1999; vorausgesetzt ist, dass weder § 9 Abs 1 noch die
Ortsbildschutz-Befreiungsverordnung das Plakat ausnimmt. -/
theorem salzburg_plakat :
    SbgOBG.Bewilligung.verfahren ⟨2027, 1, 4⟩ SbgOBG.Bewilligung.musterPlakat = some .anzeige := by decide +kernel

/-- **Frage:** In Salzburg will ich am Gasthaus, in dem unser Ball stattfindet, im Jänner 2027 ein ortsübliches Ballplakat
anbringen (Veranstaltung mit überwiegend örtlicher Bedeutung, außerhalb eines Schutzgebiets). Muss ich es anzeigen?
**Antwort:** Nein. § 1 Z 1 der Ortsbildschutz-Befreiungsverordnung nimmt solche Ankündigungen an Objekten, in denen die
Veranstaltung stattfindet, von der Anzeigepflicht aus. -/
theorem salzburg_ballplakat :
    SbgOBG.Bewilligung.verfahren ⟨2027, 1, 4⟩
      { SbgOBG.Bewilligung.musterPlakat with befreiungsverordnung := some .z1 } = some .keines := by decide +kernel

/-- **Frage:** In Salzburg habe ich eine anzeigepflichtige Ankündigung (außerhalb eines Ortsbildschutzgebiets, keine Anlage,
nicht baubewilligungspflichtig, keine Ausnahme) am Montag, 4. Jänner 2027, vollständig angezeigt. Bis Donnerstag,
4. März 2027, ist nichts untersagt worden. Darf ich sie am Freitag, 5. März, anbringen?
**Antwort:** Ja. Die Zwei-Monats-Frist des § 5 Abs 1 ist am 4. März abgelaufen. -/
theorem salzburg_nach_zwei_monaten :
    SbgOBG.Bewilligung.darfAnbringen none ⟨2027, 1, 4⟩ none none false ⟨2027, 3, 5⟩ = some .ja := by decide +kernel

/-- **Frage:** In Salzburg steht eine 1998 errichtete Werbetafel ohne Berechtigung unverändert. Ist die Übertretung nach § 37
Abs 1 Z 1 im Jänner 2027 verjährt?
**Antwort:** Nein. Nach § 37 Abs 3 endet der Tatbestand erst mit der Beseitigung; vorher beginnt keine Verjährungsfrist. Für
Zustände, die bis zum 1. September 1996 herbeigeführt wurden, antwortet das Modell nicht. -/
theorem salzburg_tafel_verjaehrt_nicht :
    SbgOBG.Strafen.pruefeVerjaehrung .ankuendigung (some kalender2026) ⟨1998, 5, 1⟩ none ⟨2027, 1, 4⟩ 0 [] (tagNr 2027 1 4)
      = some .dauert := by decide +kernel

/-- **Frage:** In der Steiermark will ich in einem Schutzgebiet (nicht in Graz) ein geschütztes Gebäude im Jänner 2027 ganz
abbrechen. Kann ich dafür eine Abbruchbewilligung bekommen?
**Antwort:** Nein. § 3 Abs 3 Ortsbildgesetz 1977: Für geschützte Gebäude ist sie unzulässig. -/
theorem steiermark_abbruch :
    StmkOBG.Bewilligung.verfahren ⟨2027, 1, 4⟩ .schutzgebiet true .abbruch = some .unzulaessig := by decide +kernel

/-- **Frage:** Gilt das Steiermärkische Ortsbildgesetz 1977 für einen Abbruch in Graz?
**Antwort:** Nein. Nach § 1 Abs 1 ist die Landeshauptstadt Graz ausgenommen. Für Schutzgebiete in Graz gilt das Grazer
Altstadterhaltungsgesetz 2008; dieses ist hier nicht geprüft. -/
theorem steiermark_graz :
    StmkOBG.Bewilligung.verfahren ⟨2027, 1, 4⟩ .graz true .abbruch = some .nichtAnwendbar := by decide +kernel

/-- **Frage:** In Kärnten will ich im Ortsbereich im Jänner 2027 einen nicht ortsfesten Plakatständer aufstellen. Brauche ich
eine Bewilligung?
**Antwort:** Nein. § 6 Abs 1 nimmt ihn von der Bewilligung aus; er ist aber nach § 7a anzuzeigen, und aufgestellt werden darf
er nur, wo eine Verordnung nach § 5 Abs 3 das zulässt. -/
theorem kaernten_staender :
    KtnOBG.Bewilligung.verfahren ⟨2027, 1, 4⟩ true .nichtOrtsfesterPlakatstaender = some .anzeige := by decide +kernel

/-- **Frage:** In Kärnten wurde meine ohne Bewilligung errichtete Werbeanlage nachträglich rechtskräftig bewilligt (am
1. März 2027); ich wurde nie verfolgt. Kann mich die Behörde am 1. Juni 2028 noch wegen der Errichtung bestrafen?
**Antwort:** Nein. Mit der Rechtskraft der Bewilligung endete das Verhalten (§ 15 Abs 4 K-OBG), und ohne Verfolgungshandlung
binnen eines Jahres ist die Verfolgung verjährt (§ 31 Abs 1 VStG). -/
theorem kaernten_nachtraegliche_bewilligung :
    KtnOBG.Strafen.pruefeVerjaehrung (some kalender2026) none (some ⟨2027, 3, 1⟩) 0 [] (tagNr 2028 6 1)
      = some (.geprueft .verfolgungsverjaehrt) := by decide +kernel

/-- **Frage:** Und wäre es in Salzburg ebenso, wenn eine 1998 errichtete Ankündigungsanlage nachträglich bewilligt, aber nicht
beseitigt wurde?
**Antwort:** Offen. § 37 Abs 3 nennt nur die Beseitigung des rechtswidrigen Zustandes; ob eine nachträgliche Bewilligung den
Zustand rechtmäßig macht, sagt er nicht. Am Ergebnis hängt es: Liest man die Bewilligung als Ende, ist die Verfolgung am
1. Juni 2028 verjährt, liest man nur die Beseitigung, läuft noch keine Frist. -/
theorem salzburg_nachtraegliche_bewilligung_offen :
    SbgOBG.Strafen.pruefeVerjaehrungMitBewilligung .ankuendigungsanlage (some kalender2026) ⟨1998, 5, 1⟩ none
      (some ⟨2027, 3, 1⟩) ⟨2027, 3, 1⟩ 0 [] (tagNr 2028 6 1) = none := by decide +kernel

end AustrianLawLean.Fragen.Ortsbild
