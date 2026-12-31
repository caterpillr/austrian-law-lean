import AustrianLawLean.UG.Rektorat
import AustrianLawLean.UG.Senat
import AustrianLawLean.UG.Forschung
import AustrianLawLean.UG.Klinik
import AustrianLawLean.UG.Organisationsrecht

/-!
# Fragen: Universitätsorgane, Forschungsprojekte, Praktisches Jahr und Universitätssport

Beispielfragen zu den §§ 23, 25, 26, 35a, 35b und 40 des Universitätsgesetzes 2002. Die Antworten gelten im Modell (siehe
Dateikopf der Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UniversitaetOrganeUndForschung

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Leitung und Senat -/

open UG.Rektorat UG.Kollegialorgane in
/-- **Frage:** Kann die Rektorin oder der Rektor einer österreichischen Universität abberufen werden?
    **Antwort:** Ja, aus vier Gründen: schwere Pflichtverletzung, strafgerichtliche Verurteilung, mangelnde Gesundheit oder begründeter Vertrauensverlust. Auf Antrag des Senats braucht es in Senat und Universitätsrat die Mehrheit aller Mitglieder. Von Amts wegen braucht es im Universitätsrat zwei Drittel aller Mitglieder, und der Senat ist vorher zu hören. Mit der Abberufung endet das Arbeitsverhältnis. -/
theorem frage_rektor_abberufen :
    rektorAbberufbar { pflichtverletzung := .ja, verurteilung := false, gesundheit := .nein, vertrauensverlust := .nein }
      (.antragSenat 14 26) 5 9 = .ja ∧
    rektorAbberufbar { pflichtverletzung := .ja, verurteilung := false, gesundheit := .nein, vertrauensverlust := .nein }
      (.antragSenat 13 26) 5 9 = .nein ∧
    rektorAbberufbar { pflichtverletzung := .nein, verurteilung := false, gesundheit := .nein, vertrauensverlust := .ja }
      (.vonAmtsWegen true) 6 9 = .ja ∧
    rektorAbberufbar { pflichtverletzung := .nein, verurteilung := false, gesundheit := .nein, vertrauensverlust := .ja }
      (.vonAmtsWegen false) 6 9 = .nein ∧
    rektorAbberufbar { pflichtverletzung := .nein, verurteilung := false, gesundheit := .nein, vertrauensverlust := .nein }
      (.vonAmtsWegen true) 6 9 = .offen ∧
    arbeitsverhaeltnisEndet ⟨2027, 1, 1⟩ ⟨2027, 1, 1⟩ = .ja := by decide +kernel

open UG.Senat in
/-- **Frage:** Haben Studierende Sitze im Senat einer österreichischen Universität?
    **Antwort:** Ja. Der Senat hat 18 oder 26 Mitglieder. Davon gehören vier beziehungsweise sechs Sitze den Studierenden. -/
theorem frage_studierende_im_senat :
    sitze 18 .studierende = some 4 ∧ sitze 26 .studierende = some 6 ∧ sitze 20 .studierende = none := by decide

/-! ## Forschung -/

open UG.Forschung in
/-- **Frage:** Darf das Rektorat mir als Forschende an einer österreichischen Universität ein Drittmittelprojekt verbieten?
    **Antwort:** Ja, aber nur aus zwei Gründen. Entweder das Projekt beeinträchtigt Ihre Arbeitspflichten, die Aufgaben Ihrer Organisationseinheit oder die Rechte anderer. Oder es liegt keine Vereinbarung über den vollen Kostenersatz an die Universität vor, obwohl Sie Personal oder Sachmittel der Universität nutzen. Melden müssen Sie das Vorhaben dem Rektorat vor der Übernahme. -/
theorem frage_drittmittel_verbieten :
    untersagungZulaessig (voraussetzungenErfuellt .nein .nein .nein) true true = .nein ∧
    untersagungZulaessig (voraussetzungenErfuellt .ja .nein .nein) true true = .ja ∧
    untersagungZulaessig (voraussetzungenErfuellt .nein .ja .nein) true true = .ja ∧
    untersagungZulaessig (voraussetzungenErfuellt .nein .nein .ja) true true = .ja ∧
    untersagungZulaessig (voraussetzungenErfuellt .nein .nein .nein) true false = .ja ∧
    meldungRechtzeitig none ⟨2027, 3, 1⟩ = .nein ∧ meldungRechtzeitig (some ⟨2027, 2, 1⟩) ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-! ## Praktisches Jahr und Universitätssport -/

open UG.Klinik in
/-- **Frage:** Bin ich im Klinisch-Praktischen Jahr in Österreich beim Krankenhaus angestellt?
    **Antwort:** Nein, durch das Praktikum allein nicht. Auch eine bloße Unterstützung zum Lebensunterhalt durch den Träger begründet kein Dienst- oder Arbeitsverhältnis. Das gilt ebenso für das Zahnmedizinisch-Klinische Praktikum. Zu anderen Umständen, etwa einer bezahlten Arbeit daneben, sagt das Universitätsgesetz hier nichts. -/
theorem frage_kpj_angestellt :
    arbeitsverhaeltnisDurchPraktikum true false = .nein ∧ arbeitsverhaeltnisDurchPraktikum true true = .offen := by decide

open UG.Organisationsrecht in
/-- **Frage:** Darf ich in Österreich nach dem Studienabschluss noch beim Universitäts-Sportinstitut mitmachen?
    **Antwort:** Ja, bis zwei Semester nach dem Abschluss, wenn Ihre Universität ein solches Institut hat und Sie am Universitätsstandort sind. Ein Institut haben etwa die Universitäten Wien, Graz und Innsbruck. Danach kann das Rektorat andere Gruppen zu marktüblichen Preisen zulassen, muss es aber nicht. -/
theorem frage_usi_nach_abschluss :
    sportinstitutNutzbar 1 true (.studierend 2) = .ja ∧ sportinstitutNutzbar 1 true (.studierend 3) = .offen ∧
    sportinstitutNutzbar 4 true (.studierend 1) = .offen ∧ sportinstitutUniversitaet 1 = true ∧
    sportinstitutUniversitaet 2 = true ∧ sportinstitutUniversitaet 3 = true ∧
    sonstigeAufnahmeZulaessig true true = .ja ∧ sonstigeAufnahmeZulaessig false true = .offen := by decide +kernel

end AustrianLawLean.Fragen.UniversitaetOrganeUndForschung
