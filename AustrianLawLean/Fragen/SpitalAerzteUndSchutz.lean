import AustrianLawLean.KAKuG.Aerztedienst
import AustrianLawLean.KAKuG.BlutUndMuttermilch
import AustrianLawLean.KAKuG.Ethikkommission
import AustrianLawLean.KAKuG.Gewaltschutz
import AustrianLawLean.KAKuG.HygieneUndTechnik

/-!
# Fragen: Ärzte, Hygiene und Schutz im Spital

Fragen von Patienten, Angehörigen und Betreibern in Österreich zu Ärzten im Nachtdienst, neuen Methoden, Hygiene, Blut und Schutz vor Gewalt in einem Spital (§§ 8 bis 8g KAKuG). Die Antworten gelten im Modell, Einzelheiten stehen in den Modulen unter `KAKuG/`. Das KAKuG ist ein Grundsatzgesetz. Im Einzelfall gilt das Krankenanstaltengesetz des Landes. Helfen kann in Österreich die Patientenanwaltschaft des Landes.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SpitalAerzteUndSchutz

/-! ## Für Patienten und Angehörige -/

open KAKuG.Aerztedienst in
/-- **Frage:** Muss in einem Standardspital in Österreich in der Nacht ein Facharzt da sein? **Antwort:** Ja, mindestens einer aus Anästhesie, Chirurgie, Innerer Medizin oder Unfallchirurgie. Die anderen Fächer des Spitals müssen auf Abruf bereit sein (§ 8 Abs 1 Z 4 KAKuG). Größere Spitäler müssen nachts mehr Fächer im Haus haben. In kleinen Einheiten, etwa einer Tagesklinik an einem anderen Standort, genügt nach dem Ende der Öffnungszeit eine Rufbereitschaft (Z 5 und 7). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_facharzt_in_der_nacht :
    dienstplanGenuegt .standard .nacht [(.innereMedizin, .anwesend), (.frauenheilkunde, .rufbereitschaft)] = .ja ∧
    dienstplanGenuegt .standard .nacht [(.innereMedizin, .rufbereitschaft), (.frauenheilkunde, .rufbereitschaft)] = .nein ∧
    dienstplanGenuegt .schwerpunkt .nacht [(.innereMedizin, .anwesend), (.frauenheilkunde, .rufbereitschaft)] = .nein ∧
    [Einheit.fachschwerpunkt, .tagesklinik].all (fun e => ohneFacharztImHaus e .nurBetriebszeit true true == .ja && ohneFacharztImHaus e .oeffnungszeit true true == .nein) = true := by decide

open KAKuG.Aerztedienst KAKuG.Ethikkommission in
/-- **Frage:** Darf ein Spital in Österreich eine ganz neue Methode an mir ausprobieren? **Antwort:** Nicht ohne die Ethikkommission. Sie muss vorher befasst werden, wenn die Methode in Österreich noch nicht angewendet wird und erst überprüft werden muss (§ 8c Abs 3 KAKuG). Sonst sind nur anerkannte Methoden erlaubt (§ 8 Abs 2). Das Spital muss auch für Aufklärung und Einwilligung sorgen (§ 8 Abs 3). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_neue_methode :
    methodeVerboten (.neu false) = .ja ∧ methodeVerboten .sonstige = .ja ∧ befassungNoetig .neueMedizinischeMethode = .ja ∧ istNeueMethode .ja false .ja = .ja := by decide

open KAKuG.Gewaltschutz in
/-- **Frage:** Ich erlebe Gewalt zu Hause. Gibt es in österreichischen Spitälern dafür eine eigene Stelle? **Antwort:** Ja, in Spitälern, für die das nach ihrem Angebot in Betracht kommt. Für Erwachsene ist die Opferschutzgruppe da, für Kinder und Jugendliche bis zum 18. Geburtstag die Kinderschutzgruppe (§ 8e KAKuG). In manchen Spitälern macht das eine gemeinsame Gewaltschutzgruppe oder die Kinderschutzgruppe auch für Erwachsene, fragen Sie im Spital. Im Notfall rufen Sie die Polizei unter 133, Rat gibt die Frauenhelpline unter 0800 222 555. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_gewalt_zu_hause :
    zustaendig 17 = .kinderschutz ∧ zustaendig 18 = .opferschutz ∧ gruppenGenuegen [.gewaltschutz] .nein = .ja ∧ gruppenGenuegen [.kinderschutz] .ja = .ja := by decide

open KAKuG.Gewaltschutz in
/-- **Frage:** Ein Pfleger soll meine Mutter im Spital in Österreich misshandelt haben. Wer prüft das? **Antwort:** Die Opferschutzgruppe des Spitals muss eine unabhängige Person von außen beiziehen, etwa aus der Patientenanwaltschaft (§ 8e Abs 8 KAKuG). Schon ein Verdacht genügt, auch bei sexuellen Übergriffen und seelischen Qualen. Hat das Spital nur eine Gewaltschutz- oder Kinderschutzgruppe, sagt das Gesetz nicht klar, ob das auch für sie gilt. Sie können sich auch selbst an die Patientenanwaltschaft oder an die Polizei wenden. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_misshandlung_durch_personal :
    externePerson .opferschutz true .koerperlicheMisshandlung = .ja ∧ externePerson .opferschutz true .sexuellerUebergriff = .ja ∧ externePerson .opferschutz true .seelischeQualen = .ja ∧
    externePerson .gewaltschutz true .koerperlicheMisshandlung = .offen ∧ externePerson .kinderschutz true .koerperlicheMisshandlung = .offen := by decide

