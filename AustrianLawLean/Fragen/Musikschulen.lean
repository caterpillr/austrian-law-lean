import AustrianLawLean.KtnMSchG.Schulgeld
import AustrianLawLean.NOeMSchG.Schulgeld
import AustrianLawLean.OoeMSchG.Schulgeld
import AustrianLawLean.TirMSchG.Schulgeld

/-!
# Fragen: Schulgeld an Landesmusikschulen (Kärnten, Niederösterreich, Oberösterreich, Tirol)

Beispielfragen an die Module `KtnMSchG.Schulgeld`, `NOeMSchG.Schulgeld`, `OoeMSchG.Schulgeld` und `TirMSchG.Schulgeld`. Die
Antworten gelten im Modell und für die Fassungen vom 23. Dezember 2026 (siehe Dateikopf der Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Musikschulen

open AustrianLawLean.Grundlagen.Wertung

open AustrianLawLean.KtnMSchG.Schulgeld in
/-- **Frage:** Sie besuchen in Kärnten eine Musikschule des Landes und haben einen besonders berücksichtigungswürdigen Grund. Kann Ihnen
die Landesregierung das Schulgeld erlassen?
**Antwort:** Ja, sie kann es, muss es aber nicht. In Kärnten hört sie vorher die Musikschule an. -/
theorem ms_ktn_schulgeld_erlass :
    ermaessigungNachGrund true .ja = .ja ∧ ermaessigungNachGrund true .offen = .offen ∧ ermaessigungNachGrund false .ja = .nein := by decide

open AustrianLawLean.KtnMSchG.Schulgeld in
/-- **Frage:** Sie haben in Kärnten das Schulgeld voll bezahlt und können das Schuljahr wegen eines Umzugs nicht beenden. Bekommen Sie Geld
zurück?
**Antwort:** Ja, wenn der Umzug als besonders berücksichtigungswürdiger Grund anerkannt wird. In Kärnten ist dann anteilig zurückzuzahlen.
Wie genau gerechnet wird, sagt das Gesetz nicht. -/
theorem ms_ktn_schulgeld_umzug :
    rueckerstattungZumStichtag ⟨2026, 12, 23⟩ true true .ja = some .ja ∧
    rueckerstattungZumStichtag ⟨2026, 12, 23⟩ true false .ja = some .offen := by decide +kernel

open AustrianLawLean.NOeMSchG.Schulgeld in
/-- **Frage:** Sie haben in Niederösterreich einen sozialen Grund. Darf die Musikschule Ihnen mehr als die Hälfte des Schulgeldes erlassen,
aber nicht alles?
**Antwort:** Nein. In Niederösterreich sind Ermäßigungen bis zur Hälfte zulässig. -/
theorem ms_noe_mehr_als_haelfte :
    ermaessigungNachStichtag ⟨2026, 12, 23⟩ .ja .ja 501 1000 = some .nein ∧
    ermaessigungNachStichtag ⟨2026, 12, 23⟩ .ja .nein 500 1000 = some .ja := by decide +kernel

open AustrianLawLean.NOeMSchG.Schulgeld in
/-- **Frage:** Sie wohnen außerhalb des Gebietes Ihrer Musikschule in Niederösterreich. Darf sie von Ihnen mehr Schulgeld verlangen?
**Antwort:** Ja. In Niederösterreich darf der Erhalter dafür ein höheres Schulgeld festlegen. Er muss es aber nicht. -/
theorem ms_noe_auswaerts :
    erhoehungNachStichtag ⟨2026, 12, 23⟩ false false true = some true := by decide +kernel

open AustrianLawLean.OoeMSchG.Schulgeld in
/-- **Frage:** Sie haben in Oberösterreich keinen Antrag gestellt. Bekommen Sie beim Schulgeld der Landesmusikschule trotzdem eine
Ermäßigung?
**Antwort:** Nein. In Oberösterreich gibt es Ermäßigung oder Erlass nur auf Antrag. -/
theorem ms_ooe_ohne_antrag :
    ermaessigungNachAntrag false .ja = .nein := by decide

open AustrianLawLean.TirMSchG.Schulgeld in
/-- **Frage:** Haben Sie in Tirol an der Landesmusikschule Anspruch auf eine Ermäßigung des Schulgeldes?
**Antwort:** Offen. Das Tiroler Musikschulgesetz regelt keine Ermäßigung. Fragen Sie bei der Musikschule. -/
theorem ms_tir_ermaessigung :
    ermaessigungNachGesetz = none := by decide

open AustrianLawLean.TirMSchG.Schulgeld in
/-- **Frage:** Ihre Gemeinde in Tirol erbringt ein Drittel der Leistungen für eine Landesmusikschule. Bekommt sie ein Drittel der Einnahmen
aus dem Schulgeld?
**Antwort:** Ja. In Tirol richtet sich die Aufteilung nach dem Verhältnis der Leistungen. Von 10 Euro sind das rund 3,33 Euro. -/
theorem ms_tir_ein_drittel :
    anteilCent 1 3 1000 = some 333 := by decide

end AustrianLawLean.Fragen.Musikschulen
