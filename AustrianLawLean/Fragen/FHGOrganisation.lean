import AustrianLawLean.FHG.Studienberechtigung
import AustrianLawLean.FHG.Grade
import AustrianLawLean.FHG.Akkreditierung
import AustrianLawLean.FHG.Hochschullehrgang
import AustrianLawLean.FHG.Kollegium
import AustrianLawLean.FHG.Aufnahme
import AustrianLawLean.FHG.Gesamtpruefung

/-!
# Fragen: Fachhochschule, Zugang, Organisation und Lehrgänge

Beispielfragen an die Module zu §§ 5 bis 11, 13a und 16 Fachhochschulgesetz. Die Antworten gelten im Modell (siehe die Dateiköpfe) und
für die dort genannte Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FHGOrganisation

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Studienberechtigung und Aufnahme -/

/-- **Frage:** Jemand ohne Reifeprüfung wird am 15. März 2026 zwanzig. Das Studium ist eingerichtet, die Zulassung angestrebt und die
berufliche Vorbildung nachgewiesen. Darf die Person am 14. März 2026 zur Studienberechtigungsprüfung zugelassen werden?
**Antwort:** Nein, das 20. Lebensjahr muss vollendet sein (§ 5 Abs 3 FHG), das ist erst am Geburtstag der Fall. -/
theorem frage_studienberechtigung_vor_zwanzig :
    AustrianLawLean.FHG.Studienberechtigung.zulassung true true false true ⟨2006, 3, 15⟩ ⟨2026, 3, 14⟩ .ja = .nein := by decide

/-- **Frage:** Eine Prüfungskandidatin hat eine Prüfung der Studienberechtigungsprüfung zweimal nicht bestanden. Ist der nächste Antritt
kommissionell?
**Antwort:** Ja, die letzte zulässige Wiederholung ist kommissionell (§ 5 Abs 12 FHG). -/
theorem frage_studienberechtigung_dritter_antritt : AustrianLawLean.FHG.Studienberechtigung.antritt 2 = .kommissionell := by decide

/-- **Frage:** Eine Fachhochschule verlangt für das Aufnahmeverfahren 20 Euro Bearbeitungsgebühr. Ist das zulässig?
**Antwort:** Nein, für das Aufnahmeverfahren sind keine Gebühren zu entrichten (§ 11 Abs 2 FHG). -/
theorem frage_aufnahmegebuehr : AustrianLawLean.FHG.Aufnahme.gebuehrZulaessig 2000 = false := by decide

/-- **Frage:** Das Ergebnis des Aufnahmeverfahrens wurde am 15. März 2026 bekanntgegeben. Die Bewerberin verlangt erst am 16. Juni 2026
Einsicht in die Unterlagen (ohne Fragen zur persönlichen Eignung). Muss sie gewährt werden?
**Antwort:** Nein, die drei Monate endeten am Montag, dem 15. Juni 2026 (§ 11 Abs 3 FHG). -/
theorem frage_einsicht_zu_spaet : AustrianLawLean.FHG.Aufnahme.einsicht false ⟨2026, 3, 15⟩ ⟨2026, 6, 16⟩ = some .nein := by decide +kernel

/-! ## Grade und Nostrifizierung -/

/-- **Frage:** Ein Antrag auf Nostrifizierung wurde bei einem anderen Kollegium zurückgezogen. Darf derselbe Antrag 2026 bei einer weiteren
Fachhochschule eingebracht werden, wenn die Nostrifizierung für den Beruf erforderlich ist?
**Antwort:** Nein, das ist nach der Zurückziehung unzulässig (§ 6 Abs 7 FHG). -/
theorem frage_nostrifizierung_zweitantrag :
    AustrianLawLean.FHG.Grade.antragZulaessig true false true ⟨2026, 1, 1⟩ = some false := by decide

/-- **Frage:** Verfällt die Taxe von 150 Euro, wenn die Antragstellerin den Nostrifizierungsantrag zurückzieht?
**Antwort:** Ja, sie verfällt bei Abweisung oder Zurückziehung (§ 6 Abs 8 FHG). -/
theorem frage_taxe_verfaellt : AustrianLawLean.FHG.Grade.taxeVerfallen .zurueckgezogen = some true := by decide

/-! ## Lehrende und Akkreditierung -/

