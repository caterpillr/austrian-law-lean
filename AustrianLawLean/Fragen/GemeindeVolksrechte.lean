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
/-- **Frage:** Unsere Gemeinde in Oberösterreich hatte bei der letzten Gemeinderatswahl 4.000 Wahlberechtigte. Reichen 500
Unterschriften für eine Volksbefragung?
**Antwort:** Nein, nötig sind 15 %, also 600 Unterstützungserklärungen (§ 38 Abs 1 Z 2 Oö. GemO). Angenommen:
Stichtag 1. Dezember 2026. -/
theorem frage_ooe_fuenfhundert :
    genugUnterstuetzt 500 4000 ⟨2026, 12, 1⟩ = some .nein ∧ genugUnterstuetzt 600 4000 ⟨2026, 12, 1⟩ = some .ja := by
  decide +kernel

open OoeGO.Volksrechte in
/-- **Frage:** Unsere Gemeinde in Oberösterreich hat 900 Wahlberechtigte. Brauchen wir 18 %, also 162 Unterschriften, für eine Volksbefragung?
**Antwort:** Nein, 150 Unterstützungen genügen jedenfalls (§ 38 Abs 1 Z 1 Oö. GemO). Angenommen: Stichtag 1. Dezember
2026. -/
theorem frage_ooe_hundertfuenfzig :
    genugUnterstuetzt 150 900 ⟨2026, 12, 1⟩ = some .ja := by decide +kernel

open OoeGO.Volksrechte in
/-- **Frage:** Die Frage zu unserer Volksbefragung in Oberösterreich wurde am 1. September 2026 an der Amtstafel kundgemacht. Das Gemeindeamt
ist von Montag bis Freitag geöffnet. Kann ich am 9. Oktober noch unterschreiben?
**Antwort:** Ja, Tage ohne Dienstbetrieb zählen nicht mit, hier zehn Tage an fünf Wochenenden (§ 38 Abs 5 Oö. GemO); am
12. Oktober wäre es zu spät. Angenommen: Antrag am 1. September 2026, keine weiteren Schließtage. -/
theorem frage_ooe_amt_geschlossen :
    unterstuetzungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 9⟩ 10 = some .ja ∧
    unterstuetzungRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ ⟨2026, 10, 12⟩ 10 = some .nein := by decide +kernel

/-! ## Niederösterreich -/

open NOeGO.Volksrechte in
/-- **Frage:** Wir sind in Niederösterreich und wollen einen Initiativantrag stellen. Bei der letzten Gemeinderatswahl
kostete ein Mandat 80 Stimmen. Genügen 80 Unterschriften?
**Antwort:** Ja (§ 16 Abs 4 NÖ GemO). Angenommen: 2.000 Wahlberechtigte, Einlangen am 1. Dezember 2026, alle
Unterzeichnenden sind wahlberechtigt. -/
theorem frage_noe_initiative :
    initiativeGenugUnterstuetzt 80 80 2000 ⟨2026, 12, 1⟩ = some .ja := by decide +kernel

open NOeGO.Volksrechte in
/-- **Frage:** Unsere Initiative auf eine Volksbefragung in Niederösterreich hat mehr als 10 % der Wahlberechtigten hinter sich, und unser
Zustellungsbevollmächtigter besteht auf der Befragung. Muss der Gemeinderat sie anordnen?
**Antwort:** Offen. Der Satz des § 16b Abs 1 NÖ GemO lässt sich für diesen Fall nicht eindeutig lesen. Angenommen:
201 von 2.000 Wahlberechtigten, Sache zulässig und nicht erledigt. -/
theorem frage_noe_beharren :
    anordnungspflicht true 201 2000 false true ⟨2026, 12, 1⟩ = some .offen := by decide +kernel

/-! ## Kärnten -/

open KtnAGO.Volksrechte in
/-- **Frage:** Kann ich in einer Kärntner Gemeinde ein Volksbegehren per E-Mail einbringen?
**Antwort:** Nein, elektronisch ist das unzulässig (§ 55 Abs 3 K-AGO, seit 2023). Angenommen: Einbringung am 1. Dezember
2026, alle übrigen Angaben vollständig. -/
theorem frage_ktn_email :
    begehrenFormgerecht true true true true true true true ⟨2026, 12, 1⟩ = some .nein := by decide +kernel

open KtnAGO.Volksrechte in
/-- **Frage:** 5 % der Wahlberechtigten haben unsere Petition am 1. September 2026 eingebracht. Wir sind in Kärnten. Muss die Gemeinde bis
1. März 2027 schriftlich antworten?
**Antwort:** Ja, spätestens innerhalb von sechs Monaten ab Einlangen (§ 61a Abs 3 K-AGO). Angenommen: 100 von 2.000
Wahlberechtigten, eigener Wirkungsbereich, Einbringer und Zustelladresse benannt. -/
theorem frage_ktn_petition :
    qualifiziertePetition 100 2000 true true ⟨2026, 9, 1⟩ = some .ja ∧
    petitionAntwortRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 1⟩ = some .ja ∧
    petitionAntwortRechtzeitig ⟨2026, 9, 1⟩ ⟨2027, 3, 2⟩ = some .nein := by decide +kernel

