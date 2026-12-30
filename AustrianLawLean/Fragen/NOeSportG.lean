import AustrianLawLean.NOeSportG.Befugnisse
import AustrianLawLean.NOeSportG.Fortbetrieb
import AustrianLawLean.NOeSportG.Anerkennung
import AustrianLawLean.NOeSportG.Berufsausweis

/-!
# Fragen: NÖ Sportgesetz (Schischulen, Bergführer, Helmpflicht, Fortbetrieb, Anerkennung)

Beispielfragen an die Module unter `AustrianLawLean.NOeSportG`. Fassung und Lesarten: siehe Dateikopf des Moduls.
Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.NOeSportG

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.NOeSportG.Befugnisse
open AustrianLawLean.NOeSportG.Fortbetrieb
open AustrianLawLean.NOeSportG.Anerkennung
open AustrianLawLean.NOeSportG.Berufsausweis

/-- **Frage:** Sie sind 22 Jahre alt und möchten in Niederösterreich eine Schischule betreiben. Alle anderen Voraussetzungen sind erfüllt.
Bekommen Sie die Bewilligung am 1. Juni 2026?
**Antwort:** Nein. Die Schischule braucht eine Person, die das 24. Lebensjahr vollendet hat (§ 15 Abs 2 Z 3 NÖ Sportgesetz). -/
theorem frage_schischule_22 :
    bewilligung (musterBewerber ⟨2004, 1, 1⟩) ⟨2026, 6, 1⟩ = .nein := by
  decide

/-- **Frage:** Sie sind 20 Jahre alt und möchten in Niederösterreich als Bergführer arbeiten. Alle anderen Voraussetzungen sind erfüllt.
Dürfen Sie die Befugnis bekommen?
**Antwort:** Ja. Für Bergführer nennt § 28 Abs 1 NÖ Sportgesetz kein Mindestalter. Das gilt für den Wortlaut dieser Fassung. -/
theorem frage_bergfuehrer_20 :
    bergfuehrer (musterBewerber ⟨2006, 1, 15⟩) ⟨2026, 6, 1⟩ = .ja := by
  decide

/-- **Frage:** Ihr Kind ist 14 Jahre alt und fährt im Winter in Niederösterreich auf einer Schipiste. Müssen Sie dafür sorgen, dass es einen Helm trägt?
**Antwort:** Ja. Erziehungsberechtigte und Begleitpersonen müssen sicherstellen, dass Minderjährige bis zum vollendeten 15. Lebensjahr
einen Helm tragen (§ 26b NÖ Sportgesetz). Ob die Pflicht am Geburtstag selbst endet, ist eine Lesart (siehe Modul). -/
theorem frage_helm_14 : helmWinter ⟨2012, 6, 14⟩ ⟨2026, 6, 14⟩ true = some true := by
  decide

/-- **Frage:** Ihr Vater hatte eine Schischule in Niederösterreich und ist am 3. März 2026 gestorben. Sie sind sein Kind und erbberechtigt.
Ist Ihre Anzeige am 4. Mai 2026 bei der Bezirksverwaltungsbehörde noch rechtzeitig, um die Schischule weiterzuführen?
**Antwort:** Ja, die Anzeige ist rechtzeitig: Sie haben zwei Monate, und weil der 3. Mai 2026 ein Sonntag ist, reicht der Montag. Erfüllen
Sie die persönlichen Voraussetzungen nicht selbst (etwa weil Sie noch nicht 24 sind), nennen Sie in der Anzeige einen Stellvertreter, der
sie erfüllt (§ 20 Abs 2 NÖ Sportgesetz). Sonst muss die Behörde die Bewilligung entziehen (§ 21 Abs 2). -/
theorem frage_fortbetrieb_anzeige :
    fortbetriebsberechtigt .kindOderWahlkind true = true ∧
      fortbetriebsanzeigeRechtzeitig ⟨2026, 3, 3⟩ ⟨2026, 5, 4⟩ = ja ∧
      persoenlich (musterBewerber ⟨2005, 1, 1⟩) ⟨2026, 5, 4⟩ = nein ∧
      stellvertreterNoetig [nein] = some ja ∧ entziehungsgrund ja ja nein = ja := by
  decide

/-- **Frage:** Sie waren mit dem Inhaber einer Schischule in Niederösterreich nicht verheiratet und nicht verpartnert, aber sein
Lebensgefährte. Er ist gestorben. Dürfen Sie die Schischule aus eigenem Recht weiterführen?
**Antwort:** Nein. Genannt sind die Verlassenschaft, der erbberechtigte Ehegatte oder eingetragene Partner und die erbberechtigten
Kinder und Wahlkinder (§ 20 Abs 1 NÖ Sportgesetz). -/
theorem frage_fortbetrieb_lebensgefaehrte : fortbetriebsberechtigt .andere true = false := by
  decide

/-- **Frage:** Der Geschäftsführer der Gesellschaft, die Ihre Schischule in Niederösterreich betreibt, geht am 15. Juni 2026. Haben Sie bis 1. Dezember 2026 Zeit, einen
neuen zu bestellen?
**Antwort:** Ja. Wer zwischen Mai und Oktober ausscheidet, muss bis 1. Dezember ersetzt werden, und für Juni gilt das eindeutig (§ 20
Abs 4 NÖ Sportgesetz). -/
theorem frage_geschaeftsfuehrer_sommer :
    ohneGeschaeftsfuehrer ⟨2026, 6, 15⟩ ⟨2026, 12, 1⟩ false = ja := by
  decide

