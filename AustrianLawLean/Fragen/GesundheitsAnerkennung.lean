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

/-- **Frage:** Sie wohnen nicht in Österreich und haben sich auch nirgends in Österreich beworben, haben aber im Ausland eine
    Sanitäterausbildung. Können Sie die Nostrifikation beantragen?
    **Antwort:** Nein (§ 20 Abs 1 SanG). Annahme: Antrag im Jänner 2027. -/
theorem frage_sanitaeter_antrag :
    AustrianLawLean.SanG.Nostrifikation.antragsberechtigt ⟨2027, 1, 4⟩ false false true = some false := by decide

/-- **Frage:** Sie sind nach dem Asylgesetz 2005 asylberechtigt und können wegen Ihrer Flucht keinen Reisepass vorlegen. Sie wollen
    Ihre Massageausbildung aus dem Ausland in Österreich nostrifizieren lassen. Ist Ihr Antrag deshalb unvollständig?
    **Antwort:** Das ist offen. Ausdrücklich entfällt der Reisepass nur bei Asyl nach dem Asylgesetz 1997 (§ 12 Abs 5 MMHmG). Können
    Sie Unterlagen wegen Ihrer Flucht nicht vorlegen, muss die Behörde Ihre Qualifikation aber auf andere Weise feststellen, zum
    Beispiel durch eine Prüfung oder ein Gutachten (§ 8 Anerkennungs- und Bewertungsgesetz). Ob das auch den Reisepass ersetzt, sagt
    der Text nicht. Nächster Schritt: Schreiben Sie dem Landeshauptmann, warum Sie keinen Reisepass vorlegen können. Annahme:
    Antrag im Jänner 2027, alle übrigen Nachweise vorgelegt. -/
theorem frage_masseur_reisepass :
    AustrianLawLean.MMHmG.Nostrifikation.unterlagenVollstaendig ⟨2027, 1, 4⟩ .asylberechtigt .ja .offen
      ⟨false, true, true, true, true⟩ .nein false false = some .offen := by
  decide

end AustrianLawLean.Fragen.GesundheitsAnerkennung
