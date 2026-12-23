import AustrianLawLean.UbG.Voraussetzungen
import AustrianLawLean.UbG.Kontrolle
import AustrianLawLean.HeimAufG.Freiheitsbeschraenkung

/-!
# Fragen: Unterbringung und Freiheitsbeschränkung

Beispielfragen an die Module von AP 135 (Unterbringungsgesetz, Heimaufenthaltsgesetz). Die Antworten gelten im Modell (siehe Dateikopf der
Module). Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.Unterbringung

/-! ## Unterbringung: Verlangen und Dauer -/

open UbG.Voraussetzungen in
/-- **Frage:** Ich war psychisch schwer krank und habe mich selbst gefährdet. Ich habe schriftlich verlangt, in der psychiatrischen Abteilung aufgenommen zu werden, war aber damals so verwirrt,
    dass ich nicht einsehen konnte, was ich da unterschreibe. Ist eine Unterbringung auf mein Verlangen zulässig? **Antwort:** Nein, die Unterbringung auf Verlangen verlangt, dass die Person entscheidungsfähig ist
    (§ 4 Abs 1 UbG); ein Verlangen einer nicht entscheidungsfähigen Person genügt nicht, auch wenn es eigenhändig schriftlich und vor dem Abteilungsleiter gestellt wurde. Die Unterbringung ist dann nur ohne Verlangen
    möglich, mit den Regeln über Aufnahme, Anhörung und Beschluss. -/
theorem frage_verlangen_nicht_entscheidungsfaehig :
    aufVerlangen ⟨true, true, false⟩ ⟨false, true, true, true, false⟩ = .nichtEntscheidungsfaehig := by
  decide

open UbG.Voraussetzungen in
open AustrianLawLean.AVG.Fristen (tagNr) in
/-- **Frage:** Ich bin am Montag, 11. Jänner 2027, auf eigenes Verlangen in die psychiatrische Abteilung aufgenommen worden. Darf ich am 23. Februar 2027 ohne ein erneutes Verlangen noch auf mein Verlangen dort untergebracht sein?
    **Antwort:** Nein, die Unterbringung auf Verlangen darf höchstens sechs Wochen dauern, und das Modell rechnet den letzten Tag mit dem 22. Februar 2027 (Beginn plus 42 Tage); darüber hinaus geht es nur mit einem erneuten Verlangen
    und höchstens bis zu zehn Wochen (§ 7 UbG). Am 23. Februar wäre die Unterbringung mit erneutem Verlangen noch zulässig, am 22. Februar auch ohne. Bleiben die Voraussetzungen der Unterbringung nach den sechs Wochen bestehen, kann die Person nach § 11 Z 2 UbG ohne Verlangen weiter untergebracht werden (Aufnahme nach § 10 UbG, das Modell rechnet das nicht). -/
theorem frage_auf_verlangen_sechs_wochen :
    pruefeDauer (tagNr 2027 1 11) (tagNr 2027 2 23) false = .ueberschritten ∧
    pruefeDauer (tagNr 2027 1 11) (tagNr 2027 2 23) true = .innerhalbZehnWochenMitErneutemVerlangen ∧
    pruefeDauer (tagNr 2027 1 11) (tagNr 2027 2 22) false = .innerhalbSechsWochen := by
  decide

/-! ## Unterbringung: Gericht -/

open UbG.Kontrolle in
open AustrianLawLean.AVG.Fristen (tagNr) in
/-- **Frage:** Das Gericht erfährt von meiner Unterbringung durch eine Verständigung, die am Montag, 11. Jänner 2027, nach dem Ende der Amtsstunden bei ihm einlangt. Ist eine Anhörung am Montag, 18. Jänner 2027, noch rechtzeitig?
    **Antwort:** Ja, das Gericht muss sich binnen vier Tagen ab Kenntnis einen persönlichen Eindruck verschaffen (§ 19 Abs 1 UbG); nach Amtsende gilt der nächste Werktag als Tag der Kenntnis (OGH RS0131695), also Dienstag, 12. Jänner. Vier Tage später ist
    Samstag, 16. Jänner, das Fristende verschiebt sich auf Montag, 18. Jänner (Regeln der Zivilprozessordnung über das Fristende, die § 23 Abs 1 des Außerstreitgesetzes sinngemäß anordnet). Wäre die Verständigung vor Amtsende eingelangt, wäre Freitag, 15. Jänner der letzte Tag. -/
theorem frage_anhoerung_montag :
    anhoerungSpaetestens (kenntnisTag (tagNr 2027 1 11) true) = tagNr 2027 1 18 ∧
    anhoerungSpaetestens (kenntnisTag (tagNr 2027 1 11) false) = tagNr 2027 1 15 := by
  decide

