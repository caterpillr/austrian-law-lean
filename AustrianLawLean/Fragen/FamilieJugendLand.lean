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
/-- **Frage:** Kann in Kärnten eine Familie mit zwei Erwachsenen, zwei Kindern und 36 000 Euro
Jahreseinkommen für das Jahr 2025 einen Familienzuschuss erhalten, und wie hoch ist er im Monat?
**Antwort:** Ja, er kann gewährt werden (§ 2 Abs 1 und § 5 Abs 1 K-FFG); nach § 6 Abs 3 K-FFG (Stufe bis 1 143 Euro
pro Kopf) waren es 60 Euro im Monat. Seit 2026 gelten die Beträge einer Verordnung nach § 6 Abs 4, die nicht
modelliert sind. Annahmen: alle Voraussetzungen des § 5 Abs 1 sind erfüllt; ob der Betrag je Haushalt oder je Kind
gilt, sagt der Text nicht, das Modell rechnet je Haushalt. -/
theorem frage_kaernten_zuschuss_familie : monatsbetragAm (datumKey 2025 6 1) .zweiErwachsene 2 3600000
    ⟨true, true, true, true, true, true, true⟩ = some 60 := by decide

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** Bekommt in Kärnten eine alleinerziehende Mutter den Zuschuss noch in dem Monat, in dem ihr
Kind zehn Jahre alt wird?
**Antwort:** Ja, dieser Monat ist der letzte, in dem der Zuschuss gewährt werden darf (§ 8 Abs 6 K-FFG); im folgenden
Monat nicht mehr. Annahme: die übrigen Voraussetzungen sind erfüllt, und die Vollendung fällt in diesen Monat. -/
theorem frage_kaernten_zehnter_geburtstag : alterZahlbar 120 true = true ∧ alterZahlbar 121 false = false := by
  decide

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** Kann in Kärnten der Familienzuschuss über 48 Monate hinaus bezogen werden?
**Antwort:** Nein, der Gesamtzeitraum des Förderbezugs darf 48 Monate nicht übersteigen (§ 3 Abs 4 K-FFG).
Annahme: 43 Monate sind schon bezogen, und ein Antrag über sechs Monate würde 49 ergeben. -/
theorem frage_kaernten_48_monate : gesamtdauerZulaessig 43 6 = false := by decide

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** Ist in Kärnten eine Rückforderung von zu Unrecht bezogenem Familienzuschuss verjährt, wenn
die letzte Auszahlung im Jahr 2024 war und die Rückforderung am 1. Jänner 2028 geltend gemacht wird?
**Antwort:** Ja, nach § 9a Abs 4 K-FFG verjährt die Rückforderung drei Jahre nach Ablauf des Jahres 2024.
Annahmen: keine Unterbrechung der Verjährung durch Zugang einer Forderung; eine Verschiebung nach § 903 ABGB
ist nicht gerechnet (offen). -/
theorem frage_kaernten_verjaehrung : rueckforderungVerjaehrt 2024 2028 = true := by decide

