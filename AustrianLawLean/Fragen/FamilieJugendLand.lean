import AustrianLawLean.KFFG.Familienzuschuss
import AustrianLawLean.StKBFG.Betreuung
import AustrianLawLean.StGschEG.Hilfe
import AustrianLawLean.WienTBG.Tagesbetreuung

/-!
# Fragen: Familien-, Kinderbetreuungs- und Gewaltschutzförderung der Länder

Beispielfragen an die Module von AustrianLawLean.KFFG.Familienzuschuss (Kärnten, K-FFG),
AustrianLawLean.StKBFG.Betreuung (Steiermark, StKBFG 2019) und AustrianLawLean.StGschEG.Hilfe
(Steiermark, StGschEG) und AustrianLawLean.WTBG.Tagesbetreuung (Wien, WTBG). Die Antworten gelten im Modell (siehe Dateikopf der Module), mit den Beträgen
des Gesetzestextes. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.FamilieJugendLand

/-! ## Familienzuschuss in Kärnten -/

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** Bekommt in Kärnten eine Familie mit zwei Erwachsenen, zwei Kindern und 36 000 Euro
Jahreseinkommen einen Familienzuschuss, und wie hoch ist er im Monat?
**Antwort:** Ja, 60 Euro im Monat nach § 6 Abs 3 K-FFG (Stufe bis 1 143 Euro pro Kopf). Annahmen: alle
Voraussetzungen des § 5 Abs 1 sind erfüllt; die Beträge sind die des Gesetzestextes, eine Verordnung nach
§ 6 Abs 4 ist nicht geprüft. -/
theorem frage_kaernten_zuschuss_familie : monatsbetrag .zweiErwachsene 2 3600000
    ⟨true, true, true, true, true, true, true⟩ = some 60 := by decide

open AustrianLawLean.KFFG.Familienzuschuss in
/-- **Frage:** Bekommt eine alleinerziehende Mutter in Kärnten den Zuschuss noch in dem Monat, in dem ihr
Kind zehn Jahre alt wird?
**Antwort:** Ja, in diesem Monat wird der Zuschuss letztmalig gewährt (§ 8 Abs 6 K-FFG). Im folgenden Monat
nicht mehr. Annahme: das Kind ist zu Monatsbeginn 119 Monate alt. -/
theorem frage_kaernten_zehnter_geburtstag : alterZahlbar 119 = true ∧ alterZahlbar 120 = false := by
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
Annahme: keine Unterbrechung der Verjährung durch Zugang einer Forderung. -/
theorem frage_kaernten_verjaehrung : rueckforderungVerjaehrt 2024 2028 = true := by decide

/-! ## Kinderbetreuung in der Steiermark -/

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Bekommt in der Steiermark ein Kindergarten mit neun eingeschriebenen Kindern den Beitrag zum
Personalaufwand?
**Antwort:** Nein, nach § 5 Abs 1 lit b StKBFG 2019 braucht ein Kindergarten zehn eingeschriebene Kinder.
Annahme: die übrigen Voraussetzungen des § 4 sind erfüllt. -/
theorem frage_stmk_kindergarten_mindestzahl : erfuelltMindestzahl .kindergarten 0 9 = false := by decide

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Zählt in der Steiermark eine Integrationsgruppe mit vier Kindern mit besonderen
Erziehungsansprüchen und fünf Kindern ohne solche Ansprüche für die Förderung?
**Antwort:** Nein, nach § 5 Abs 1 lit f bb StKBFG 2019 braucht die Integrationsgruppe sechs Kinder ohne
besondere Erziehungsansprüche zusätzlich zu den vier. -/
theorem frage_stmk_integration : erfuelltMindestzahl .integration 4 5 = false := by decide

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Darf in der Steiermark für ein Kind im verpflichtenden Kinderbetreuungsjahr bei 30
Wochenstunden außerhalb der Hauptferien ein Kostenbeitrag eingehoben werden?
**Antwort:** Nein, nach § 8 Abs 1 StKBFG 2019 wird ab 30 Wochenstunden kein Kostenbeitrag eingehoben.
Annahme: das Kind besucht einen Kindergarten in der kooperativen oder Integrationsform. -/
theorem frage_stmk_kostenbeitrag : kostenbeitrag true 30 false = .frei := by decide