/-! ## Heimaufenthalt: Freiheitsbeschränkung -/

open HeimAufG.Freiheitsbeschraenkung in
/-- **Frage:** In einem Pflegeheim ordnet eine Heimhelferin an, dass bei einer demenzkranken Bewohnerin, die nicht allein aufstehen kann, nachts das Bettgitter hochgezogen wird; die Bewohnerin hat nicht zugestimmt. Darf die Heimhelferin
    das anordnen? **Antwort:** Nein, das Bettgitter ist eine Freiheitsbeschränkung, wenn es das Aufstehen unterbindet und die Bewohnerin nicht zustimmt (§ 3 Abs 1 HeimAufG); das gilt auch für eine Bewohnerin, die ohnehin nicht allein aufstehen kann (OGH RS0121221); für Maßnahmen im Rahmen der Pflege darf nur ein von der
    Einrichtung damit betrauter Angehöriger des gehobenen Dienstes für Gesundheits- und Krankenpflege die Anordnung geben (§ 5 Abs 1 Z 2 HeimAufG), nicht eine Heimhelferin. Die Voraussetzungen des § 4 und die Meldung an den Bewohnervertreter bleiben davon unberührt. -/
theorem frage_bettgitter_heimhelferin :
    begriff ⟨.mechanisch, true, false, false⟩ = .freiheitsbeschraenkung ∧
    anordnungsbefugt .pflege .andere = false ∧ anordnungsbefugt .pflege .gehobenerDienstMitBetrauung = true := by
  decide

open HeimAufG.Freiheitsbeschraenkung in
/-- **Frage:** Im selben Pflegeheim will eine Ärztin selbst anordnen, dass das Bettgitter hochgezogen wird, als rein pflegerische Maßnahme ohne Zusammenhang mit einer ärztlichen Behandlung. Darf sie das? **Antwort:** Nein, so lesen wir das Gesetz; eine Entscheidung eines
    Höchstgerichts zu einer Ärztin haben wir nicht gefunden. Pflegerische Beschränkungen ordnet eine diplomierte Pflegeperson an, die das Heim damit betraut hat (§ 5 Abs 1 Z 2 HeimAufG; so auch die Erläuterungen zum Gesetz, ErläutRV 601 BlgNR XXIV. GP 20 f). Sie darf das nur, wenn die
    Voraussetzungen des § 4 erfüllt sind (ernstliche und erhebliche Gefahr, kein schonenderes Mittel), und muss die Bewohnerin aufklären und die Heimleitung verständigen (§ 7). Eine Ärztin ordnet an, wenn die Maßnahme den Ärzten vorbehalten ist, etwa ein ruhigstellendes Medikament, oder damit
    unmittelbar zusammenhängt, etwa ein Sitzgurt bei starker Sedierung (Z 1). Die Bewohnerin, ihre Vertretung oder Vertrauensperson und die Heimleitung können die Beschränkung beim Bezirksgericht überprüfen lassen (§ 11). Ein akuter Notfall ist gesondert zu beurteilen. Stand: 23. Dezember 2026. -/
theorem frage_bettgitter_aerztin :
    anordnungsbefugt .pflege .arzt = false ∧ anordnungsbefugt .aerztlichVorbehalten .arzt = true := by
  decide

open HeimAufG.Freiheitsbeschraenkung in
/-- **Frage:** Ein Mann mit einer geistigen Behinderung, aber ohne psychische Krankheit, gefährdet sich ernstlich und erheblich und kann nicht anders geschützt werden. Kann er in der psychiatrischen Abteilung untergebracht werden? Und
    in seinem Heim in der Freiheit beschränkt? **Antwort:** Nein, in der psychiatrischen Abteilung nicht: Das Unterbringungsgesetz verlangt eine psychische Krankheit, eine geistige Behinderung allein genügt nicht (§ 3 Z 1 UbG, OGH RS0075908). Im Heim ja: Dort genügt
    nach § 4 Z 1 HeimAufG eine psychische Krankheit oder eine geistige Behinderung; die Freiheitsbeschränkung ist dort bei Unerlässlichkeit, Angemessenheit und ohne Möglichkeit anderer Maßnahmen zulässig (mit Anordnung durch eine befugte Person; das Gericht überprüft sie auf Antrag). -/
theorem frage_behinderung_ohne_krankheit :
    UbG.Voraussetzungen.pruefe ⟨false, true, false⟩ = .keinePsychischeKrankheit ∧
    zulaessigkeit ⟨false, true, true, true, true, false⟩ = .zulaessig := by
  decide

end AustrianLawLean.Fragen.Unterbringung
