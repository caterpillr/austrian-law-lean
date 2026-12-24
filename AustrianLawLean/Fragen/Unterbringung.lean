import AustrianLawLean.UbG.Behandlung
import AustrianLawLean.UbG.GefahrImVerzug
import AustrianLawLean.UbG.MinderjaehrigeBehandlung
import AustrianLawLean.UbG.Ueberpruefung
import AustrianLawLean.UbG.Kontrolle
import AustrianLawLean.UbG.Polizei
import AustrianLawLean.UbG.Rechte
import AustrianLawLean.UbG.Voraussetzungen
import AustrianLawLean.VwGVG.Beschwerde
import AustrianLawLean.HeimAufG.Freiheitsbeschraenkung
import AustrianLawLean.HeimAufG.Vertretung
import AustrianLawLean.HeimAufG.Nachpruefung
import AustrianLawLean.HeimAufG.Haftung

/-!
# Fragen: Unterbringung und Freiheitsbeschränkung

Beispielfragen an die Module von AP 135 und später (Unterbringungsgesetz, Heimaufenthaltsgesetz). Die Antworten gelten im Modell (siehe Dateikopf der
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
    und höchstens bis zu zehn Wochen (§ 7 UbG). Am 23. Februar wäre die Unterbringung mit erneutem Verlangen noch zulässig, am 22. Februar auch ohne. Bleiben die Voraussetzungen der Unterbringung nach den sechs Wochen bestehen, kann die Person nach § 11 Z 2 UbG ohne Verlangen weiter untergebracht werden (Aufnahme nach § 10 UbG; ob § 11 Z 2 den Fall erfasst, rechnet `UbG.NachtraeglicheAufnahme`). -/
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

/-! ## Unterbringung: Polizei, Handy, Medikamente (§§ 9, 34, 36 UbG) -/

open UbG.Polizei UbG.Geltung VwGVG.Beschwerde in
/-- **Frage:** Die Polizei hat meinen Bruder ohne Arzt in die Psychiatrie gebracht. Durfte sie das? **Antwort:** Nur ausnahmsweise. Grundsätzlich
    muss die Polizei ihn zuerst zu einem Arzt bringen oder einen Arzt holen; nur wenn dieser die Voraussetzungen bescheinigt, darf er in die
    Psychiatrie (§ 9 Abs 1 und 2 UbG). Ohne Untersuchung geht es nur in den Fällen des § 9 Abs 3: etwa wenn die Polizei aus besonderen Gründen
    eine psychische Krankheit mit ernstlicher und erheblicher Gefahr annimmt und ein Arzt nicht zumutbar zu bekommen ist oder Gefahr im Verzug
    vorliegt, wenn ein beigezogener behandelnder Facharzt oder Notarzt die Voraussetzungen nachvollziehbar bejaht, oder wenn er ohne Verlangen
    untergebracht war und höchstens sieben Tage weg ist. Liegt kein Fall vor, war es ohne Bescheinigung nicht erlaubt. Die Vorführung bekämpft
    man mit einer Maßnahmenbeschwerde beim Landesverwaltungsgericht, binnen sechs Wochen ab Kenntnis (§ 7 Abs 4 VwGVG); daneben prüft das
    Gericht die Unterbringung selbst. Praktisch: Sprechen Sie mit der Patientenanwaltschaft in der Abteilung. Wenn jemand in einer akuten Krise
    ist: Rettung 144 oder Telefonseelsorge 142. Keine Rechtsauskunft. Stand: 24. Dezember 2026. -/
theorem frage_polizei_ohne_arzt :
    abs3 neu keinFall = .geprueft .ausgeschlossen ∧ abs3 neu { keinFall with notarztBehandlung := .ja } = .geprueft .darf ∧
    abs3 neu { keinFall with gefahrImVerzug := .ja } = .geprueft .ausgeschlossen ∧
    beschwerdefristWochen .zwangsgewalt = 6 := by
  decide

open UbG.Rechte UbG.Geltung in
/-- **Frage:** In der Psychiatrie wurde mir das Handy abgenommen. Dürfen die das? **Antwort:** Nur, wenn es unbedingt nötig ist, um eine
    krankheitsbedingte, ernstliche und erhebliche Gefahr für Leben oder Gesundheit abzuwehren (§ 3 Z 1 UbG) oder die Rechte anderer
    Patientinnen und Patienten zu schützen, und wenn es nicht außer Verhältnis steht (§ 34 Abs 2 UbG). Ein bloßer Verstoß gegen die Hausordnung
    reicht nicht (dazu OGH RS0125675 zum früheren Recht). Briefe und der Kontakt mit der Patientenanwaltschaft dürfen nie eingeschränkt werden
    (§ 34 Abs 1). Die Ärztin oder der Arzt muss die Einschränkung besonders anordnen, begründet in der Krankengeschichte festhalten und Ihnen
    mitteilen. Sie können verlangen, dass das Gericht sofort darüber entscheidet. Das gilt für Volljährige; für Minderjährige gelten zusätzliche
    Regeln. Praktisch: Sagen Sie das der Patientenanwältin oder dem Patientenanwalt. Keine Rechtsauskunft. Stand: 24. Dezember 2026. -/
theorem frage_handy_abgenommen :
    kontaktArt neu true .sonstigerKontakt ⟨.nein, .nein, .ja⟩ = .geprueft .nichtZulaessig ∧
    kontaktArt neu true .vertreter ⟨.ja, .ja, .ja⟩ = .geprueft .nichtZulaessig ∧
    gerichtlicheKontrolle neu true .patient true = .geprueft true := by
  decide

open UbG.Behandlung UbG.Geltung in
/-- **Frage:** Ich bin untergebracht. Muss ich Medikamente nehmen? **Antwort:** Wenn Sie volljährig und entscheidungsfähig sind, darf man Sie
    nur mit Ihrer Einwilligung behandeln, bei schweren Eingriffen nur mit schriftlicher (§ 36 Abs 1 UbG); eine Ausnahme gibt es für
    unaufschiebbare Fälle (§ 37). Wenn Sie nicht entscheidungsfähig sind, braucht es die Zustimmung Ihrer gewählten oder gesetzlichen Vertretung;
    haben Sie keine, darf ohne Zustimmung behandelt werden, und die Patientenanwaltschaft wird verständigt (§ 36 Abs 3), sie ist aber nicht diese
    Vertretung. Sie können nach Belehrung verlangen, dass das Gericht vor der Behandlung entscheidet (§ 36a Abs 1 Z 3). Gerechnet ist der Fall ohne
    Patientenverfügung: Eine verbindliche Ablehnung darin geht grundsätzlich vor. Für Minderjährige gelten eigene Regeln (§ 40d), siehe die Frage zum Kind. Praktisch: Sagen Sie, wenn Sie nicht einverstanden sind, und wenden Sie sich an die Patientenanwaltschaft. Keine Rechtsauskunft.
    Stand: 24. Dezember 2026. -/
theorem frage_medikamente_nehmen :
    zustimmung neu (fall .ja .nein false) = .geprueft (.einwilligung .nein) ∧
    zustimmung neu (fall .nein .nein true) = .geprueft (.vertreterZustimmung .nein) ∧
    zustimmung neu (fall .nein .nein false) = .geprueft .ohneMitVerstaendigung ∧
    gericht neu (fall .ja .nein false) ⟨false, .offen, true, false⟩ = .geprueft .ja ∧
    gericht neu (fall .nein .ja true) ⟨false, .offen, false, false⟩ = .geprueft .ja := by
  decide

/-! ## Unterbringung: Notfall, Kinder, nachträgliche Prüfung (§§ 37, 38a, 40d UbG) -/

open UbG.GefahrImVerzug in
/-- **Frage:** Ich bin in der Psychiatrie untergebracht. Darf man mich im Notfall ohne meine Einwilligung behandeln? **Antwort:** Ja, wenn das Warten auf Aufklärung, Einwilligung oder Gericht Ihr Leben gefährden, Ihre
    Gesundheit schwer schädigen oder starke Schmerzen bedeuten würde (§ 37 UbG). Die Erläuterungen zum Gesetz sagen, § 37 solle auch vor schwerem seelischem Leid bewahren. Dann werden Sie und Ihre Vertretung nicht vorher gefragt; die Vertretung wird danach verständigt.
    Hatten Sie schon klar abgelehnt und waren entscheidungsfähig, darf nach der Rechtsprechung zum früheren Recht trotzdem nicht behandelt werden (OGH 7 Ob 168/18h). Bei einer
    Patientenverfügung ist das nicht entschieden. Praktisch: Sagen Sie, was Sie nicht wollen, und wenden Sie sich an die Patientenanwaltschaft. In einer akuten Krise: Rettung 144
    oder Telefonseelsorge 142. Keine Rechtsauskunft. Stand: 24. Dezember 2026. -/
theorem frage_notfall_behandlung :
    gefahrImVerzug ⟨.ja, .nein, .nein, .ja⟩ = .ja ∧ gefahrImVerzug ⟨.nein, .nein, .ja, .ja⟩ = .ja ∧
    gefahrImVerzug ⟨.ja, .nein, .nein, .nein⟩ = .nein ∧
    gegenWeigerung ⟨.ja, .nein, .nein, .ja⟩ .nein .patient = .nein ∧ gegenWeigerung ⟨.ja, .nein, .nein, .ja⟩ .nein .patientenverfuegung = .offen := by
  decide

open UbG.MinderjaehrigeBehandlung UbG.Geltung in
/-- **Frage:** Mein Kind ist 15 und in der Psychiatrie. Wer entscheidet über die Behandlung? **Antwort:** Kann Ihr Kind die Sache verstehen (bei 14 und älter wird das im Zweifel
    angenommen), entscheidet es selbst. Bei einem schweren Eingriff muss Ihr Kind schriftlich einwilligen und Sie als Erziehungsberechtigte schriftlich zustimmen (§ 40d Abs 1 UbG). Kann es das nicht,
    entscheiden Sie (Abs 2). Vor der Behandlung kann das Gericht angerufen werden: von Ihrem Kind (nach Belehrung), von der Vertretung oder der Abteilungsleitung (Abs 3). Stimmen Sie bei einem Kind, das
    die Sache nicht verstehen kann, nicht zu und gefährdet das sein Wohl, entscheidet das Gericht vorher von sich aus und kann die Behandlung trotz fehlender Zustimmung für zulässig erklären (Abs 4, § 36a Abs 2). Im Notfall gilt § 37.
    Praktisch: Fragen Sie nach der Patientenanwaltschaft. Hilfe für Kinder und Jugendliche: Rat auf Draht 147; in einer akuten Krise Rettung 144. Keine Rechtsauskunft. Stand: 24. Dezember 2026. -/
theorem frage_kind_behandlung :
    zustimmung40d neu 15 .offen .nein .nein = .geprueft (some (.braucht ⟨some .formfrei, none⟩)) ∧
    zustimmung40d neu 15 .ja .ja .nein = .geprueft (some (.braucht ⟨some .schriftlich, some .schriftlich⟩)) ∧
    zustimmung40d neu 15 .nein .nein .nein = .geprueft (some (.braucht ⟨none, some .formfrei⟩)) ∧
    gerichtAbs3 neu ⟨2024, 1, 8⟩ 15 true true false false .nein = .geprueft (some .ja) ∧
    gerichtAbs4 neu 15 .nein .ja .ja .nein = .geprueft (some .ja) ∧ ersetzt neu true true = .geprueft true := by
  decide

open UbG.Ueberpruefung UbG.Geltung in
/-- **Frage:** Die Unterbringung ist vorbei. Kann ich noch prüfen lassen, ob sie erlaubt war? **Antwort:** Ja, wenn seit dem Ende nicht mehr als drei Jahre vergangen sind: Sie oder Ihre
    Vertretung können beim Bezirksgericht einen Antrag stellen (§ 38a Abs 1 UbG), auch zu Beschränkungen und Behandlungen. Das gilt für Verfahren, die nach dem 30. Juni 2023 begonnen haben.
    Beispiel: Endet die Unterbringung am 1. März 2024, ist der Antrag bis 1. März 2027 möglich. Praktisch: Die Patientenanwaltschaft hilft beim Antrag. Wenn Sie wieder in einer Krise sind:
    Telefonseelsorge 142 oder Rettung 144. Keine Rechtsauskunft. Stand: 24. Dezember 2026. -/
theorem frage_nachtraegliche_pruefung :
    nachpruefung neu ⟨.patient, some ⟨2024, 3, 1⟩, none, false, ⟨2027, 3, 1⟩⟩ = .geprueft .zuEntscheiden ∧
    nachpruefung neu ⟨.patient, some ⟨2024, 3, 1⟩, none, false, ⟨2027, 3, 2⟩⟩ = .geprueft .keinePflicht := by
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

open HeimAufG.Nachpruefung in
/-- **Frage:** Meine Mutter wurde im Pflegeheim ans Bett gegurtet, jetzt ist es vorbei. Kann man das noch prüfen lassen? **Antwort:** Ja, wenn der Gurt schon weg war, bevor jemand die Überprüfung beantragt hat: Dann entscheidet das Bezirksgericht nachträglich, ob die Freiheitsbeschränkung zulässig war (§ 19a HeimAufG).
    Den Antrag stellen die Bewohnerin selbst oder ihre Vertretung; die Vertrauensperson ist hier nicht genannt. Praktisch: An die Bewohnervertretung des Vereins wenden, die das Heim kennt, oder den Antrag beim Bezirksgericht stellen, in dessen Sprengel das Heim liegt. Gegen den Beschluss gibt es 14 Tage Rekurs. Eine Frist für den Antrag nennt das Gesetz an dieser Stelle nicht.
    Angenommen: Der Gurt wurde nach dem 30. Juni 2010 entfernt. Endet er erst nach einem Antrag, läuft das Verfahren dort normal weiter (OGH 7 Ob 131/26d). Stand: 24. Dezember 2026. -/
theorem frage_gurt_nachtraeglich :
    nachtraeglich .bewohner (some ⟨2026, 11, 2⟩) none = .zuEntscheiden ∧ nachtraeglich .vertreter (some ⟨2026, 11, 2⟩) none = .zuEntscheiden ∧
    nachtraeglich .vertrauensperson (some ⟨2026, 11, 2⟩) none = .nichtGenannt := by
  decide

open HeimAufG.Vertretung in
/-- **Frage:** Im Heim ist meine Zimmertür nachts abgesperrt. Wer vertritt mich, und was kostet das? **Antwort:** Haben Sie dem nicht zugestimmt, vertritt Sie kraft Gesetzes auch der örtlich zuständige Verein mit seinen Bewohnervertreterinnen und Bewohnervertretern (§ 8 Abs 2 HeimAufG); dafür müssen Sie nichts unterschreiben.
    Sie können außerdem jemanden schriftlich dafür bevollmächtigen, aber niemanden, der vom Heim abhängig ist oder ihm nahesteht (§ 8 Abs 1). Die Kosten des Gerichtsverfahrens trägt der Bund (§ 11 Abs 4). Eine selbst beauftragte Vertretung müssen Sie unter Umständen selbst bezahlen: Sie gehört nicht zu diesen Verfahrenskosten (OGH 7 Ob 173/11h).
    Praktisch: die Bewohnervertretung des Vereins anrufen oder selbst beim Bezirksgericht die Überprüfung beantragen (§ 11). Stand: 24. Dezember 2026. -/
theorem frage_tuer_versperrt :
    vertreter true false false false = [.verein] ∧ vertreter false false true false = [.bevollmaechtigt] ∧
    zaehltZuVerfahrenskosten .bevollmaechtigt = .nein := by
  decide

open HeimAufG.Haftung in
/-- **Frage:** Eine unzulässige Fixierung hat jemanden im Heim verletzt. Wer haftet? **Antwort:** Wurde in Vollziehung des Heimaufenthaltsgesetzes rechtswidrig und schuldhaft gehandelt, haftet der Bund nach dem Amtshaftungsgesetz für Schäden an der Person und am Vermögen (§ 24 Abs 1 HeimAufG). Dann haftet die Pflegeperson der verletzten Person nicht.
    Ob eine gewöhnliche Pflegehandlung, etwa beim Sturz, darunter fällt, hat nach unserer Suche kein Gericht entschieden. Bei Vorsatz oder grober Fahrlässigkeit kann sich der Bund beim Träger des Heims schadlos halten, der Träger beim Personal.
    Ob daneben eine Entschädigung ohne Verschulden wegen rechtswidriger Freiheitsentziehung zusteht (Art 7 PersFrBVG, Art 5 Abs 5 EMRK), ist offen.
    Praktisch: den Schaden zuerst schriftlich beim Bund geltend machen (§ 8 AHG); die Ansprüche verjähren grundsätzlich in drei Jahren (§ 6 AHG). Stand: 24. Dezember 2026. -/
theorem frage_haftung_fixierung :
    bundeshaftung ⟨2026, 3, 2⟩ .ja AHG.Haftung.grundfall = some (.nachAhg (AHG.Haftung.pruefe AHG.Haftung.grundfall)) ∧
    bediensteteHaftung .ja = .keine ∧ rueckersatz .leicht 500 = .keiner ∧ rueckersatz .grob 500 = .ersatz 500 := by
  decide

end AustrianLawLean.Fragen.Unterbringung
