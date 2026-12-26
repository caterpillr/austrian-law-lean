import AustrianLawLean.OoeGO.Volksrechte
import AustrianLawLean.NOeGO.Volksrechte
import AustrianLawLean.KtnAGO.Volksrechte
import AustrianLawLean.SbgGO.Volksrechte
import AustrianLawLean.BgldGO.Volksrechte
import AustrianLawLean.TirGO.Volksrechte

/-!
# Fragen: Mitbestimmen in der Gemeinde

Beispielfragen an die Module zu Volksbefragung, Initiative, Volksabstimmung und Petition in den Gemeindeordnungen von
Oberösterreich, Niederösterreich, Kärnten, Salzburg, Burgenland und Tirol. Die Antworten gelten im Modell (siehe
Dateiköpfe), jeweils für die am genannten Tag geltende Fassung. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GemeindeVolksrechte

open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-! ## Oberösterreich -/

open OoeGO.Volksrechte in
/-- **Frage:** Ihre Gemeinde in Oberösterreich hatte bei der letzten Gemeinderatswahl 4.000 Wahlberechtigte. Reichen 500 Unterstützungen für eine Volksbefragung?
**Antwort:** Nein, in Oberösterreich sind dafür 15 Prozent nötig. Das sind 600 Unterstützungserklärungen. -/
theorem frage_ooe_fuenfhundert :
    genugUnterstuetzt 500 4000 ⟨2026, 12, 1⟩ = some .nein ∧ genugUnterstuetzt 600 4000 ⟨2026, 12, 1⟩ = some .ja := by
  decide +kernel

open OoeGO.Volksrechte in
/-- **Frage:** Ihre Gemeinde in Oberösterreich hat 900 Wahlberechtigte. Brauchen Sie für eine Volksbefragung 162 Unterstützungen, also 18 Prozent?
**Antwort:** Nein, in Oberösterreich genügen in diesem Fall 150 Unterstützungen. Diese Zahl reicht in kleinen Gemeinden jedenfalls. -/
theorem frage_ooe_hundertfuenfzig :
    genugUnterstuetzt 150 900 ⟨2026, 12, 1⟩ = some .ja := by decide +kernel

open OoeGO.Volksrechte in
/-- **Frage:** Die Frage zu Ihrer Volksbefragung in Oberösterreich wurde am 1. September 2026 an der Amtstafel kundgemacht. Das Gemeindeamt ist von Montag bis Freitag geöffnet. Können Sie am 9. Oktober noch unterschreiben?
**Antwort:** Ja, in Oberösterreich zählen Tage ohne Dienstbetrieb nicht zur Frist. Hier sind das zehn Tage an fünf Wochenenden. Am 12. Oktober wäre es zu spät. -/
theorem frage_ooe_amt_geschlossen :
    unterstuetzungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 9⟩ 10 = some .ja ∧
    unterstuetzungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 12⟩ 10 = some .nein := by decide +kernel

/-! ## Niederösterreich -/

open NOeGO.Volksrechte in
/-- **Frage:** Sie wollen in Niederösterreich einen Initiativantrag stellen. Bei der letzten Gemeinderatswahl kostete ein Mandat 80 Stimmen. Genügen 80 Unterschriften?
**Antwort:** Ja, in Niederösterreich braucht es so viele Unterschriften, wie ein Mandat Stimmen gekostet hat. Alle Unterzeichnenden müssen wahlberechtigt sein. -/
theorem frage_noe_initiative :
    initiativeGenugUnterstuetzt 80 80 2000 ⟨2026, 12, 1⟩ = some .ja := by decide +kernel

open NOeGO.Volksrechte in
/-- **Frage:** Ihre Initiative auf eine Volksbefragung in Niederösterreich hat mehr als 10 Prozent der Wahlberechtigten hinter sich. Ihr Zustellungsbevollmächtigter besteht auf der Befragung. Muss der Gemeinderat sie anordnen?
**Antwort:** Offen, denn in Niederösterreich widersprechen sich hier Wortlaut und Zweck des Gesetzes. Nach dem Wortlaut entfiele die Pflicht, obwohl gerade die Befragung verlangt wird. Angenommen ist, dass die Sache zulässig und noch nicht erledigt ist. -/
theorem frage_noe_beharren :
    anordnungspflicht true 201 2000 false true ⟨2026, 12, 1⟩ = some .offen := by decide +kernel

/-! ## Kärnten -/

open KtnAGO.Volksrechte in
/-- **Frage:** Können Sie in einer Kärntner Gemeinde ein Volksbegehren per E-Mail einbringen?
**Antwort:** Nein, in Kärnten ist das elektronisch nicht zulässig. Sie müssen es schriftlich beim Bürgermeister einbringen. -/
theorem frage_ktn_email :
    begehrenFormgerecht true true true true true true true ⟨2026, 12, 1⟩ = some .nein := by decide +kernel

