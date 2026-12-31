import AustrianLawLean.UG.Kollegialorgane
import AustrianLawLean.UG.Rektorat
import AustrianLawLean.UG.Senat
import AustrianLawLean.UG.Universitaetsrat
import AustrianLawLean.UG.Forschung
import AustrianLawLean.UG.Klinik
import AustrianLawLean.UG.Organisationsrecht

/-!
# Fragen: Universitätsorgane, Forschungsprojekte, Praktisches Jahr und Universitätssport

Beispielfragen zu den §§ 20a, 21, 23, 25, 26, 35a, 35b und 40 des Universitätsgesetzes 2002. Die Antworten gelten im Modell (siehe
Dateikopf der Module) und nur für öffentliche Universitäten. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.UniversitaetOrganeUndForschung

open AustrianLawLean.Grundlagen.Wertung.Wertung

/-! ## Leitung und Senat -/

open UG.Rektorat UG.Kollegialorgane in
/-- **Frage:** Kann die Rektorin oder der Rektor einer öffentlichen Universität in Österreich abberufen werden?
    **Antwort:** Ja, mit Bescheid und aus vier Gründen: schwere Pflichtverletzung, strafgerichtliche Verurteilung, mangelnde gesundheitliche Eignung oder begründeter Vertrauensverlust. Auf Antrag des Senats braucht es in Senat und Universitätsrat die Mehrheit aller Mitglieder. Von Amts wegen braucht es im Universitätsrat zwei Drittel aller Mitglieder, und der Senat ist vorher zu hören. Mit der Abberufung endet das Arbeitsverhältnis. -/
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
/-- **Frage:** Haben Studierende Sitze im Senat einer öffentlichen Universität in Österreich?
    **Antwort:** Ja. Der Senat hat 18 oder 26 Mitglieder. Davon gehören vier beziehungsweise sechs Sitze den Studierenden. -/
theorem frage_studierende_im_senat :
    sitze 18 .studierende = some 4 ∧ sitze 26 .studierende = some 6 ∧ sitze 20 .studierende = none := by decide

open UG.Rektorat in
/-- **Frage:** Kann die Rektorin oder der Rektor einer öffentlichen Universität in Österreich zweimal hintereinander wiedergewählt werden?
    **Antwort:** Ja. Zwei unmittelbar aufeinanderfolgende Wiederwahlen sind zulässig. Perioden, die vor dem 1. Oktober 2021 abgeschlossen waren, zählen nicht mit. Ob eine dritte Wiederwahl in Folge möglich ist, sagt das Gesetz nicht ausdrücklich. -/
theorem frage_rektor_wiederwahl :
    wiederwahlZulaessig 1 = .ja ∧ wiederwahlZulaessig 2 = .ja ∧ wiederwahlZulaessig 3 = .offen := by decide

open UG.Universitaetsrat UG.Kollegialorgane in
/-- **Frage:** Darf eine Person, die an der Universität angestellt ist, in deren Universitätsrat sitzen (öffentliche Universitäten in Österreich)?
    **Antwort:** Nein. Ausgeschlossen sind auch Mitglieder der Schiedskommission, Mitglieder eines obersten Organs einer anderen Universität und Mitarbeitende des zuständigen Ministeriums. Wer in einem zweiten Universitätsrat sitzt, darf das ebenfalls nicht. Wer in den letzten vier Jahren eine politische Funktion hatte oder dem Rektorat dieser Universität angehörte, ist auch ausgeschlossen. -/
theorem frage_unirat_ausgeschlossen :
    ausgeschlossenNachAbs5 ⟨false, true, false, false, false⟩ false = .ja ∧
    ausgeschlossenNachAbs5 ⟨false, false, true, false, false⟩ false = .ja ∧
    ausgeschlossenNachAbs5 ⟨false, false, false, true, false⟩ false = .ja ∧
    ausgeschlossenNachAbs5 ⟨false, false, false, false, true⟩ false = .ja ∧
    ausgeschlossenNachAbs5 ⟨false, false, false, false, false⟩ true = .ja ∧
    ausgeschlossenNachAbs5 ⟨false, false, false, false, false⟩ false = .offen ∧
    ausgeschlossenDurchVorfunktion .laufend ⟨2028, 3, 1⟩ none = .ja ∧
    ausgeschlossenDurchVorfunktion (.beendet ⟨2025, 1, 1⟩) ⟨2028, 3, 1⟩ none = .ja := by decide +kernel