/-- **Frage:** Sie möchten in Ihrer Schischule in Niederösterreich wegen einer längeren Krankheit einen Vertreter arbeiten lassen. Er ist
23 Jahre alt. Geht das?
**Antwort:** Nein. Der Vertreter muss dieselben persönlichen Voraussetzungen erfüllen wie ein Inhaber, darunter das vollendete 24.
Lebensjahr (§ 19 NÖ Sportgesetz). -/
theorem frage_vertreter_23 :
    vertretungZulaessig ja (musterBewerber ⟨2003, 1, 1⟩) ⟨2026, 1, 1⟩ = nein := by
  decide

/-- **Frage:** Sie sind in einem anderen EU-Staat als Bergführer niedergelassen, der Beruf ist dort nicht geregelt, und Sie haben in den
letzten zehn Jahren 18 Monate dort gearbeitet. Dürfen Sie gelegentlich in Niederösterreich führen, ohne eine niederösterreichische Befugnis?
**Antwort:** Das ist offen. Nach dem niederösterreichischen Gesetz nein: Ohne Reglementierung braucht es zwei Jahre Tätigkeit in den
letzten zehn Jahren (§ 28 Abs 4 NÖ Sportgesetz). Die EU-Richtlinie verlangt aber nur ein Jahr. Fragen Sie vorher bei der
Bezirksverwaltungsbehörde. -/
theorem frage_bergfuehrer_auswaerts :
    bergfuehrerAuswaerts ⟨2026, 7, 1⟩ true false false ja 18 = some offen ∧
    bergfuehrerAuswaerts ⟨2026, 7, 1⟩ true false false ja 11 = some nein := by
  decide

/-- **Frage:** Sie haben in Niederösterreich am 2. März 2026 die Anerkennung Ihrer ausländischen Schilehrerausbildung beantragt. Muss die
Behörde bis 3. Juli 2026 entschieden haben?
**Antwort:** Ja. Sie hat ohne unnötigen Aufschub, spätestens aber nach vier Monaten zu entscheiden, also bis 2. Juli (§ 30a Abs 5 NÖ
Sportgesetz). -/
theorem frage_anerkennung_frist : entscheidungsfristOffen ⟨2026, 3, 2⟩ ⟨2026, 7, 3⟩ = nein := by
  decide

/-- **Frage:** Sie bekommen in Niederösterreich nach der Anerkennung Ihrer Ausbildung eine Prüfung vorgeschrieben, obwohl Ihre
Berufserfahrung, die eine zuständige Stelle formell anerkannt hat, den Unterschied ganz ausgleicht. Darf die Behörde das?
**Antwort:** Nein. Sie muss prüfen, ob die erworbenen Kenntnisse den Unterschied ausgleichen, und dabei verhältnismäßig vorgehen (§ 30a
Abs 8 NÖ Sportgesetz). -/
theorem frage_noesportg_ausgleich : massnahmeZulaessig ja ja .voll = nein := by
  decide

/-- **Frage:** Ihr Antrag auf den Europäischen Berufsausweis als Bergführer ist über die Behörde Ihres Herkunftsstaates am 1. Juni 2026 bei
der niederösterreichischen Landesregierung eingelangt. Der gemeinsame Ausbildungsrahmen passt, die Unterlagen sind vollständig, und bis
2. Juli 2026 ist nichts geschehen. Gilt der Ausweis als ausgestellt?
**Antwort:** Ja, wenn die Frist nicht verlängert wurde. Die Behörde hatte einen Monat Zeit (§ 30f Abs 6 und 7 NÖ Sportgesetz). -/
theorem frage_ausweis_fiktion :
    fiktion .abs3 ⟨2026, 6, 1⟩ ⟨2026, 7, 2⟩ keine none ja = ja := by
  decide

/-- **Frage:** Ihr 10-jähriges Kind fährt in Niederösterreich auf einem Waldweg ohne öffentlichen Verkehr Rad. Müssen Sie dafür sorgen,
dass es einen Helm trägt?
**Antwort:** Ja. Das gilt außerhalb von Hausgärten auf Flächen, die keine Straßen mit öffentlichem Verkehr sind, für Kinder unter 15,
auch wenn sie nur mitgenommen werden (§ 26c NÖ Sportgesetz). -/
theorem frage_noesportg_helm_rad : helmRad ⟨2016, 3, 1⟩ ⟨2026, 6, 1⟩ true true false = some true := by
  decide

/-- **Frage:** Ihre Befugnis als Bergführer in Niederösterreich beruht auf Ihrer Haftpflichtversicherung, die inzwischen ausgelaufen ist.
Muss die Behörde die Befugnis entziehen?
**Antwort:** Ja. Fällt eine Voraussetzung für die Verleihung nachträglich weg, ist die Befugnis zu entziehen (§ 30 Abs 2 NÖ
Sportgesetz). -/
theorem frage_noesportg_bergfuehrer_entzug : bergfuehrerEntzug ⟨2026, 6, 1⟩ ja nein = ja := by
  decide

end AustrianLawLean.Fragen.NOeSportG