/-! ## Kinderbetreuung in der Steiermark -/

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Kann in der Steiermark ein Kindergarten mit neun eingeschriebenen Kindern den Beitrag zum
Personalaufwand bekommen?
**Antwort:** Nein, nach der Mindestzahl des § 5 Abs 1 lit b StKBFG 2019 braucht ein Kindergarten zehn eingeschriebene
Kinder. Annahmen: die übrigen Voraussetzungen des § 4 sind erfüllt, und es gibt keine Ausnahmegenehmigung der
Landesregierung (§ 4 Abs 1 lit b). -/
theorem frage_stmk_kindergarten_mindestzahl : erfuelltMindestzahl .kindergarten 0 9 = false := by decide

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Zählt in der Steiermark eine Integrationsgruppe mit vier Kindern mit besonderen
Erziehungsansprüchen und fünf Kindern ohne solche Ansprüche für die Förderung?
**Antwort:** Nein, nach § 5 Abs 1 lit f bb StKBFG 2019 braucht die Integrationsgruppe sechs Kinder ohne
besondere Erziehungsansprüche zusätzlich zu den vier. Annahme: keine Ausnahmegenehmigung (§ 4 Abs 1 lit b). -/
theorem frage_stmk_integration : erfuelltMindestzahl .integration 4 5 = false := by decide

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Muss in der Steiermark für ein Kind im verpflichtenden Kinderbetreuungsjahr bei 30
Wochenstunden außerhalb der Hauptferien kein Kostenbeitrag eingehoben werden, damit der Pflichtjahr-Beitragsersatz
gewährt wird?
**Antwort:** Ja, nach § 8 Abs 1 Z 2 StKBFG 2019 ist das eine Voraussetzung des Beitragsersatzes, keine Erlaubnis
oder Verbot außerhalb der Förderung. Annahme: das Kind besucht eine in § 8 Abs 1 genannte Einrichtung (keine
Krippe, keine Tageseltern). -/
theorem frage_stmk_kostenbeitrag : kostenbeitrag true 30 false = .frei := by decide

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Bekommt die Erhalterin für ein Kind im Pflichtjahr mehr als zehn Monate
Beitragsersatz?
**Antwort:** Nein, nach § 8 Abs 2 StKBFG 2019 höchstens zehnmal im Jahr; elf Monate bringen nicht mehr als
zehn. Annahme: der Grundbetrag ohne Wertsicherung. -/
theorem frage_stmk_pflichtjahr_zehn_monate : pflichtjahrSumme 11 = pflichtjahrSumme 10 := by decide

/-! ## Gewaltschutz in der Steiermark -/

open AustrianLawLean.StGschEG.Hilfe in
/-- **Frage:** Hat in der Steiermark ein gewaltbetroffener erwachsener Mann Anspruch auf Hilfe in einer
Frauenschutzeinrichtung nach dem StGschEG?
**Antwort:** Nein, § 1 nennt Frauen und Minderjährige, die mit ihnen im Haushalt leben; ein minderjähriger Sohn
im Haushalt der Frau fällt darunter, ein erwachsener Mann nicht. Annahme: alle vier Voraussetzungen des § 3 Abs 1
sind erfüllt. -/
theorem frage_stmk_gewaltschutz_mann :
    anspruchFestgestellt .andere ⟨true, true, true, true⟩ = false := by
  unfold anspruchFestgestellt
  simp

open AustrianLawLean.StGschEG.Hilfe in
/-- **Frage:** Kann eine Frau in der Steiermark länger als vier Monate in einer Frauenschutzeinrichtung
bleiben?
**Antwort:** Ja, bis zu sechs Monate, wenn nach § 4 Abs 2 und Abs 3 StGschEG zwei Verlängerungen bewilligt
werden; die zweite Verlängerung (§ 4 Abs 3) ist eine Ermessensentscheidung. Annahme: beide Anträge sind
rechtzeitig (§ 4 Abs 4). -/
theorem frage_stmk_gewaltschutz_dauer : obergrenzeMonate true true = 6 ∧
    obergrenzeMonate true false = 4 := by decide

open AustrianLawLean.StGschEG.Hilfe in
/-- **Frage:** Muss die Frauenschutzeinrichtung die Aufnahme einer Frau dem Land in der Steiermark innerhalb
von drei Tagen melden?
**Antwort:** Ja, nach § 3 Abs 2 StGschEG innerhalb von drei Tagen. Annahmen: die Tage werden ab dem Aufnahmetag
gezählt; ob die Frist auf einen Werktag verschoben wird, regelt der Text nicht, das Modell verschiebt nicht. -/
theorem frage_stmk_gewaltschutz_meldung : verstaendigungRechtzeitig 3 = true := by decide

end AustrianLawLean.Fragen.FamilieJugendLand
