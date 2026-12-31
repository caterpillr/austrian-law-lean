import AustrianLawLean.KAKuG.Begriffe
import AustrianLawLean.KAKuG.Bewilligung
import AustrianLawLean.KAKuG.OrganeUndAusland
import AustrianLawLean.KAKuG.Versorgungsstufen

/-!
# Fragen: Spital, Ambulatorium und Gruppenpraxis

Fragen von Patienten und Betreibern in Österreich zu Spitälern, Ambulatorien und Tageskliniken (§§ 1 bis 3f KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `KAKuG/`. Das KAKuG ist ein Grundsatzgesetz. Im Einzelfall gilt das Krankenanstaltengesetz des Landes. Helfen kann in Österreich die Patientenanwaltschaft des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SpitalUndAmbulatorium

/-! ## Für Patienten -/

open KAKuG.Begriffe in
/-- **Frage:** Darf mich in Österreich ein Ambulatorium über Nacht dabehalten? **Antwort:** Nur kurz und nur, wenn das für die ambulante Behandlung unentbehrlich ist. Wer stationär aufgenommen werden muss, gehört in ein Spital (§ 2 Abs 1 Z 5 KAKuG). -/
theorem frage_nacht_im_ambulatorium :
    ambulatoriumDarf (.kurzInsBett .ja .ja) = .ja ∧ ambulatoriumDarf (.kurzInsBett .nein .ja) = .nein ∧ ambulatoriumDarf .stationaer = .nein := by decide

open KAKuG.Begriffe in
/-- **Frage:** Macht ein Ambulatorium in Österreich auch Hausbesuche? **Antwort:** Es darf, jedenfalls in seinem Einzugsgebiet (§ 2 Abs 1 Z 5 KAKuG). Außerhalb sagt das Gesetz es nicht ausdrücklich. -/
theorem frage_hausbesuch : ambulatoriumDarf (.hausbesuch true) = .ja ∧ ambulatoriumDarf (.hausbesuch false) = .offen := by decide

open KAKuG.Versorgungsstufen in
/-- **Frage:** Ich war in Österreich in einer Tagesklinik in einem anderen Haus, und es geht mir am Abend noch schlecht. Kann man mich einfach heimschicken, weil sie schließt? **Antwort:** Sind Sie noch nicht entlassen, muss bei Bedarf eine Partner- oder Mutterabteilung Ihre weitere Betreuung sicherstellen (§ 2b Abs 2 Z 4 KAKuG). Hat die Klinik nur ihre Öffnungszeit beendet, muss zumindest ein Arzt rufbereit sein. Ist auch die Betriebszeit vorbei, muss die andere Abteilung einspringen. Ob Sie entlassen werden können, ist eine ärztliche Entscheidung. Die Einzelheiten regelt das Landesgesetz. -/
theorem frage_tagesklinik_schliesst :
    betreuungNochNichtEntlassener .geschlossen = .andereAbteilung ∧ betreuungNochNichtEntlassener .nurBetriebszeit = .rufbereitschaft := by decide

open KAKuG.Versorgungsstufen in
/-- **Frage:** Muss in Österreich jedes kleine allgemeine Spital (Standardkrankenanstalt) eine Abteilung für Innere Medizin haben? **Antwort:** Ja, und dazu mindestens eine weitere Abteilung (§ 2a Abs 1 KAKuG). Eine Geburtshilfe muss ein solches Spital nicht haben. Größere Spitäler (Schwerpunktkrankenanstalten) schon, mit Ausnahmen. Die Einzelheiten regelt das Landesgesetz. -/
theorem frage_innere_medizin :
    standardErfuellt ⟨[.innereMedizin, .chirurgie], true, .nein, true⟩ = .ja ∧ standardErfuellt ⟨[.frauenheilkundeUndGeburtshilfe, .chirurgie], true, .nein, true⟩ = .nein ∧
    schwerpunktErfuellt ⟨pflichtabteilungen.erase .frauenheilkundeUndGeburtshilfe, fun _ => .nein, .ja, .ja⟩ = .nein ∧ schwerpunktErfuellt ⟨pflichtabteilungen.erase .frauenheilkundeUndGeburtshilfe, fun _ => darfFehlen true .ja .nein, .ja, .ja⟩ = .ja := by decide

open KAKuG.Versorgungsstufen in
/-- **Frage:** Mein Kind ist 15 und hat Krebs. Kommt es in Österreich in ein Zentrum für Kinder oder für Erwachsene? **Antwort:** Beides ist möglich. Referenzzentren für Kinder behandeln Krebs bis zum 18. Geburtstag, die für Erwachsene ab dem 14. (§ 2c KAKuG). Solche Zentren können eingerichtet werden, müssen aber nicht. Ob und wo es sie gibt, hängt vom Land und vom Spital ab. -/
theorem frage_krebs_mit_15 :
    referenzzentrum true .krebsOderStammzellen 15 = true ∧ referenzzentrum false .krebsOderStammzellen 15 = true := by decide

open KAKuG.OrganeUndAusland in
/-- **Frage:** Mein österreichisches Spital hat eine Abteilung im Nachbarland. Welches Recht gilt, wenn dort etwas schiefgeht? **Antwort:** Das Land darf so eine Abteilung nur genehmigen, wenn für den Behandlungsvertrag österreichisches Recht gilt und Sie in Österreich klagen können (§ 3d KAKuG). Behandeln darf Sie dort nur Personal des österreichischen Spitals. Die Einzelheiten regelt das Landesgesetz. -/
theorem frage_abteilung_im_nachbarland :
    genehmigen { muster with oesterreichischesRechtUndGericht := false } = .nein ∧ genehmigen { muster with nurEigenesPersonal := false } = .nein := by decide

/-! ## Für Ärzte und Betreiber -/

open KAKuG.Begriffe in
/-- **Frage:** Wir sind in Österreich eine Gruppenpraxis. Brauchen wir eine Bewilligung als Krankenanstalt? **Antwort:** Nein, Gruppenpraxen sind keine Krankenanstalten (§ 2 Abs 2 KAKuG). Für sie gelten andere Regeln, vor allem das Ärztegesetz. -/
theorem frage_gruppenpraxis : istKrankenanstalt [.untersuchung, .behandlung] .gruppenpraxis = .nein := by decide

open KAKuG.Begriffe in
/-- **Frage:** Ich stelle in meiner Ordination in Österreich immer mehr Personal an. Ab wann ist das ein Ambulatorium? **Antwort:** Wenn mehrere Personen zugleich behandelt werden können und Arbeitsteilung und Menge der Leistungen eine Anstaltsordnung erfordern (§ 2 Abs 3 KAKuG). Eine feste Zahl von Angestellten nennt das Gesetz nicht. Fragen Sie rechtzeitig bei der Landesregierung nach. -/
theorem frage_ordination_waechst :
    ordinationAusgeschlossen true true .offen = .offen ∧ ordinationAusgeschlossen true true .ja = .ja ∧ ordinationAusgeschlossen true true .nein = .nein := by decide

open KAKuG.Begriffe in
/-- **Frage:** Ist ein Pflegeheim in Österreich eine Krankenanstalt? **Antwort:** Nur, wenn es zur ärztlichen Betreuung und besonderen Pflege chronisch Kranker bestimmt ist (§ 1 Abs 2 KAKuG). Ein gewöhnliches Pflegeheim ist keine. -/
theorem frage_pflegeheim :
    istKrankenanstalt [.chronischKranke false true] .keiner = .nein ∧ istKrankenanstalt [.chronischKranke true true] .keiner = .ja := by decide

open KAKuG.Bewilligung in
/-- **Frage:** Ich will in Österreich eine Privatklinik eröffnen, die nur Leistungen anbietet, die keine Kasse erstattet. Wird der Bedarf geprüft? **Antwort:** Nein (§ 3 Abs 2a und § 3a Abs 4 KAKuG). Eine Bewilligung für Errichtung und Betrieb brauchen Sie trotzdem. Bieten Sie auch nur eine erstattungsfähige Leistung an, wird der Bedarf geprüft. -/
theorem frage_privatklinik :
    pruefung ⟨.spital, .ja, false, false, false⟩ = .keine ∧ pruefung ⟨.ambulatorium, .ja, false, false, false⟩ = .keine ∧ pruefung ⟨.spital, .nein, false, false, false⟩ = .einzeln ∧ errichtungBewilligen .spital .anderer = true := by decide

open KAKuG.Bewilligung in
/-- **Frage:** Unser Ambulatorium übersiedelt in Österreich in eine andere Gasse. Müssen wir den Bedarf noch einmal nachweisen? **Antwort:** Nein, wenn Sie schon eine Errichtungsbewilligung haben und im selben Einzugsgebiet bleiben (§ 3a Abs 4 Z 3 KAKuG). -/
theorem frage_uebersiedlung : pruefung ⟨.ambulatorium, .nein, true, false, false⟩ = .keine := by decide

open KAKuG.Bewilligung in
/-- **Frage:** Kann die Ärztekammer in Österreich ein neues Ambulatorium verhindern? **Antwort:** Nach dem KAKuG kann sie nur Stellung nehmen, eine Parteistellung schreibt es den Ländern nicht vor (§ 3a Abs 8). Betroffene Sozialversicherungsträger müssen dagegen Beschwerde erheben können, wenn der Bedarf einzeln geprüft wird. Gilt der verbindliche Plan, muss das Land auch das nicht vorsehen. -/
theorem frage_aerztekammer :
    darfStellungNehmen .ambulatorium .aerztekammer = .ja ∧ parteistellungVorgeschrieben .einzeln .aerztekammer = .nein ∧ parteistellungVorgeschrieben .einzeln (.sozialversicherungstraeger .ja) = .ja ∧ parteistellungVorgeschrieben .plan (.sozialversicherungstraeger .ja) = .nein := by decide

open KAKuG.Bewilligung in
/-- **Frage:** Zählen in Österreich auch Wahlärzte, wenn geprüft wird, ob es ein neues Ambulatorium braucht? **Antwort:** Das ist seit 2024 unklar. Früher zählten sie, soweit die Kasse einen Teil der Kosten ersetzt (Verwaltungsgerichtshof, Ra 2016/11/0145). Jetzt nennt das Gesetz an der wichtigsten Stelle nur mehr Anbieter mit Kassenvertrag (§ 3a Abs 2 KAKuG), an einer anderen aber weiter alle mit erstattungsfähigen Leistungen (§ 3a Abs 3 KAKuG). Die Erläuterungen zum Gesetz sprechen dafür, dass Wahlärzte nicht mehr zählen. -/
theorem frage_wahlaerzte :
    zaehltBeimBedarf .ambulatorium false (.wahlarzt true) = .offen ∧ zaehltBeimBedarf .ambulatorium false (.wahlarzt false) = .nein := by decide

end AustrianLawLean.Fragen.SpitalUndAmbulatorium