open KtnAGO.Volksrechte in
/-- **Frage:** Sie haben in Kärnten am 1. September 2026 eine Petition eingebracht, die 5 Prozent der Wahlberechtigten unterschrieben haben. Muss die Gemeinde bis 1. März 2027 schriftlich antworten?
**Antwort:** Ja, in Kärnten muss die Antwort innerhalb von sechs Monaten kommen. Voraussetzung ist, dass es um eigene Angelegenheiten der Gemeinde geht und eine Person samt Zustelladresse genannt ist. -/
theorem frage_ktn_petition :
    qualifiziertePetition 100 2000 true true ⟨2026, 9, 1⟩ = some .ja ∧
    petitionAntwortRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    petitionAntwortRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ = some .nein := by decide +kernel

/-! ## Salzburg -/

open SbgGO.Volksrechte in
/-- **Frage:** Ihr Bürgerbegehren in Salzburg hat Unterschriften von 8 Prozent der Wahlberechtigten, weil bisher zu wenige unterschrieben haben. Bekommen Sie eine Nachfrist?
**Antwort:** Nein, in Salzburg gibt es die Nachfrist nur, wenn Personen unterschrieben haben, die das nicht durften, und die Zahl deshalb nicht reicht. Ersetzt man diese Unterschriften, müsste die nötige Zahl erreicht sein. -/
theorem frage_sbg_nachfrist :
    begehrenNachfristZuSetzen 160 0 2000 ⟨2026, 12, 1⟩ = some false ∧
    begehrenNachfristZuSetzen 160 40 2000 ⟨2026, 12, 1⟩ = some true := by decide +kernel

open SbgGO.Volksrechte in
/-- **Frage:** Sie haben in Salzburg am 2. März 2026 ein Bürgerbegehren unterschrieben. Die Liste wird am 3. September 2026 eingebracht. Zählt Ihre Unterschrift noch?
**Antwort:** Nein, in Salzburg zählt eine Unterschrift nicht mehr, wenn sie beim Einbringen länger als sechs Monate zurückliegt. -/
theorem frage_sbg_alte_unterschrift :
    unterschriftZaehlt ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = some .nein := by decide +kernel

open SbgGO.Volksrechte in
/-- **Frage:** Können Sie in Salzburg über eine Gemeindeabgabe abstimmen lassen?
**Antwort:** Nein, in Salzburg sind Abgaben von Abstimmungen ausgeschlossen. -/
theorem frage_sbg_abgabe :
    gegenstandZulaessig true false false false false ⟨2026, 12, 1⟩ = some .nein := by decide +kernel

/-! ## Burgenland -/

open BgldGO.Volksrechte in
/-- **Frage:** Bei einer Volksabstimmung in Ihrer burgenländischen Gemeinde stimmen 39 Prozent ab, fast alle mit Nein. Ist der Beschluss des Gemeinderates damit unwirksam?
**Antwort:** Nein, im Burgenland wird er erst unwirksam, wenn mindestens 40 Prozent teilnehmen. Er gilt dann, sobald die Einspruchsfrist abgelaufen oder über einen Einspruch entschieden ist. -/
theorem frage_bgld_quorum :
    beschlussNichtWirksam 390 1000 380 390 = .nein := by decide

open BgldGO.Volksrechte in
/-- **Frage:** Sie haben im Burgenland am 1. September 2026 mit 10 Prozent hinter Ihrer Initiative Auskunft vom Bürgermeister verlangt. Darf er sich sechs Wochen Zeit lassen?
**Antwort:** Nein, im Burgenland sind es seit September 2025 vier Wochen. Das gilt, wenn keine Geheimhaltungsgründe entgegenstehen. -/
theorem frage_bgld_auskunft :
    auskunftRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 10, 13⟩ false = some .nein ∧
    auskunftRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ false = some .ja := by decide +kernel

/-! ## Tirol -/

open TirGO.Volksrechte in
/-- **Frage:** In Ihrer Tiroler Gemeinde haben 100 von 600 Stimmberechtigten eine Volksbefragung verlangt. Muss sie stattfinden?
**Antwort:** Ja, in Tirol genügt ein Sechstel. Voraussetzung ist, dass über den Gegenstand befragt werden darf und die Frage zulässig ist. -/
theorem frage_tir_sechstel :
    befragungDurchzufuehren .ja 100 600 0 15 false ⟨2026, 12, 1⟩ = some .ja := by decide +kernel

open TirGO.Volksrechte in
/-- **Frage:** Sie geben bei einer Volksbefragung in Tirol ein Kuvert mit einem Ja-Zettel und einem Nein-Zettel ab. Zählt einer davon?
**Antwort:** Nein, in Tirol sind dann beide ungültig. -/
theorem frage_tir_kuvert : kuvertStimme [.ja, .nein] = none := by decide

end AustrianLawLean.Fragen.GemeindeVolksrechte
