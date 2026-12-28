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
/-- **Frage:** Sie sind Vertragsbedienstete des Landes Oberösterreich und haben zwei Nebenjobs mit zusammen 450 Euro im Monat. Müssen Sie
vorher um Genehmigung ansuchen?
    **Antwort:** Ja (Stand Dezember 2026). Bei mehreren Nebenbeschäftigungen zählt die Summe; über 400 Euro im Kalendermonat
    braucht es ein schriftliches Ansuchen (§ 14 Abs 4). Angenommen ist, dass Sie keine Konsiliarfachärztin sind. -/
theorem frage_ooe_nebenjob_summe : ansuchenNoetig ⟨2026, 12, 28⟩ [20000, 25000] false = some true := by decide

open AustrianLawLean.OoeLVBG.Zuteilung in
/-- **Frage:** Sie sind Vertragsbedienstete des Landes Oberösterreich und sollen ohne Ihre Zustimmung 92 Tage in einem Jahr einer anderen
Dienststelle zugeteilt werden, obwohl der Dienstbetrieb auch anders aufrechterhalten werden könnte. Darf das Land das?
    **Antwort:** Nein. Ohne Zustimmung sind es höchstens 13 Wochen (§ 10a Abs 2); darüber hinaus nur, wenn der Betrieb anders
    nicht aufrechtzuerhalten ist (Abs 3). Gezählt sind hier Kalendertage. -/
theorem frage_ooe_zuteilung_92_tage : zulaessig { muster with tageJeKalenderjahr := [92] } = some .nein := by decide

open AustrianLawLean.OoeLVBG.Bezuege in
/-- **Frage:** Sie arbeiten beim Land Oberösterreich, fallen nicht unter das Gehaltsgesetz 2001 und bekommen die Beurteilung „nicht
entsprechend“. Kostet Sie das 10 Prozent zusätzlich zur entfallenen Leistungszulage?
    **Antwort:** Nein. Der Entfall der Leistungszulage wird in die 10 Prozent eingerechnet (§ 15 Abs 4). Bei 3 000 Euro Bezug
    (ohne Kinderbeihilfe, mit der Zulage) und 200 Euro entfallener Zulage bleibt ein Abzug von 100 Euro. -/
theorem frage_ooe_kuerzung_leistungszulage : abzugBeurteilung ⟨2026, 12, 28⟩ false 300000 20000 = some 10000 := by decide +kernel

open AustrianLawLean.OoeLVBG.Bezuege in
/-- **Frage:** Sie sind Vertragsbedienstete oder Vertragsbediensteter in Oberösterreich und können die verlangte ärztliche Bescheinigung
wegen unabwendbarer Hindernisse nicht vorlegen, die Sie glaubhaft machen. Verlieren Sie die Bezüge?
    **Antwort:** Nein (§ 13 Abs 5 Oö. Landesvertragsbedienstetengesetz). -/
theorem frage_ooe_hindernis : bezuegeEntfallen .ja .ja = .nein := by decide

open AustrianLawLean.OoeLVBG.Mandat in
/-- **Frage:** Sie sind vollbeschäftigt im Dienst des Landes Oberösterreich und Abgeordnete zum Landtag. Können Sie mit nur 40 Prozent
Freistellung weiterarbeiten?
    **Antwort:** Nein. Die Dienstverpflichtung darf 50 Prozent nicht überschreiten, also brauchen Sie mindestens 50 Prozent
    Freistellung (§ 30a Abs 1). Angenommen ist, dass Sie keine Funktion wie den Klubvorsitz haben (§ 30c). -/
theorem frage_ooe_landtag_40_prozent : freistellungGenuegt ⟨2026, 12, 28⟩ 100 40 = some false := by decide

open AustrianLawLean.OoeLVBG.Jubilaeum in
/-- **Frage:** Sie arbeiten beim Land Oberösterreich, fallen nicht unter das Gehaltsgesetz 2001 und sind genau zwei Jahre vor dem Jubiläum
der Pensionskasse beigetreten. Bekommen Sie 80 Prozent der Jubiläumszuwendung?
    **Antwort:** Offen. Die Zeile „1 bis 2 Jahre“ nennt 80 Prozent, die Zeile „2 bis 3 Jahre“ 70 Prozent, und beide enthalten
    genau zwei Jahre. -/
theorem frage_ooe_jubilaeum_zwei_jahre : saetze false ⟨2024, 1, 1⟩ ⟨2026, 1, 1⟩ = some [70, 80] := by decide +kernel

end AustrianLawLean.Fragen.OoeLandesdienstBezuege