open UG.Kollegialorgane in
/-- **Frage:** Genügen in einem Kollegialorgan einer öffentlichen Universität in Österreich mit neun Mitgliedern vier Frauen?
    **Antwort:** Ja. Mindestens die Hälfte müssen Frauen sein, bei ungerader Mitgliederzahl wird vorher ein Mitglied abgezogen: Vier von neun genügen, drei nicht. Für Prüfungskommissionen gilt das nicht. Beim Senat zählt es nur, wenn der Arbeitskreis für Gleichbehandlungsfragen die Wahlvorschläge beanstandet hat. -/
theorem frage_frauenanteil :
    frauenanteilGewahrt .sonstiges 9 4 = .ja ∧ frauenanteilGewahrt .sonstiges 9 3 = .nein ∧
    frauenanteilGewahrt .pruefungskommission 9 0 = .ja ∧ frauenanteilGewahrt (.senat false) 18 0 = .ja ∧
    frauenanteilGewahrt (.senat true) 18 8 = .nein := by decide +kernel

/-! ## Forschung -/

open UG.Forschung in
/-- **Frage:** Darf das Rektorat einer öffentlichen Universität in Österreich mein Drittmittelprojekt ohne besonderen Grund verbieten?
    **Antwort:** Nein. Untersagen darf es nur, wenn das Vorhaben Arbeitspflichten, Aufgaben Ihrer Organisationseinheit oder Rechte anderer beeinträchtigt oder wenn bei Auftragsforschung keine Vereinbarung über den vollen Kostenersatz vorliegt. Bei Forschungsförderung verlangt das Gesetz keinen Kostenersatz. Ob es bei einem solchen Grund auch untersagen muss, rechnet das Modell nicht. Melden müssen Sie das Vorhaben dem Rektorat vor der Übernahme. -/
theorem frage_drittmittel_verbieten :
    untersagungZulaessig (voraussetzungenErfuellt .nein .nein .nein) true true = .nein ∧
    untersagungZulaessig (voraussetzungenErfuellt .nein .nein .nein) false false = .nein ∧
    untersagungZulaessig (voraussetzungenErfuellt .ja .nein .nein) true true = .ja ∧
    untersagungZulaessig (voraussetzungenErfuellt .nein .ja .nein) true true = .ja ∧
    untersagungZulaessig (voraussetzungenErfuellt .nein .nein .ja) true true = .ja ∧
    untersagungZulaessig (voraussetzungenErfuellt .nein .nein .nein) true false = .ja ∧
    meldungRechtzeitig none ⟨2027, 3, 1⟩ = .nein ∧ meldungRechtzeitig (some ⟨2027, 2, 1⟩) ⟨2027, 3, 1⟩ = .ja := by decide +kernel

/-! ## Praktisches Jahr und Universitätssport -/

open UG.Klinik in
/-- **Frage:** Bin ich im Klinisch-Praktischen Jahr an einer öffentlichen Universität in Österreich beim Krankenhaus angestellt?
    **Antwort:** Nein, durch das Praktikum allein nicht. Auch eine bloße Unterstützung zum Lebensunterhalt durch den Träger begründet kein Dienst- oder Arbeitsverhältnis. Das gilt ebenso für das Zahnmedizinisch-Klinische Praktikum. Zu anderen Umständen, etwa einer bezahlten Arbeit daneben, sagt das Universitätsgesetz hier nichts. -/
theorem frage_kpj_angestellt :
    arbeitsverhaeltnisDurchPraktikum true false = .nein ∧ arbeitsverhaeltnisDurchPraktikum true true = .offen := by decide

open UG.Organisationsrecht in
/-- **Frage:** Darf ich nach dem Studienabschluss noch beim Universitäts-Sportinstitut einer öffentlichen Universität in Österreich mitmachen?
    **Antwort:** Ja, bis zwei Semester nach dem Abschluss, wenn Sie an einer Hochschule am Standort des Instituts studiert haben. Auch wer dort an einer Hochschule arbeitet, darf hin. Sportinstitute gibt es etwa an den Universitäten Wien, Graz und Innsbruck. Sie stehen nicht nur den eigenen Studierenden offen. Danach kann das Rektorat andere Gruppen zu marktüblichen Preisen zulassen, muss es aber nicht. -/
theorem frage_usi_nach_abschluss :
    sportinstitutNutzbar 1 true (.studierend 2) = .ja ∧ sportinstitutNutzbar 1 true (.studierend 3) = .offen ∧
    sportinstitutNutzbar 4 true (.studierend 1) = .offen ∧ sportinstitutUniversitaet 4 = false ∧
    sportinstitutUniversitaet 1 = true ∧ sportinstitutUniversitaet 2 = true ∧ sportinstitutUniversitaet 3 = true ∧
    sonstigeAufnahmeZulaessig true true = .ja ∧ sonstigeAufnahmeZulaessig false true = .offen := by decide +kernel

end AustrianLawLean.Fragen.UniversitaetOrganeUndForschung
