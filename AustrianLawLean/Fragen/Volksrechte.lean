import AustrianLawLean.BgldVolksabstG.Abstimmung
import AustrianLawLean.StmkVolksrechteG.Volksrechte

/-!
# Fragen: Volksbegehren, Volksabstimmung und Volksbefragung in den Ländern Burgenland und Steiermark

Beispielfragen an die Module `BgldVolksabstG.Abstimmung` und `StmkVolksrechteG.Volksrechte`. Die Antworten gelten im
Modell (siehe Dateikopf der Module, Stand der Fassungen am 29. Dezember 2026). Keine Rechtsauskunft. Siehe README.

Der Gesetzesbeschluss des Landtags wird in allen drei Ländern erst nach der Abstimmung kundgemacht, wenn die Abstimmung ihn bestätigt.
Die Fragen unten unterscheiden die Länder, weil die Schwellen und Fristen verschieden sind. Vorarlberg ist noch nicht formalisiert.
-/

namespace AustrianLawLean.Fragen.Volksrechte

/-! ## Burgenland: Volksabstimmung über ein Landesgesetz -/

open AustrianLawLean.BgldVolksabstG in
/-- **Frage:** Reichen im Burgenland 12.000 gültige Unterschriften, damit die Landesregierung eine Volksabstimmung über einen Landtagsbeschluss
    anordnen muss?
    **Antwort:** Ja, wenn der Antrag auch formgerecht ist und kein Ausnahmefall nach § 1 Abs 2 vorliegt (§ 4 Abs 1, § 6 Abs 2 des Burgenländischen Volksabstimmungsgesetzes). Unter 12.000 Unterschriften
    ist der Antrag abzuweisen. Die Form ist im Modell eine Eingabe. -/
theorem frage_bgld_antrag : antragStattzugeben 12000 .ja = .ja ∧ antragStattzugeben 11999 .ja = .nein := by decide

open AustrianLawLean.BgldVolksabstG in
/-- **Frage:** Im Burgenland stimmen von 10 Stimmberechtigten 3 mit „ja“ und 2 mit „nein“. Wird das Gesetz kundgemacht?
    **Antwort:** Offen. Nach § 1 Abs 1 genügt die Mehrheit der abgegebenen Stimmen, nach § 22 die Mehrheit der Stimmberechtigten. Das Gesetz sagt
    nicht, welche gilt, und das Modell gibt deshalb keine Antwort. -/
theorem frage_bgld_mehrheit : kundmachungWortlaut 10 3 2 = .offen := by decide

open AustrianLawLean.BgldVolksabstG in
/-- **Frage:** Ist im Burgenland eine Anfechtung der Feststellung des Ergebnisses zulässig, wenn 199 Stimmberechtigte sie unterstützen und
    sie rechtzeitig eingebracht wird?
    **Antwort:** Nein, nach § 21 müssen mindestens 200 Stimmberechtigte die Anfechtung unterstützen. -/
theorem frage_bgld_anfechtung : anfechtungZulaessig 199 .ja = .nein := by decide

/-! ## Steiermark: Volksbegehren und Volksabstimmung -/

open AustrianLawLean.StmkVolksrechteG in
/-- **Frage:** Kann in der Steiermark die Eintragungsfrist für ein Volksbegehren am Samstag 30. Jänner 2027 beginnen, wenn die Verordnung am
    4. Jänner 2027 kundgemacht wurde?
    **Antwort:** Nein. Nach § 20 Steiermärkisches Volksrechtegesetz darf die Frist frühestens vier Wochen nach der Kundmachung beginnen, hier
    erst am 1. Februar 2027. Der Samstag 6. Februar 2027 wäre zulässig. -/
theorem frage_stmk_eintragung : eintragungsbeginnZulaessig ⟨2027, 1, 4⟩ ⟨2027, 1, 30⟩ = .nein := by decide +kernel

open AustrianLawLean.StmkVolksrechteG in
/-- **Frage:** Darf in der Steiermark die Volksabstimmung am Sonntag 4. April 2027 stattfinden, wenn die Verordnung am 4. Jänner 2027 kundgemacht wurde?
    **Antwort:** Ja. Nach § 63 Abs 1 muss der Tag ein Sonntag oder gesetzlicher Feiertag innerhalb von drei Monaten nach der Kundmachung sein;
    der 4. April 2027 ist ein Sonntag und liegt noch im Zeitraum (Wahltag ausgeschlossen, Eingabe). -/
theorem frage_stmk_abstimmungstag :
    abstimmungstagStmk ⟨2027, 1, 4⟩ ⟨2027, 4, 4⟩ .offen .nein = .ja := by decide +kernel

open AustrianLawLean.StmkVolksrechteG in
/-- **Frage:** Ist in der Steiermark ein Gesetz angenommen, wenn bei der Volksabstimmung 50 gültige „ja“ und 50 gültige „nein“ abgegeben werden?
    **Antwort:** Nein. Nach § 52 Abs 1 entscheidet die unbedingte Mehrheit der gültigen Stimmen, bei Gleichstand gibt es keine Mehrheit (Lesart). -/
theorem frage_stmk_gleichstand : unbedingteMehrheit 50 50 = false := by decide

end AustrianLawLean.Fragen.Volksrechte