open KAKuG.HygieneUndTechnik in
/-- **Frage:** Ich habe mich im Spital in Österreich mit einem Keim angesteckt. Muss das Spital das erfassen? **Antwort:** Ja. Jede Krankenanstalt muss Infektionen, die im Haus entstehen, laufend elektronisch aufzeichnen, bewerten und nötige Maßnahmen umgehend umsetzen (§ 8a Abs 6 und 7 KAKuG). An das Ministerium gehen nur anonyme Daten. Ob Sie Schadenersatz bekommen, regelt dieser Paragraf nicht. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_keim_im_spital :
    verlangt true .infektionenAufzeichnen = true ∧ verlangt false .infektionenAufzeichnen = true ∧ verlangt true .infektionenBewerten = true ∧ (mitteilen .infektionsdaten).1 = [.gesundheitsministerium] ∧ datenErlaubt true .anonymisiert = .ja := by decide

open KAKuG.BlutUndMuttermilch in
/-- **Frage:** Ich habe vor 20 Jahren im Spital in Österreich eine Bluttransfusion bekommen. Gibt es dazu noch Unterlagen? **Antwort:** Das Blutdepot des Spitals muss seine Unterlagen mindestens 30 Jahre aufheben (§ 8f Abs 3 KAKuG). Ab wann die Zeit läuft, sagt das Gesetz nicht. Auch die Krankengeschichte ist mindestens 30 Jahre aufzuheben, bei ambulanter Behandlung je nach Land auch nur zehn Jahre (§ 10 Abs 1 Z 3). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_bluttransfusion :
    blutunterlagenAufheben ⟨2006, 3, 10⟩ ⟨2026, 3, 10⟩ = .ja ∧ blutunterlagenAufheben ⟨2006, 3, 10⟩ ⟨2036, 3, 11⟩ = .offen ∧
    KAKuG.Krankengeschichte.fristZulaessig .krankengeschichte 29 = false ∧ KAKuG.Krankengeschichte.fristZulaessig .ambulanteBehandlung 10 = true ∧ KAKuG.Krankengeschichte.fristZulaessig .ambulanteBehandlung 9 = false := by decide

open KAKuG.BlutUndMuttermilch in
/-- **Frage:** Kann ich in einem österreichischen Spital Muttermilch spenden? **Antwort:** Spitäler mit einer Abteilung für Frauenheilkunde und Geburtshilfe dürfen Muttermilch sammeln und abgeben, müssen es aber nicht (§ 8g KAKuG). Fragen Sie im Spital nach, ob es eine Sammelstelle gibt. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_muttermilch_spenden : muttermilchstelle (.allgemein true) = .ja ∧ muttermilchstelle (.allgemein false) = .offen := by decide

/-! ## Für Ärzte und Betreiber -/

open KAKuG.Aerztedienst in
/-- **Frage:** Wir betreiben in Österreich ein Ambulatorium für Physiotherapie oder Logopädie. Muss immer ein Arzt da sein? **Antwort:** Nach dem KAKuG nicht, wenn Sie nur Therapie durch solche Berufe anbieten und keine Turnusärzte ausbilden. Ein Arzt muss aber jederzeit erreichbar und regelmäßig da sein, damit Anordnungen und Aufsicht gesichert sind (§ 8 Abs 1 Z 8 KAKuG). Das gilt seit 29. März 2024, davor nur für physikalische Therapie. Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_ambulatorium_ohne_arzt :
    staendigArztImHaus ⟨true, .ja, false, true, .ja⟩ = .nein ∧ staendigArztImHaus ⟨true, .nein, false, true, .ja⟩ = .ja ∧ staendigArztImHaus ⟨true, .ja, true, true, .ja⟩ = .ja ∧
    staendigArztImHaus ⟨true, .ja, false, false, .ja⟩ = .ja ∧ staendigArztImHaus ⟨true, .ja, false, true, .nein⟩ = .ja := by decide

open KAKuG.HygieneUndTechnik in
/-- **Frage:** Brauchen wir für unser kleines Ambulatorium in Österreich ein Hygieneteam? **Antwort:** Nein, das verlangt das KAKuG nur von Spitälern mit Betten. Sie brauchen aber einen Arzt, der für die Hygiene zuständig ist. Das kann der ärztliche Leiter sein, wenn er dafür geeignet ist (§ 8a Abs 5 KAKuG). Auch ein Technischer Sicherheitsbeauftragter ist Pflicht (§ 8b). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_hygiene_im_ambulatorium :
    verlangt false .hygieneteam = false ∧ verlangt false .hygienearzt = true ∧ leiterUebernimmtHygiene true .ja = .ja ∧ verlangt false .technischerSicherheitsbeauftragter = true := by decide

open KAKuG.Ethikkommission in
/-- **Frage:** Ich sitze in der Ethikkommission eines österreichischen Spitals und bekomme Honorare von einer Pharmafirma. Darf ich mitstimmen? **Antwort:** Offenlegen müssen Sie das immer. Enthalten müssen Sie sich, wenn die Beziehung in dieser Sache Zweifel an Ihrer vollen Unbefangenheit wecken kann (§ 8c Abs 5a KAKuG). Das gibt der Bund den Ländern vor, maßgeblich ist das Gesetz Ihres Landes. -/
theorem frage_ethikkommission_befangen :
    offenlegen (.vorhanden .nein) = true ∧ enthalten (.vorhanden .ja) .nein = .ja ∧ enthalten (.vorhanden .nein) .nein = .nein := by decide

end AustrianLawLean.Fragen.SpitalAerzteUndSchutz
