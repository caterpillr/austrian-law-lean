import AustrianLawLean.KtnFLG.Teilung
import AustrianLawLean.KtnFLG.Agrargemeinschaft
import AustrianLawLean.KtnFLG.Regelung

/-!
# Fragen: Agrargemeinschaften in Kärnten, Teilung und Regelung

Beispielfragen an die Module `KtnFLG.Teilung`, `KtnFLG.Agrargemeinschaft` und `KtnFLG.Regelung`. Die Antworten gelten im
Modell und für den 27. Dezember 2026. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FlurTeilungKtn

open AustrianLawLean.Grundlagen.Wertung (Wertung)

open AustrianLawLean.KtnFLG.Agrargemeinschaft in
/-- **Frage:** Sie haben in einer Kärntner Agrargemeinschaft ein an Ihren Hof gebundenes Anteilsrecht und wollen es an die
    Gemeinschaft selbst abgeben. Verlangt § 49 Abs 4 dafür einen Beschluss der Vollversammlung?
    **Antwort:** Nein. In Kärnten verlangt § 49 Abs 4 den Beschluss nur, wenn das Recht an eine bisher nicht beteiligte
    Liegenschaft gehen soll. Die übrigen Voraussetzungen und die Bewilligung der Agrarbehörde braucht es trotzdem. -/
theorem frage_absonderung_an_gemeinschaft :
    absonderungBewilligbar .gemeinschaft .ja .nein .nein .nein = .ja := by decide

open AustrianLawLean.KtnFLG.Agrargemeinschaft in
/-- **Frage:** Sie wollen in Kärnten ein Anteilsrecht mit Ihrem Hof verbinden, der bisher nicht an der Agrargemeinschaft beteiligt
    ist. Die Vollversammlung lehnt ab. Darf die Agrarbehörde trotzdem bewilligen?
    **Antwort:** Nein. In Kärnten braucht es dafür den zustimmenden Beschluss der Vollversammlung (§ 49 Abs 4 K-FLG). -/
theorem frage_absonderung_ohne_beschluss :
    absonderungBewilligbar .neueLiegenschaft .ja .nein .nein .nein = .nein := by decide

open AustrianLawLean.KtnFLG.Agrargemeinschaft in
/-- **Frage:** Sie teilen in Kärnten Ihren Hof und geben 1 500 Quadratmeter ab. Die Anteilsrechte bleiben beim Hof. Muss die
    Agrarbehörde die Bestimmung darüber genehmigen?
    **Antwort:** Nein. In Kärnten entfällt die Genehmigung bis 2 000 Quadratmeter, wenn die Anteilsrechte bleiben. -/
theorem frage_trennstueck : teilungsGenehmigungNoetig 1500 true = false := by decide

open AustrianLawLean.KtnFLG.Agrargemeinschaft in
/-- **Frage:** Ihre nicht körperschaftlich eingerichtete Kärntner Agrargemeinschaft will einen neuen Forstweg bauen (wichtige
    Veränderung). 60 Prozent der Anteile stimmen dafür, es gibt keinen Bescheid und keine abweichende Vereinbarung. Reicht das?
    **Antwort:** Nein. In Kärnten braucht es zwei Drittel der Anteile oder einen Bescheid der Agrarbehörde. -/
theorem frage_forstweg : beschlussOhneKoerperschaft true false 100 60 40 = some .nein := by decide

open AustrianLawLean.KtnFLG.Teilung in
/-- **Frage:** In Ihrer Kärntner Agrargemeinschaft sind sich alle einig und haben ein Übereinkommen geschlossen, das weder der
    Volkswirtschaft noch der Landeskultur widerspricht. Ist die Teilung zulässig, auch wenn sie der Agrarstruktur nicht dient?
    **Antwort:** Ja. In Kärnten braucht eine Teilung im Einvernehmen die drei Voraussetzungen nicht. -/
theorem frage_teilung_einvernehmen : teilungZulaessig ⟨.nein, .nein, .nein⟩ true .nein = .ja := by decide

open AustrianLawLean.KtnFLG.Teilung in
/-- **Frage:** Sie sind einer von 31 Rechtsnachfolgern ehemaliger Untertanen in Kärnten und wollen die Hauptteilung beantragen.
    Nur 10 unterschreiben. Genügt das?
    **Antwort:** Nein. In Kärnten braucht es mindestens ein Drittel, hier 11. -/
theorem frage_hauptteilung_drittel :
    antragHauptteilungGenuegt 20261227 .rechtsnachfolger 31 10 = some false := by decide

open AustrianLawLean.KtnFLG.Regelung in
/-- **Frage:** In Ihrer Kärntner Agrargemeinschaft mit 100 Nutzungsberechtigten begehren 10 die Regelung. Genügt das für den
    Antrag?
    **Antwort:** Ja. In Kärnten reicht ein Zehntel. -/
theorem frage_regelungsantrag : regelungsantragGenuegt 20260101 100 10 = some true := by decide

open AustrianLawLean.KtnFLG.Regelung in
/-- **Frage:** Ihre Kärntner Agrargemeinschaft ohne Forstbesitz hat eine Alm mit 40 Hektar, ihr nachhaltiger Ertrag sind 250
    Zentner Mittelheu. Darf der Wirtschaftsplan entfallen?
    **Antwort:** Nein. In Kärnten müssen bei Almen die Fläche (höchstens 50 Hektar) und der Ertrag (höchstens 200 Zentner)
    passen. -/
theorem frage_alm_ertrag : wirtschaftsplanEntbehrlich none (some ⟨4000, 250⟩) = some .nein := by decide

open AustrianLawLean.KtnFLG.Regelung in
/-- **Frage:** Ihr Kärntner Gemeinschaftsbesitz hat einen kleinen Wald (20 Hektar) und eine große Alm (90 Hektar, 500 Zentner).
    Darf der Wirtschaftsplan entfallen?
    **Antwort:** Offen. Das Kärntner Gesetz sagt nicht, ob der Verzicht dann alles, nur den Wald oder gar nichts betrifft. -/
theorem frage_wald_und_alm :
    wirtschaftsplanEntbehrlich (some ⟨2000, 50⟩) (some ⟨9000, 500⟩) = some .offen := by decide

open AustrianLawLean.KtnFLG.Regelung in
/-- **Frage:** Bei einer Zusammenlegung in Kärnten soll Ihr Wirtschaftswald von 4 Hektar auf 1,9 Hektar schrumpfen. Braucht es
    Ihre Zustimmung?
    **Antwort:** Ja. In Kärnten braucht es sie, weil die Änderung größer als 50 Prozent ist. -/
theorem frage_wald_halb : waldAenderungZustimmungNoetig 400 190 = some true := by decide

end AustrianLawLean.Fragen.FlurTeilungKtn