/-! ## Salzburg -/

open SbgGO.Volksrechte in
/-- **Frage:** Unser Bürgerbegehren in Salzburg hat Unterschriften von 8 % der Wahlberechtigten; der Rest fehlt, weil noch
niemand mehr unterschrieben hat. Bekommen wir eine Nachfrist?
**Antwort:** Nein, die Nachfrist gibt es nur, wenn die Zahl wegen Unterschriften Nichtberechtigter nicht erreicht wird
(§ 14 Abs 4 Sbg GdO, Umkehrschluss). Angenommen: 160 von 2.000, alle Unterzeichnenden waren berechtigt. -/
theorem frage_sbg_nachfrist :
    begehrenNachfristZuSetzen 160 2000 false = false ∧ begehrenNachfristZuSetzen 160 2000 true = true := by decide

open SbgGO.Volksrechte in
/-- **Frage:** Zählt meine Unterschrift für ein Bürgerbegehren in Salzburg vom 2. März 2026 noch, wenn die Liste am 3. September 2026 eingebracht wird?
**Antwort:** Nein, sie liegt dann länger als sechs Monate zurück (§ 14 Abs 3 Sbg GdO). -/
theorem frage_sbg_alte_unterschrift :
    unterschriftZaehlt ⟨2026, 3, 2⟩ ⟨2026, 9, 3⟩ = .nein := by decide +kernel

open SbgGO.Volksrechte in
/-- **Frage:** Kann man in Salzburg über eine Gemeindeabgabe abstimmen lassen?
**Antwort:** Nein (§ 16 Sbg GdO). Angenommen: Stichtag 1. Dezember 2026. -/
theorem frage_sbg_abgabe :
    gegenstandZulaessig true false false false false ⟨2026, 12, 1⟩ = some .nein := by decide +kernel

/-! ## Burgenland -/

open BgldGO.Volksrechte in
/-- **Frage:** Bei einer Volksabstimmung im Burgenland stimmen 39 % der Wahlberechtigten ab, fast alle mit Nein. Ist der
Gemeinderatsbeschluss damit unwirksam?
**Antwort:** Nein, unwirksam wird er erst ab 40 % Teilnahme (§ 54 Abs 3 Bgld GemO); sonst erlangt er Geltung (§ 61 Abs 2
Bgld Gemeindevolksrechtegesetz). Angenommen: 1.000 Wahlberechtigte, 390 gültige Stimmen, 380 Nein, Verfahren abgeschlossen. -/
theorem frage_bgld_quorum :
    beschlussNichtWirksam 390 1000 380 390 = .nein := by decide

open BgldGO.Volksrechte in
/-- **Frage:** Ich habe am 1. September 2026 mit meiner Initiative (10 %) im Burgenland Auskunft vom Bürgermeister verlangt. Darf er sich
sechs Wochen Zeit lassen?
**Antwort:** Nein, seit September 2025 sind es vier Wochen (§ 53 Abs 4 Bgld GemO). Angenommen: keine
Geheimhaltungsgründe. -/
theorem frage_bgld_auskunft :
    auskunftRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 10, 13⟩ false = some .nein ∧
    auskunftRechtzeitig ⟨2026, 9, 1⟩ ⟨2026, 9, 29⟩ false = some .ja := by decide +kernel

/-! ## Tirol -/

open TirGO.Volksrechte in
/-- **Frage:** In Tirol haben 100 von 600 Stimmberechtigten den Antrag auf eine Volksbefragung unterschrieben. Muss die
Befragung stattfinden?
**Antwort:** Ja, ein Sechstel genügt (§ 61 Abs 2 lit a TGO). Angenommen: Der Gegenstand ist zulässig; Stichtag 1. Dezember
2026. -/
theorem frage_tir_sechstel :
    befragungDurchzufuehren 100 600 0 15 false ⟨2026, 12, 1⟩ = some .ja := by decide +kernel

open TirGO.Volksrechte in
/-- **Frage:** In meinem Kuvert zu einer Volksbefragung in Tirol liegen ein Zettel mit Ja und einer mit Nein. Zählt einer davon?
**Antwort:** Nein, dann sind alle ungültig (§ 65 Abs 2 TGO). -/
theorem frage_tir_kuvert : kuvertStimme [.ja, .nein] = none := by decide

end AustrianLawLean.Fragen.GemeindeVolksrechte
