import AustrianLawLean.OoeLVBG.Zuteilung
import AustrianLawLean.OoeLVBG.Nebenbeschaeftigung
import AustrianLawLean.OoeLVBG.Bezuege
import AustrianLawLean.OoeLVBG.Mandat
import AustrianLawLean.OoeLVBG.Jubilaeum

/-!
# Fragen: Vertragsbedienstete des Landes Oberösterreich (Pflichten, Bezüge, Mandate)

Beispielfragen an die Module des Oö. Landes-Vertragsbedienstetengesetzes. Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.OoeLandesdienstBezuege

/-! ## Landesdienst Oberösterreich: Nebenbeschäftigung, Zuteilung, Bezüge, Mandat, Jubiläum -/

open AustrianLawLean.OoeLVBG.Nebenbeschaeftigung in
/-- **Frage:** Eine Vertragsbedienstete des Landes Oberösterreich hat zwei Nebenjobs mit zusammen 450 Euro im Monat. Muss sie vorher um
Genehmigung ansuchen?
    **Antwort:** Ja (Stand Dezember 2026). Bei mehreren Nebenbeschäftigungen zählt die Summe; über 400 Euro im Kalendermonat braucht es ein schriftliches
    Ansuchen (§ 14 Abs 4). Angenommen ist, dass sie keine Konsiliarfachärztin ist. -/
theorem frage_ooe_nebenjob_summe : ansuchenNoetig ⟨2026, 12, 28⟩ [20000, 25000] false = some true := by decide

open AustrianLawLean.OoeLVBG.Zuteilung in
/-- **Frage:** Darf das Land Oberösterreich eine Vertragsbedienstete ohne ihre Zustimmung 92 Tage in einem Jahr an eine andere
Dienststelle zuteilen, obwohl der Dienstbetrieb auch anders aufrechterhalten werden könnte?
    **Antwort:** Nein. Ohne Zustimmung sind es höchstens 13 Wochen (§ 10a Abs 2); darüber nur, wenn der Betrieb anders nicht
    aufrechtzuerhalten ist (Abs 3). Gezählt werden im Modell Kalendertage. -/
theorem frage_ooe_zuteilung_92_tage : zulaessig { muster with tageJeKalenderjahr := [92] } = some .nein := by decide

open AustrianLawLean.OoeLVBG.Bezuege in
/-- **Frage:** Kostet eine Dienstbeurteilung „nicht entsprechend“ 10 Prozent zusätzlich zur entfallenen Leistungszulage?
    **Antwort:** Nein. Der Entfall der Leistungszulage wird in die 10 Prozent eingerechnet (§ 15 Abs 4); zum Beispiel bleibt bei 3 000 Euro
    Bezug (ohne Kinderbeihilfe, die Zulage vor ihrem Entfall mitgerechnet) und 200 Euro entfallener Zulage ein Abzug von 100 Euro. Gilt für Bedienstete, auf die das Oö. GG 2001 nicht anzuwenden ist. -/
theorem frage_ooe_kuerzung_leistungszulage : abzugBeurteilung ⟨2026, 12, 28⟩ false 300000 20000 = some 10000 := by decide +kernel

open AustrianLawLean.OoeLVBG.Bezuege in
/-- **Frage:** Verliert man die Bezüge, wenn man die ärztliche Bescheinigung nicht vorlegt, obwohl unabwendbare Hindernisse bestanden
haben, die man glaubhaft macht?
    **Antwort:** Nein (§ 13 Abs 5). -/
theorem frage_ooe_hindernis : bezuegeEntfallen .ja .ja = .nein := by decide

open AustrianLawLean.OoeLVBG.Mandat in
/-- **Frage:** Kann eine vollbeschäftigte Landtagsabgeordnete im Landesdienst bei einer Freistellung von nur 40 Prozent weiterarbeiten?
    **Antwort:** Nein. Die Dienstverpflichtung darf 50 Prozent nicht überschreiten, also braucht es mindestens 50 Prozent Freistellung
    (§ 30a Abs 1). Angenommen ist, dass kein Fall des § 30c vorliegt (etwa Klubvorsitz). -/
theorem frage_ooe_landtag_40_prozent : freistellungGenuegt ⟨2026, 12, 28⟩ 100 40 = some false := by decide

open AustrianLawLean.OoeLVBG.Jubilaeum in
/-- **Frage:** Jemand (nicht unter dem Oö. GG 2001) ist genau zwei Jahre vor dem Jubiläum der Pensionskasse beigetreten. Sind es 80 Prozent der Jubiläumszuwendung?
    **Antwort:** Offen. Die Zeile „1 bis 2 Jahre“ nennt 80 Prozent, die Zeile „2 bis 3 Jahre“ 70 Prozent, und beide enthalten
    genau zwei Jahre. -/
theorem frage_ooe_jubilaeum_zwei_jahre : saetze false ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = some [70, 80] := by decide +kernel

end AustrianLawLean.Fragen.OoeLandesdienstBezuege
