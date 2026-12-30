import AustrianLawLean.TirBSFG.Befugnis
import AustrianLawLean.TirBSFG.Fortbildung
import AustrianLawLean.TirBSFG.Befugnisse
import AustrianLawLean.TirBSFG.Strafen

/-!
# Fragen: Tiroler Bergsportführergesetz

Beispielfragen an die Module unter `AustrianLawLean.TirBSFG`. Fassung und Lesarten: siehe Dateikopf
des Moduls. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.TirBSFG

open AustrianLawLean.TirBSFG.Befugnis
open AustrianLawLean.TirBSFG.Fortbildung
open AustrianLawLean.TirBSFG.Befugnisse
open AustrianLawLean.TirBSFG.Strafen

/-! ## Bergsportführer in Tirol -/

/-- **Frage:** Sie sind 17 Jahre alt. Können Sie in Tirol die Befugnis als Berg- und Schiführer bekommen (Antrag am 1. Juni 2026)?
**Antwort:** Nein. Sie müssen volljährig sein (§ 4 Abs 1 Tiroler Bergsportführergesetz). -/
theorem frage_17_jaehrig : verleihung { musterAntrag with geburtstag := ⟨2009, 3, 1⟩, antragstag := ⟨2026, 6, 1⟩ } = .ausgeschlossen := by
  decide

/-- **Frage:** Sie wurden wegen Betrugs verurteilt, die Verurteilung ist nicht getilgt und die Auskunft darüber nicht beschränkt. Dürfen Sie in Tirol Bergsportführer werden?
**Antwort:** Nein. Nach einer solchen Verurteilung gelten Sie nicht als verlässlich (§ 4 Abs 2 Tiroler Bergsportführergesetz). Eine
Nachsicht sieht das Gesetz nach dem Verwaltungsgerichtshof nicht vor. -/
theorem frage_betrug_ungetilgt :
    verleihung { musterAntrag with verurteilungen := [⟨.gegenFremdesVermoegen, false, false⟩] } = .ausgeschlossen := by
  decide

/-- **Frage:** Ihre Berg- und Schiführerprüfung in Tirol liegt vier Jahre und einen Tag zurück. Brauchen Sie für den Antrag eine
Fortbildungsbestätigung?
**Antwort:** Ja. Verlangt ist eine Fortbildung innerhalb der letzten vier Jahre (§ 4 Abs 4 Tiroler Bergsportführergesetz). Bei einer
EU-Anerkennung Ihrer Qualifikation gilt Besonderes. -/
theorem frage_fortbildung_nach_vier_jahren : fortbildungNoetig ⟨2022, 5, 31⟩ ⟨2026, 6, 1⟩ false = true := by
  decide

/-- **Frage:** Dürfen Sie in Tirol ohne Befugnis gegen Entgelt Schitouren führen, wenn keine Ausnahme für Schischulen, alpine Vereine
oder Gäste aus anderen Ländern greift?
**Antwort:** Nein. Solche Führungen dürfen nur Befugte anbieten (§ 2 Abs 1 Tiroler Bergsportführergesetz). -/
theorem frage_ohne_befugnis : ausuebung .gilt false ⟨false, false, false, false, .nein⟩ = .ausgeschlossen := by
  decide

/-- **Frage:** Sie sind in Tirol Berg- und Schiführer, 66 Jahre alt. Müssen Sie dafür noch zur Fortbildung?
**Antwort:** Nein. Nach dem 65. Geburtstag besteht keine Pflicht mehr. Wer dann nicht mehr teilnimmt, darf aber nur noch
eingeschränkt tätig sein (§ 13 Abs 4 Tiroler Bergsportführergesetz). Sind Sie auch Schluchtenführer, müssen Sie als solcher weiter
teilnehmen (§ 25 Abs 2). -/
theorem frage_66_jaehrig_fortbildung : pflicht .bergUndSchifuehrer ⟨1960, 1, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2020, 1, 1⟩) .nein = .befreit := by
  decide

/-- **Frage:** Sie sind in Tirol Schluchtenführer, 66 Jahre alt. Entfällt die Fortbildungspflicht wegen Ihres Alters?
**Antwort:** Nein. Für Schluchtenführer nennt das Gesetz keine Altersgrenze; Sie müssen weiter alle vier Jahre teilnehmen
(§ 25 Abs 2 Tiroler Bergsportführergesetz). -/
theorem frage_schlucht_66 : pflicht .schluchtenfuehrer ⟨1960, 1, 1⟩ ⟨2026, 3, 1⟩ (some ⟨2020, 1, 1⟩) .nein = .versaeumt := by
  decide

/-- **Frage:** Sie sind in Tirol nur Bergwanderführer, nicht auch Berg- und Schiführer. Sie führen im Winter eine Gruppe über einen Gletscher abseits der geöffneten
Winterwanderwege. Ist das von Ihrer Befugnis gedeckt?
**Antwort:** Nein. Auf Gletschern nennt das Gesetz im Winter nur vom Wegehalter geöffnete Winterwanderwege
(§ 15 Abs 1 Tiroler Bergsportführergesetz). -/
theorem frage_winter_gletscher : bergwandern ⟨2027, 1, 15⟩ .winter (.gletscher false) .ja = .nichtErfasst := by
  decide

/-- **Frage:** Sie begleiten in Tirol gegen Entgelt Personen an einer künstlichen Kletterwand mit Sicherungsautomaten. Brauchen
Sie dafür die Befugnis als Sportkletterlehrer?
**Antwort:** Nein. Für das Führen und Begleiten an solchen Wänden mit automatischer Sicherung ist keine Befugnis nötig; das
Unterweisen ist davon nicht erfasst (§ 25a Abs 5 Tiroler Bergsportführergesetz). -/
theorem frage_sicherungsautomat : befugnisNachAbs5Noetig ⟨2027, 1, 1⟩ .fuehrenBegleiten (.kuenstlicheKletterwand true) = some false := by
  decide

/-- **Frage:** Sie bieten in Tirol ohne Befugnis geführte Schitouren gegen Entgelt an, haben aber noch keine durchgeführt. Kann
Sie das eine Verwaltungsstrafe kosten?
**Antwort:** Ja. Schon das Anbieten ist wie das Ausüben zu behandeln; die Geldstrafe beträgt bis zu 3 000 Euro, wenn keine
Ausnahme greift (§ 37 Abs 1 lit a und Abs 2 Tiroler Bergsportführergesetz). -/
theorem frage_nur_angeboten : tatbestandA ⟨2026, 3, 1⟩ .ausgeschlossen true false true = .erfuellt := by
  decide

/-- **Frage:** Sie sind Mitglied im Tiroler Bergsportführerverband; Ihre Pflichtverletzung liegt vier Jahre zurück. Kann noch
eine Disziplinarstrafe verhängt werden?
**Antwort:** Nein. Mehr als drei Jahre nach der Tat darf keine Disziplinarstrafe mehr verhängt werden (§ 35 Abs 9 Tiroler
Bergsportführergesetz). -/
theorem frage_disziplin_verjaehrt : disziplinarZulaessig ⟨2023, 1, 1⟩ ⟨2027, 1, 1⟩ true true true .ausschluss = some false := by
  decide

end AustrianLawLean.Fragen.TirBSFG
