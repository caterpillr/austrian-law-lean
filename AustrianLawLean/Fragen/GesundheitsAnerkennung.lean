import AustrianLawLean.MusThG.Anerkennung
import AustrianLawLean.SanG.Anerkennung
import AustrianLawLean.SanG.Nostrifikation
import AustrianLawLean.MMHmG.Anerkennung
import AustrianLawLean.MMHmG.Nostrifikation

/-!
# Fragen: Ausbildung aus dem Ausland in Musiktherapie, Rettungsdienst und Massage

Alltagsfragen dazu, wann eine ausländische Ausbildung in Österreich anerkannt oder nostrifiziert wird (MusThG, SanG,
MMHmG). Die Antworten gelten im Modell (siehe Dateiköpfe): ob eine Ausbildung gleichwertig ist, entscheidet die Behörde
und ist hier eine Eingabe. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.GesundheitsAnerkennung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.GesundheitsAnerkennung

/-- **Frage:** Sie haben Ihre Ausbildung zur Sanitäterin in einem anderen EU-Staat gemacht, und sie unterscheidet sich wesentlich von der
    österreichischen. Dürfen Sie wählen, ob Sie in Österreich einen Anpassungslehrgang machen oder eine Eignungsprüfung ablegen?
    **Antwort:** Ja. Die Wahl steht Ihnen zu (§ 18 Abs 5 SanG). Annahme: Antrag im Jänner 2027. -/
theorem frage_sanitaeter_wahl : AustrianLawLean.SanG.Anerkennung.wahlBeimAntragsteller ⟨2027, 1, 4⟩ = some true := by decide

/-- **Frage:** Sie haben außerhalb der EU eine Massageausbildung gemacht und ein Land der EU hat Ihnen erlaubt, dort als medizinischer
    Masseur zu arbeiten. Dieses Land bescheinigt Ihnen aber erst zwei Jahre Arbeit dort. Gilt Ihr Abschluss in Österreich wie einer aus der EU?
    **Antwort:** Nein. Es braucht drei Jahre Berufsausübung in diesem Staat (§ 10 Abs 2 MMHmG). Annahme: Antrag im Jänner 2027. -/
theorem frage_masseur_drittland :
    AustrianLawLean.MMHmG.Anerkennung.drittlanddiplom ⟨2027, 1, 4⟩ .ja 24 = some .nein := by decide

/-- **Frage:** Sie wollen in Österreich als Lehrkraft in der medizinischen Massage arbeiten und haben die Lehrberechtigung aus der EU,
    aber keine österreichische Berechtigung als Heilmasseur. Wird Ihre Lehrberechtigung anerkannt?
    **Antwort:** Nein. Voraussetzung ist eine Berufsberechtigung als Heilmasseur (§ 40 Abs 1 MMHmG). Annahme: Antrag im Jänner 2027. -/
theorem frage_lehraufgaben :
    AustrianLawLean.MMHmG.Anerkennung.ausgang .lehraufgaben ⟨2027, 1, 4⟩ false .nein = some none := by decide

/-- **Frage:** Ihre Massageausbildung aus dem Ausland wurde in Österreich nostrifiziert, aber mit Ergänzungsprüfungen, die Sie bestanden haben.
    Dürfen Sie schon als medizinischer Masseur arbeiten, bevor die bestandenen Prüfungen im Bescheid eingetragen sind?
    **Antwort:** Nein. Die Berechtigung entsteht erst mit der Eintragung (§ 13 Abs 3 MMHmG). Annahme: Antrag im Jänner 2027. -/
theorem frage_masseur_eintragung :
    AustrianLawLean.MMHmG.Nostrifikation.berechtigtNachBedingungen ⟨2027, 1, 4⟩ false = some .nein := by decide

/-- **Frage:** Sie haben Musiktherapie in einem anderen EU-Staat studiert und wollen Ihren Abschluss in Österreich anerkennen lassen. Er liegt auf dem höchsten Niveau (Niveau e nach Art 11 der Richtlinie). Dürfen Sie wählen, ob Sie fehlende Inhalte durch einen Anpassungslehrgang oder eine Eignungsprüfung nachholen?
    **Antwort:** Ja, wenn Ihnen überhaupt eine Ausgleichsmaßnahme vorgeschrieben wird: Dann haben Sie die Wahl (§ 14 Abs 1a MusThG).
    Annahme: Antrag im Jänner 2027, Niveau e. -/
theorem frage_musiktherapie_wahl :
    AustrianLawLean.MusThG.Anerkennung.wahlrecht ⟨2027, 1, 4⟩ .e = some .antragsteller := by decide

/-- **Frage:** Sie bitten in Österreich um Anerkennung Ihrer in einem anderen EU-Staat erworbenen Ausbildung als Sanitäter. Muss das Ministerium innerhalb eines Monats bestätigen, dass Ihre
    Unterlagen angekommen sind?
    **Antwort:** Ja (§ 18 Abs 10 SanG). Am 1. April 2027 läuft die Frist für Unterlagen vom 1. März noch, am 2. April nicht mehr. Für Fristen, die im Frühjahr
    2020 liefen, gilt eine eigene Unterbrechung; dort lässt das Modell die Antwort offen. -/
theorem frage_sanitaeter_bestaetigung :
    AustrianLawLean.SanG.Anerkennung.empfangsbestaetigungOffen ⟨2027, 3, 1⟩ ⟨2027, 4, 1⟩ = some .ja ∧
      AustrianLawLean.SanG.Anerkennung.empfangsbestaetigungOffen ⟨2027, 3, 1⟩ ⟨2027, 4, 2⟩ = some .nein ∧
      AustrianLawLean.SanG.Anerkennung.empfangsbestaetigungOffen ⟨2020, 3, 16⟩ ⟨2020, 5, 20⟩ = some .offen := by
  decide +kernel

/-- **Frage:** Sie wohnen nicht in Österreich und haben sich auch nirgends in Österreich beworben, haben aber im Ausland eine
    Sanitäterausbildung. Können Sie die Nostrifikation beantragen?
    **Antwort:** Nein (§ 20 Abs 1 SanG). Annahme: Antrag im Jänner 2027. -/
theorem frage_sanitaeter_antrag :
    AustrianLawLean.SanG.Nostrifikation.antragsberechtigt ⟨2027, 1, 4⟩ false false true = some false := by decide

/-- **Frage:** Ihnen wurde in Österreich Asyl nach dem Asylgesetz 1997 gewährt, und Sie haben keinen Reisepass. Fehlt Ihnen damit für die Nostrifikation einer
    Massageausbildung in Österreich ein Pflichtnachweis?
    **Antwort:** Nein, der Reisepass entfällt (§ 12 Abs 5 MMHmG). Für die übrigen Nachweise gelten eigene Regeln. Annahme: Antrag im
    Jänner 2027, Asyl gewährt, alle übrigen Nachweise vorgelegt. -/
theorem frage_masseur_reisepass :
    AustrianLawLean.MMHmG.Nostrifikation.unterlagenVollstaendig ⟨2027, 1, 4⟩ .ja ⟨false, true, true, true, true⟩ .nein false false =
      some .ja := by
  decide

end AustrianLawLean.Fragen.GesundheitsAnerkennung