/-- **Frage:** Kann jemand, der im Ruhestand ist, ausschließlich lehrt und sieben Semesterwochenstunden hält, als nebenberuflich gelten
(Lehrauftrag 2026)?
**Antwort:** Nein, mehr als sechs Semesterwochenstunden schließen das aus (§ 7 Abs 2 FHG). -/
theorem frage_nebenberuflich_sieben :
    AustrianLawLean.FHG.Akkreditierung.nebenberuflich true 70 false true ⟨2026, 9, 1⟩ = some false := by decide

/-- **Frage:** Eine neue Fachhochschule will im August 2026 mit zwei Bachelorstudiengängen und einem Masterstudiengang akkreditiert werden.
Genügt das?
**Antwort:** Nein, es braucht zwei Bachelorstudiengänge und zwei darauf aufbauende Masterstudiengänge (§ 8 Abs 2 Z 3 FHG). -/
theorem frage_akkreditierung_ein_master :
    AustrianLawLean.FHG.Akkreditierung.studiengaenge 2 1 true none ⟨2026, 8, 1⟩ = some .nein := by decide

/-! ## Kollegium -/

/-- **Frage:** Gibt es an einer Fachhochschule nur vier Studiengangsleitungen, hat das Kollegium dann trotzdem 18 Mitglieder?
**Antwort:** Ja, die fehlenden zwei Sitze gehen an das Lehr- und Forschungspersonal (§ 10 Abs 2 FHG). -/
theorem frage_kollegium_vier_leitungen :
    (AustrianLawLean.FHG.Kollegium.sitze 4).summe = 18 ∧ (AustrianLawLean.FHG.Kollegium.sitze 4).lehrpersonal = 8 := by decide

/-- **Frage:** Kann eine Studentin (Studium nicht gemeinsam mit einer Universität oder Pädagogischen Hochschule) gegen eine Entscheidung der Studiengangsleitung sofort das Bundesverwaltungsgericht anrufen?
**Antwort:** Nein, der im Gesetz genannte Weg ist die Beschwerde an das Kollegium (§ 10 Abs 6 FHG). Ob danach ein Gericht angerufen werden
kann, sagt diese Antwort nicht. -/
theorem frage_beschwerde_studentin :
    AustrianLawLean.FHG.Kollegium.beschwerde false true .studiengangsleitung .studierende = some .kollegium := by decide

/-! ## Hochschullehrgänge und Prüfungen -/

/-- **Frage:** Darf ein Hochschullehrgang mit 59 ECTS die Bezeichnung „Akademische …“ verleihen (2026, kein akademischer Grad nach
§ 9 Abs 8)?
**Antwort:** Nein, dafür sind mindestens 60 ECTS nötig (§ 9 Abs 9 FHG). -/
theorem frage_akademische_59 :
    AustrianLawLean.FHG.Hochschullehrgang.akademischeBezeichnung false 59 ⟨2026, 1, 1⟩ = some false := by decide

/-- **Frage:** Jemand hat einen facheinschlägigen FH-Bachelor, aber keine Berufserfahrung. Darf er 2026 zu einem Hochschullehrgang mit
Masterabschluss zugelassen werden?
**Antwort:** Offen. Ob die mehrjährige Berufserfahrung auch beim FH-Bachelor verlangt ist, lässt der Satzbau des § 9 Abs 7 FHG offen;
die Erläuterungen zum Gesetz sprechen dafür, dass sie immer nötig ist. -/
theorem frage_master_ohne_erfahrung :
    AustrianLawLean.FHG.Hochschullehrgang.zulassungMaster .fhBachelorFacheinschlaegig false .nein ⟨2026, 1, 1⟩ = some .offen := by decide

/-- **Frage:** Ist bei einer Online-Prüfung, die 2026 wegen eines technischen Problems ohne Verschulden der Studierenden abbricht, der
Antritt anzurechnen?
**Antwort:** Nein, die Prüfung ist abzubrechen und nicht anzurechnen (§ 13a Z 3 FHG). -/
theorem frage_online_abbruch : AustrianLawLean.FHG.Aufnahme.nichtAnrechnen true false ⟨2026, 1, 1⟩ = some true := by decide

/-- **Frage:** Gehört bei der Bachelor-Gesamtprüfung 2026 neben dem Gespräch über die Bachelorarbeiten auch die Frage nach den
Querverbindungen zum Curriculum zur Prüfung?
**Antwort:** Ja, beide sind Prüfungsteile (§ 16 Abs 1 FHG). -/
theorem frage_gesamtpruefung_bachelor :
    AustrianLawLean.FHG.Gesamtpruefung.teile .bachelor ⟨2026, 1, 1⟩ = some [.gespraechBachelorarbeiten, .querverbindungen] := by decide

end AustrianLawLean.Fragen.FHGOrganisation
