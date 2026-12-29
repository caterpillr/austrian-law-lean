import AustrianLawLean.KFFG.Familienzuschuss
import AustrianLawLean.StKBFG.Betreuung
import AustrianLawLean.StGschEG.Hilfe

/-!
# Fragen: Familien-, Kinderbetreuungs- und Gewaltschutzförderung der Länder

Beispielfragen an die Module von AustrianLawLean.KFFG.Familienzuschuss (Kärnten, K-FFG),
AustrianLawLean.StKBFG.Betreuung (Steiermark, StKBFG 2019) und AustrianLawLean.StGschEG.Hilfe
(Steiermark, StGschEG). Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den Beträgen
des Gesetzestextes. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilieJugendLand

/-! ## Familienzuschuss in Kärnten -/

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** Kann ich in Kärnten im Jänner 2027 noch Familienzuschuss beantragen, und was wird aus meinem laufenden?
**Antwort:** Neu beantragen können Sie ihn nicht mehr: Kärnten hat den Familienzuschuss mit 1. Jänner 2027 abgeschafft (LGBl. Nr. 95/2026).
Wurde er Ihnen vorher zuerkannt, wird er bis zum Ende des bewilligten Zeitraums weitergezahlt, verlängern lässt er sich
nicht. Haben Sie 2026 angesucht und noch keine Entscheidung, sagt das Gesetz nicht, was gilt; fragen Sie beim Land nach. -/
theorem frage_kaernten_zuschuss_ab_2027 :
    zahlbarAb2027 ⟨2027, 1, 11⟩ none ⟨2027, 2, 1⟩ = .nein ∧
    zahlbarAb2027 ⟨2026, 10, 5⟩ (some (⟨2026, 10, 20⟩, ⟨2027, 4, 30⟩)) ⟨2027, 4, 1⟩ = .ja ∧
    zahlbarAb2027 ⟨2026, 10, 5⟩ (some (⟨2026, 10, 20⟩, ⟨2027, 4, 30⟩)) ⟨2027, 5, 1⟩ = .nein ∧
    zahlbarAb2027 ⟨2026, 12, 15⟩ none ⟨2027, 2, 1⟩ = .offen := by decide +kernel

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** Wir sind in Kärnten zwei Erwachsene mit zwei Kindern und haben 36 000 Euro Jahreseinkommen. Wie hoch ist
der Familienzuschuss im Jahr 2026?
**Antwort:** Er kann 112 Euro im Monat betragen. 2025 waren es 60 Euro. Sie müssen die übrigen Voraussetzungen erfüllen,
zum Beispiel Familienbeihilfe beziehen. Einen Rechtsanspruch auf den Zuschuss gibt es nicht. Ab 1. Jänner 2027 wird er nicht mehr
neu gewährt. -/
theorem frage_kaernten_zuschuss_familie : monatsbetragAm (datumKey 2026 6 1) .zweiErwachsene 2 3600000
    ⟨true, true, true, true, true, true, true⟩ = some 112 ∧ monatsbetragAm (datumKey 2025 6 1) .zweiErwachsene 2 3600000
    ⟨true, true, true, true, true, true, true⟩ = some 60 := by decide

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** Mein Kind wird in diesem Monat zehn. Gibt es den Familienzuschuss in Kärnten noch für diesen Monat?
**Antwort:** Ja, wenn er Ihnen vor 2027 zuerkannt wurde: Der Monat des zehnten Geburtstags ist der letzte. Neue Zuschüsse gibt es ab
1. Jänner 2027 nicht mehr. -/
theorem frage_kaernten_zehnter_geburtstag : alterZahlbar 120 true = true ∧ alterZahlbar 121 false = false := by
  decide

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** Ich hatte in Kärnten schon 43 Monate Familienzuschuss bezogen, als ich 2026 einen neuen Antrag stellte. Konnte er für weitere sechs Monate bewilligt werden?
**Antwort:** Nein, nicht für die vollen sechs Monate: Insgesamt waren höchstens 48 Monate möglich. Ab 1. Jänner 2027 gibt es keinen
neuen Zuschuss mehr. -/
theorem frage_kaernten_48_monate : gesamtdauerZulaessig 43 6 = false := by decide

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** In Kärnten wurde mir zuletzt 2024 ein Familienzuschuss ausgezahlt, der zurückgefordert werden soll. Ist die
Forderung am 1. Jänner 2028 verjährt?
**Antwort:** Ja, grundsätzlich schon, drei Jahre nach Ablauf des Jahres 2024. Das gilt nicht, wenn die Forderung Ihnen
vorher zugegangen ist. Lassen Sie den Zugang prüfen. -/
theorem frage_kaernten_verjaehrung : rueckforderungVerjaehrt 2024 2028 = true := by decide

