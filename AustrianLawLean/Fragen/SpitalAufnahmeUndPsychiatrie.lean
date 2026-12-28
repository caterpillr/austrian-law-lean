import AustrianLawLean.KAKuG.Ambulanz
import AustrianLawLean.KAKuG.Psychiatrie
import AustrianLawLean.KAKuG.Spitalsaufenthalt

/-!
# Fragen: Notfall, Ambulanz, Entlassung und Psychiatrie im Spital

Fragen von Patienten, Angehörigen und Betreibern in Österreich zu Notfall, Aufnahme, Ambulanz, Entlassung, Obduktion und Psychiatrie im Spital (§§ 22 bis 26 und 37 bis 38f KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `KAKuG/`. Das KAKuG ist ein Grundsatzgesetz. Im Einzelfall gilt das Krankenanstaltengesetz des Landes. Helfen kann in Österreich die Patientenanwaltschaft des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SpitalAufnahmeUndPsychiatrie

/-! ## Für Patienten und Angehörige -/

open KAKuG.Spitalsaufenthalt in
/-- **Frage:** Ich bin in Österreich nicht versichert und brauche im Notfall ein Spital. Darf es mich wegschicken? **Antwort:** Nein, dringend nötige erste ärztliche Hilfe darf Ihnen kein Spital verweigern (§ 23 Abs 1 KAKuG). Lebensgefahr ist dafür nicht nötig (OGH 4 Ob 36/10p). Ein öffentliches Spital muss Sie auch aufnehmen, wenn Sie wegen Lebensgefahr oder drohender schwerer Gesundheitsschäden sofort im Spital behandelt werden müssen (§ 22 Abs 2 und 4). Ob Sie später etwas zahlen müssen, ist eine andere Frage. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_notfall_ohne_versicherung :
    sofortHelfen .ja = .ja ∧ KAKuG.Aufnahme.aufnahme ⟨true, true, true, false, false, .oeffentlich, false, false⟩ = .muss := by decide

open KAKuG.Aufnahme in
/-- **Frage:** Ich kam als Notfall in ein öffentliches Spital in Österreich, und nur in der Sonderklasse war ein Bett frei. Muss ich dafür aufzahlen? **Antwort:** Nein, solange in der allgemeinen Klasse kein Platz ist und bis Ihr Zustand eine Verlegung zulässt (§ 22 Abs 5 KAKuG). Das gilt, wenn Sie wegen Lebensgefahr oder drohender schwerer Gesundheitsschäden sofort im Spital behandelt werden mussten, unmittelbar vor einer Geburt standen oder von einer Behörde eingewiesen wurden. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_nur_sonderklasse_frei :
    klasse true true false = .sonderklasseOhneMehrkosten ∧ (Antrag.unabweisbar { alltag with entbindungUnmittelbar := true } && Antrag.unabweisbar { alltag with sofortigeBehandlungErforderlich := true } && Antrag.unabweisbar { alltag with behoerdlichEingewiesen := true }) = true := by decide

open KAKuG.Spitalsaufenthalt in
/-- **Frage:** Mein Baby muss in Österreich ins Spital. Darf ich bei ihm bleiben? **Antwort:** Ja, in einem öffentlichen Spital, wenn Ihr Säugling nur gemeinsam mit Ihnen aufgenommen werden kann (§ 23 Abs 2 KAKuG). Das gilt ebenso für eine andere Begleitperson des Säuglings. Bei älteren Kindern entscheidet das Landesgesetz, es berücksichtigt den Platz im Spital. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_beim_baby_bleiben :
    mitaufnehmen true .saeuglingNurGemeinsam = .ja ∧ mitaufnehmen true (.sonstige .nein) = .nein ∧ mitaufnehmen true (.sonstige .ja) = .ja := by decide

open KAKuG.Ambulanz in
/-- **Frage:** Kann ich in Österreich statt zum Arzt gleich in die Spitalsambulanz gehen? **Antwort:** Behandeln muss sie Sie, wenn Sie erste ärztliche Hilfe brauchen (§ 26 Abs 1 KAKuG). Sie muss es auch, wenn die Nachbehandlung in diesem Spital nötig ist, wenn es eine Untersuchung in Ihrer Nähe sonst nicht ausreichend gibt oder wenn ein Arzt Sie für Befunde vor einer Aufnahme zuweist. Weitere Fälle sind Blut- und Organspenden, klinische Prüfungen, Fortpflanzungsmedizin und Aufgaben, die der Strukturplan dem Spital gibt. Vorsorge darf sie anbieten, zu allem anderen sagt § 26 nichts. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_gleich_in_die_ambulanz :
    behandeln true .ersteHilfe = .muss ∧ behandeln true (.nachbehandlung .ja) = .muss ∧ behandeln true (.besondereAusstattung .ja) = .muss ∧ behandeln true (.befundVorAufnahme true) = .muss ∧
    [Anlass.spende, .klinischePruefung, .fortpflanzungsmedizin, .aufgabeLautPlan].all (fun a => behandeln true a == .muss) = true ∧ behandeln true .vorsorge = .darf ∧ behandeln true .anderer = .offen := by decide

open KAKuG.Spitalsaufenthalt in
/-- **Frage:** Bekomme ich in Österreich den Entlassungsbrief selbst oder nur mein Arzt? **Antwort:** Das entscheiden Sie (§ 24 Abs 2 KAKuG). Das Spital muss ihn unverzüglich schreiben und gibt ihn Ihnen oder schickt ihn Ihrem Arzt. Im zweiten Fall geht er bei Bedarf auch an Ihre Hauskrankenpflege oder Ihr Pflegeheim. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_entlassungsbrief :
    briefAn true false false = [.patient] ∧ briefAn false true true = [.arzt, .gesundheitsberuf, .einrichtung] ∧ (schritte true true false).contains .entlassungsbrief = true := by decide

open KAKuG.Aufnahme in
/-- **Frage:** Darf ich in Österreich das Spital verlassen, obwohl die Ärzte dagegen sind? **Antwort:** Ja, außer eine Behörde hat Sie eingewiesen (§ 24 Abs 4 KAKuG). Der Arzt muss Sie vor den Folgen warnen und das schriftlich festhalten. Für die Unterbringung in der Psychiatrie gelten eigene Regeln. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_gegen_aerztlichen_rat :
    [true, false].all (fun oeffentlich => entlassung oeffentlich true true false == .vorzeitigMitNiederschrift && entlassung oeffentlich true true true == .vorzeitigNichtZulaessig) = true ∧ (KAKuG.Spitalsaufenthalt.schritte true true true).contains .warnungMitNiederschrift = true := by decide

open KAKuG.Spitalsaufenthalt in
/-- **Frage:** Meine Mutter ist in Österreich im Spital gestorben. Darf das Spital sie obduzieren, obwohl die Familie dagegen ist? **Antwort:** Ja, wenn es wegen einer unklaren Diagnose oder nach einer Operation erforderlich ist (§ 25 KAKuG, OGH 5 Ob 26/15g). In öffentlichen Spitälern genügt auch eine behördliche Anordnung oder ein anderes öffentliches oder wissenschaftliches Interesse. Fehlt so ein Grund, muss Ihre Mutter zu Lebzeiten zugestimmt haben oder die nächsten Angehörigen stimmen zu. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_obduktion_gegen_die_familie :
    [true, false].all (fun oeffentlich => obduktion ⟨oeffentlich, false, .ja, .nein, false, false⟩ == .muss && obduktion ⟨oeffentlich, false, .nein, .nein, false, false⟩ == .darfNicht && obduktion ⟨oeffentlich, false, .nein, .nein, true, false⟩ == .darf && obduktion ⟨oeffentlich, false, .nein, .nein, false, true⟩ == .darf) = true ∧
    obduktion ⟨true, true, .nein, .nein, false, false⟩ = .muss ∧ obduktion ⟨true, false, .nein, .ja, false, false⟩ = .muss := by decide

open KAKuG.Psychiatrie in
/-- **Frage:** Ich bin in Österreich freiwillig in der Psychiatrie. Darf ich jederzeit gehen? **Antwort:** Ja, wenn Sie nicht untergebracht sind und Sie keine Behörde eingewiesen hat (§§ 24 Abs 4 und 38f KAKuG). Der Arzt muss Sie vor den Folgen warnen. Gegen Ihren Willen darf man Sie nur unter den Voraussetzungen des § 3 Unterbringungsgesetz dort behalten. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_freiwillig_in_der_psychiatrie :
    aufWunschGehen false false = .ja ∧ aufWunschGehen true false = .offen ∧ aufWunschGehen false true = .nein := by decide

/-! ## Für Betreiber -/

open KAKuG.Psychiatrie in
/-- **Frage:** Dürfen wir in unserem öffentlichen Spital in Österreich eine geschlossene psychiatrische Station einrichten? **Antwort:** Ja, in einer Abteilung oder Sonderkrankenanstalt für Psychiatrie und mit Bewilligung der Landesregierung (§ 38a KAKuG). Der Bereich muss sich von den offenen unterscheiden, denn offen ist die Regel (§ 38). Eine psychiatrische Abteilung leitet ein Facharzt für Psychiatrie, eine Einheit für Kinder einer für Kinder- und Jugendpsychiatrie (§§ 7 und 38e). Sie müssen Unterbringungen tagesaktuell elektronisch dokumentieren (§ 38d). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_geschlossene_station :
    geschlossenErlaubt true true .ja true = .ja ∧ geschlossenErlaubt true true .ja false = .nein ∧ geschlossenErlaubt true true .nein true = .nein ∧ geschlossenErlaubt true false .ja true = .offen ∧
    leiten true .psychiatrie .abteilung = .ja ∧ leiten true .anderes .abteilung = .nein ∧ leiten true .kinderUndJugendpsychiatrie .fuerKinder = .ja ∧ leiten true .psychiatrie .fuerKinder = .nein ∧ (angaben true false false).any (·.contains .beginnUndEnde) = true := by decide

open KAKuG.Ambulanz in
/-- **Frage:** Kann unser Spital in Österreich seine Ambulanz einer Gruppenpraxis übertragen? **Antwort:** Ja, durch einen Vertrag, den die Landesregierung genehmigt (§ 26 Abs 3 KAKuG). Er muss sicherstellen, dass das KAKuG eingehalten wird. Möglich ist das auch mit anderen Spitälern. Eine einzelne Ordination nennt das Gesetz nicht. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_ambulanz_an_gruppenpraxis :
    auslagern .ja true .gruppenpraxis = .ja ∧ auslagern .ja false .gruppenpraxis = .nein ∧ auslagern .nein true .gruppenpraxis = .nein ∧ auslagern .ja true .anderesSpital = .ja ∧ auslagern .ja true .anderer = .offen := by decide

end AustrianLawLean.Fragen.SpitalAufnahmeUndPsychiatrie