open AustrianLawLean.StKBFG.Betreuung in
/-- **Frage:** Bekommt die Erhalterin für ein Kind im Pflichtjahr mehr als zehn Monate
Beitragsersatz?
**Antwort:** Nein, nach § 8 Abs 2 StKBFG 2019 höchstens zehnmal im Jahr; elf Monate bringen nicht mehr als
zehn. Annahme: der Grundbetrag ohne Wertsicherung. -/
theorem frage_stmk_pflichtjahr_zehn_monate : pflichtjahrSumme 11 = pflichtjahrSumme 10 := by decide

/-! ## Gewaltschutz in der Steiermark -/

open AustrianLawLean.StGschEG.Hilfe in
/-- **Frage:** Hat in der Steiermark ein gewaltbetroffener Mann Anspruch auf Hilfe in einer
Frauenschutzeinrichtung nach dem StGschEG?
**Antwort:** Nein, § 1 nennt Frauen und Minderjährige, die mit ihnen im Haushalt leben. Annahme: alle vier
Voraussetzungen des § 3 Abs 1 sind erfüllt. -/
theorem frage_stmk_gewaltschutz_mann :
    anspruchFestgestellt .andere ⟨true, true, true, true⟩ = false := by
  unfold anspruchFestgestellt
  simp

open AustrianLawLean.StGschEG.Hilfe in
/-- **Frage:** Kann eine Frau in der Steiermark länger als vier Monate in einer Frauenschutzeinrichtung
bleiben?
**Antwort:** Ja, bis zu sechs Monate, wenn nach § 4 Abs 2 und Abs 3 StGschEG zwei Verlängerungen bewilligt
werden; die zweite Verlängerung (§ 4 Abs 3) ist eine Ermessensentscheidung. -/
theorem frage_stmk_gewaltschutz_dauer : obergrenzeMonate true true = 6 ∧
    obergrenzeMonate true false = 4 := by decide

open AustrianLawLean.StGschEG.Hilfe in
/-- **Frage:** Muss die Frauenschutzeinrichtung die Aufnahme einer Frau dem Land in der Steiermark innerhalb
von drei Tagen melden?
**Antwort:** Ja, nach § 3 Abs 2 StGschEG innerhalb von drei Tagen. Annahme: die Tage werden ab dem Aufnahmetag
gezählt. -/
theorem frage_stmk_gewaltschutz_meldung : verstaendigungRechtzeitig 3 = true := by decide

/-! ## Tagesbetreuung in Wien -/

open AustrianLawLean.WienTBG.Tagesbetreuung in
/-- **Frage:** Ist in Wien die Betreuung eines Kindes durch die Großmutter gegen Entgelt, regelmäßig und
halbtags eine Tagesbetreuung nach dem Wiener Tagesbetreuungsgesetz?
**Antwort:** Nein, Verwandte bis zum dritten Grad fallen nach § 1 Abs 1 Z 1 WTBG nicht darunter. Annahme: das Kind
ist fünf Jahre alt. -/
theorem frage_wien_grossmutter : istTagesbetreuungFestgestellt ⟨60, true, true, true, true, false⟩ = false := by
  decide

open AustrianLawLean.WienTBG.Tagesbetreuung in
/-- **Frage:** Muss die Behörde in Wien die Bewilligung einer Tagesmutter widerrufen, wenn sie sechs Monate keine
Kinder betreut hat?
**Antwort:** Ja, nach § 3b Abs 1 Z 5 WTBG ist der Widerruf dann zu erlassen. Annahme: die sechs Monate sind volle
Monate ohne Ausübung. -/
theorem frage_wien_widerruf : widerrufWegenNichtAusuebung 6 = true := by decide

end AustrianLawLean.Fragen.FamilieJugendLand
