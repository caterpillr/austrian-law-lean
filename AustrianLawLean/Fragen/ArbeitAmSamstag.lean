import AustrianLawLean.ARG.SamstagUndAufzeichnungen22f
import AustrianLawLean.ARG.StrafenUndUebergang27

/-!
# Fragen: Arbeit am Samstag und verbotene Ruhezeitarbeit

Beispielfragen zu den Modulen über das Arbeitsruhegesetz (`ARG`). Die Antworten gelten im Modell. Kollektivvertrag, Verordnungen und das
Landesrecht zu den Öffnungszeiten können anderes vorsehen.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.ArbeitAmSamstag

open AustrianLawLean.ARG
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Sie sind volljährig und verkaufen in einem gewöhnlichen Modegeschäft, für das keine Verordnung längere Öffnungszeiten erlaubt.
    Dürfen Sie am Samstag bis 19 Uhr arbeiten?
    **Antwort:** Ja, aber die letzte Stunde nur für unbedingt notwendige Abschluss-, Reinigungs- und Instandhaltungsarbeiten. Verkauft werden
    darf bis 18 Uhr. Ihr Kollektivvertrag kann den Samstag stärker einschränken. -/
theorem frage_samstag_modegeschaeft :
    SamstagUndAufzeichnungen22f.samstagNachmittagGedeckt .verkaufsstelle false (19 * 60)
      (AustrianLawLean.OeZG.Offenhaltezeiten.endeSamstag AustrianLawLean.OeZG.Offenhaltezeiten.keine
        AustrianLawLean.OeZG.Offenhaltezeiten.mode) true = some true ∧
    SamstagUndAufzeichnungen22f.samstagNachmittagGedeckt .verkaufsstelle false (19 * 60)
      (AustrianLawLean.OeZG.Offenhaltezeiten.endeSamstag AustrianLawLean.OeZG.Offenhaltezeiten.keine
        AustrianLawLean.OeZG.Offenhaltezeiten.mode) false = some false ∧
    SamstagUndAufzeichnungen22f.mitKollektivvertrag true .nein = .nein := by
  decide

/-- **Frage:** Sie sind volljährig und arbeiten in einem Friseursalon, der mit einem Geschäft vergleichbar ist. Darf man Sie am Samstag bis
    19 Uhr beschäftigen?
    **Antwort:** Ja, für unbedingt notwendige Abschluss-, Reinigungs- und Instandhaltungsarbeiten. Die übrige Arbeit darf nur bis 18 Uhr dauern.
    Eine Verordnung oder ein Kollektivvertrag kann mehr zulassen. Ein Kollektivvertrag kann den Samstag auch stärker einschränken. -/
theorem frage_samstag_friseur :
    SamstagUndAufzeichnungen22f.dienstleistungGedeckt false (19 * 60) true .ja .nein = some .ja ∧
    SamstagUndAufzeichnungen22f.dienstleistungGedeckt false (19 * 60) false .ja .nein = some .nein ∧
    SamstagUndAufzeichnungen22f.dienstleistungGedeckt false (19 * 60) false .ja .ja = some .offen ∧
    SamstagUndAufzeichnungen22f.mitKollektivvertrag true .nein = .nein := by
  decide

/-- **Frage:** Ihr Chef lässt Sie verbotenerweise am Sonntag arbeiten. Droht ihm eine Geldstrafe?
    **Antwort:** Ja, 72 bis 2 180 Euro, im Wiederholungsfall 145 bis 2 180 Euro. Blieb Ihre wöchentliche Ruhe unter 24 Stunden und war das nicht
    erlaubt, sind es bei Wiederholung 218 bis 3 600 Euro. Gilt eine strengere Strafvorschrift, wird nach dieser bestraft. -/
theorem frage_strafe_sonntagsarbeit :
    StrafenUndUebergang27.strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p3 none) false false = some (7200, 218000) ∧
    StrafenUndUebergang27.strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p3 none) true false = some (14500, 218000) ∧
    StrafenUndUebergang27.strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p3 (some (12 * 60, false))) true false = some (21800, 360000) ∧
    StrafenUndUebergang27.strafrahmen27 ⟨2026, 9, 6⟩ (.abs1 .p3 none) false true = none := by
  decide +kernel

/-- **Frage:** Ihr Sonntag wäre eigentlich frei gewesen, Sie haben trotzdem gearbeitet. Muss Ihr Chef das aufschreiben?
    **Antwort:** Ja, mit Ort, Dauer und Art Ihrer Beschäftigung. Auch die gewährte Ersatzruhe gehört in die Aufzeichnungen. Ist Ihre Arbeitszeit
    schriftlich fix eingeteilt, muss nur die Einhaltung bestätigt werden. Abweichungen davon sind laufend aufzuschreiben. -/
theorem frage_aufzeichnung_sonntag :
    SamstagUndAufzeichnungen22f.aufzeichnungPflicht true false = some true ∧
    SamstagUndAufzeichnungen22f.aufzeichnungPflicht false true = some true ∧
    SamstagUndAufzeichnungen22f.aufzeichnungVollstaendig true true false = false := by
  decide

end AustrianLawLean.Fragen.ArbeitAmSamstag