/-! ## Kinderbetreuung in der Steiermark -/

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Bekommt in der Steiermark ein Kindergarten mit neun eingeschriebenen Kindern den Beitrag zum
Personalaufwand?
**Antwort:** Nein. Ein Kindergarten braucht zehn eingeschriebene Kinder. Die Landesregierung kann eine Ausnahme
bewilligen. -/
theorem frage_stmk_kindergarten_mindestzahl : erfuelltMindestzahl .kindergarten 0 9 = false := by decide

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Reicht in der Steiermark eine Integrationsgruppe mit vier Kindern mit besonderen Erziehungsansprüchen und
fünf Kindern ohne solche für die Förderung?
**Antwort:** Nein. Dazu kommen müssen sechs Kinder ohne besondere Erziehungsansprüche. Die Landesregierung kann eine
Ausnahme bewilligen. -/
theorem frage_stmk_integration : erfuelltMindestzahl .integration 4 5 = false := by decide

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Mein Kind ist in der Steiermark im verpflichtenden Kindergartenjahr und 30 Stunden pro Woche betreut.
Zahle ich außerhalb der Sommerferien einen Beitrag?
**Antwort:** Nein, wenn der Kindergarten den Beitragsersatz des Landes bekommt. Dafür darf er bis 30 Stunden keinen
Beitrag verlangen. Für Kinderkrippen und Tageseltern gilt das nicht. -/
theorem frage_stmk_kostenbeitrag : kostenbeitrag true 30 false = .frei := by decide

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Bekommt der Kindergarten in der Steiermark für mein Kind im Pflichtjahr mehr als zehn Monate
Beitragsersatz?
**Antwort:** Nein. Höchstens zehnmal im Jahr wird er bezahlt. -/
theorem frage_stmk_pflichtjahr_zehn_monate : pflichtjahrSumme 11 = pflichtjahrSumme 10 := by decide

/-! ## Gewaltschutz in der Steiermark -/

open AustrianLawLean.StGschEG.Hilfe in
/-- **Frage:** Ich bin ein erwachsener Mann in der Steiermark und von Gewalt betroffen. Bekomme ich Hilfe in einer
Frauenschutzeinrichtung?
**Antwort:** Nein. Die Hilfe ist für Frauen und für Minderjährige, die mit ihnen im Haushalt leben. Wenden Sie sich an ein
Gewaltschutzzentrum oder im Notfall an die Polizei. -/
theorem frage_stmk_gewaltschutz_mann :
    anspruchFestgestellt .andere ⟨true, true, true, true⟩ = false := by
  unfold anspruchFestgestellt
  simp

open AustrianLawLean.StGschEG.Hilfe in
/-- **Frage:** Kann ich in der Steiermark länger als vier Monate in einer Frauenschutzeinrichtung bleiben?
**Antwort:** Ja, bis zu sechs Monate, wenn beide Verlängerungen bewilligt werden. Die zweite Verlängerung liegt im
Ermessen. Stellen Sie den Antrag spätestens zwei Wochen vor Ende der Frist. -/
theorem frage_stmk_gewaltschutz_dauer : obergrenzeMonate true true = 6 ∧
    obergrenzeMonate true false = 4 := by decide

open AustrianLawLean.StGschEG.Hilfe in
/-- **Frage:** Bis wann muss eine Frauenschutzeinrichtung in der Steiermark meine Aufnahme dem Land melden?
**Antwort:** Innerhalb von drei Tagen. Eine Meldung am dritten Tag ist rechtzeitig, am vierten zu spät. -/
theorem frage_stmk_gewaltschutz_meldung : verstaendigungRechtzeitig 3 = true ∧ verstaendigungRechtzeitig 4 = false := by
  decide

end AustrianLawLean.Fragen.FamilieJugendLand
