import AustrianLawLean.SbgGSG.Anlagen
import AustrianLawLean.SbgGSG.Gemeinschaft

/-!
# Fragen: Güter- und Seilwege in Salzburg (Entschädigung, Beitrag, Zahlung, Strafe)

Beispielfragen an das Modul zum Salzburger Güter- und Seilwegegesetz 1970 (§§ 2, 3, 6, 13, 16, 22). Die Antworten gelten im Modell und für die
angegebenen Tage (Stand der Texte: 30. Dezember 2026). Für Tage vor dem 1. Dezember 2014 gibt das Modell
meist `offen`; Ausnahmen (ältere Fristen und Strafrahmen) stehen in den Modulen. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SbgGSG

open AustrianLawLean.Grundlagen
open AustrianLawLean.SbgGSG.Bringungsrecht
open AustrianLawLean.SbgGSG.Anlagen
open AustrianLawLean.SbgGSG.Gemeinschaft

/-- **Frage:** In Salzburg wurde am 3. Mai 2016 einem Nachbarn rechtskräftig das Recht eingeräumt, einen bestehenden Weg über Ihr Grundstück zu benützen (ohne Recht, eine Anlage zu bauen).
    Können Sie am 6. Mai 2019 noch eine Entschädigung dafür geltend machen?
    **Antwort:** Nein. Der Anspruch ist innerhalb von drei Jahren geltend zu machen, und diese Zeit endete am Freitag, dem 3. Mai 2019;
    am 2. Mai 2019 wäre es noch rechtzeitig gewesen (§ 2 Abs 10 Salzburger Güter- und Seilwegegesetz). -/
theorem frage_slbg_entschaedigung :
    entschaedigungsfrist .nein .nein ⟨2016, 5, 3⟩ ⟨2016, 5, 3⟩ ⟨2019, 5, 2⟩ = .ja ∧
    entschaedigungsfrist .nein .nein ⟨2016, 5, 3⟩ ⟨2016, 5, 3⟩ ⟨2019, 5, 6⟩ = .nein := by
  decide +kernel

/-- **Frage:** Die Bringungsgemeinschaft in Salzburg verlangt von Ihnen einen Beitrag. Sie erhalten die Rechnung am 1. Juni 2026.
    Bis wann können Sie zahlen oder Einspruch erheben?
    **Antwort:** Bis Montag, den 15. Juni 2026, wenn die Rechnung am 1. Juni bei Ihnen eingelangt ist; der Einspruch muss schriftlich beim Obmann einlangen, und ohne Einspruch wird
    der Betrag dann fällig (§ 16 Abs 2 Salzburger Güter- und Seilwegegesetz). -/
theorem frage_slbg_einspruch :
    zweiWochenFrist ⟨2026, 6, 1⟩ ⟨2026, 6, 15⟩ = .ja ∧
    zweiWochenFrist ⟨2026, 6, 1⟩ ⟨2026, 6, 16⟩ = .nein ∧
    faelligkeit ⟨2026, 6, 1⟩ .nein = some (.am (⟨2026, 6, 15⟩ : Datum).toTag) := by
  decide +kernel

/-- **Frage:** Sie haben in Salzburg am 1. Mai 2026 zum letzten Mal eine Bringungsanlage entgegen einem Bescheid der Agrarbehörde benützt. Wie
    hoch kann die Strafe sein?
    **Antwort:** Bis zu 3.000 Euro Geldstrafe, und wenn sie nicht eingebracht werden kann, bis zu einer Woche Ersatzfreiheitsstrafe
    (§ 22 Abs 1 Salzburger Güter- und Seilwegegesetz). Das gilt, wenn Sie daran schuld sind. Setzt die Behörde binnen eines Jahres nach dem
    Ende der Benützung keine Verfolgungshandlung gegen Sie, darf sie nicht mehr strafen (§ 31 VStG). Ist die Tat auch gerichtlich strafbar,
    entscheiden stattdessen die Gerichte. -/
theorem frage_slbg_strafe :
    strafrahmen .anlage .ja .nein ⟨2026, 5, 1⟩ = .verwaltungsuebertretung 300000 7 ∧
    strafrahmen .anlage .ja .ja ⟨2026, 5, 1⟩ = .gerichtlichZuAhnden ∧
    verjaehrung ⟨2026, 5, 1⟩ [(Datum.toTag ⟨2027, 4, 30⟩)] 0 (Datum.toTag ⟨2027, 6, 1⟩) = some .nichtVerjaehrt ∧
    verjaehrung ⟨2026, 5, 1⟩ [(Datum.toTag ⟨2027, 5, 4⟩)] 0 (Datum.toTag ⟨2027, 6, 1⟩) = some .verfolgungsverjaehrt := by
  decide +kernel

/-- **Frage:** Sie beantragen im Juni 2026 in Salzburg ein Bringungsrecht. Ihr Weg zu Ihrer Wiese soll über den Lagerplatz eines
    Gewerbebetriebs führen, und der Inhaber stimmt nicht zu. Muss Ihnen die Behörde trotzdem ein Bringungsrecht einräumen?
    **Antwort:** Nein. Über einen Werks- oder Lagerplatz einer gewerblichen Betriebsanlage darf das Recht nur mit Zustimmung des Inhabers
    eingeräumt werden (§ 2 Abs 5 Salzburger Güter- und Seilwegegesetz). -/
theorem frage_slbg_lagerplatz :
    einraeumungPflicht ⟨2026, 6, 1⟩ .ja .ja (werksplatzHindertNicht .ja .nein) .ja keineBewilligungNoetig = .nein := by
  decide

/-- **Frage:** Zwei Nachbarn in Salzburg, jeder mit eigenem Grundstück, bekommen gemeinsam das Recht, einen Weg zu bauen. Entsteht dadurch eine Bringungsgemeinschaft?
    **Antwort:** Nein. Dafür müssen Grundstücke von mindestens drei verschiedenen Eigentümern begünstigt sein (§ 13 Abs 1 Salzburger
    Güter- und Seilwegegesetz). -/
theorem frage_slbg_gemeinschaft :
    bildetGemeinschaft ⟨2026, 6, 1⟩ .ja .ja 2 2 = some .nein ∧ bildetGemeinschaft ⟨2026, 6, 1⟩ .ja .ja 3 3 = some .ja := by
  decide

/-- **Frage:** An Ihre Wiese in Salzburg grenzt ein Güterweg, für den ein Bringungsrecht besteht, und beim Schneeräumen muss der Schnee auf
    Ihrer Wiese abgelegt werden. Müssen Sie das ohne Geld hinnehmen?
    **Antwort:** Ja, wenn das Gelände keine Gefahr von Rutschungen oder Muren erwarten lässt. Ist eine solche Gefahr zu erwarten, verlangt
    diese Vorschrift das nicht von Ihnen (§ 6 Abs 2 Salzburger Güter- und Seilwegegesetz). -/
theorem frage_slbg_schnee :
    duldungSchnee ⟨2026, 6, 1⟩ .ja .ja .nein = .ja ∧ duldungSchnee ⟨2026, 6, 1⟩ .ja .ja .ja = .nein := by
  decide

/-- **Frage:** Sie führen in Salzburg auf Ihrem Grundstück ein Wirtshaus, das ein Seilweg mit Personenbeförderung erschließt. Dürfen Sie
    Ihre Wirtshausgäste, die selbst keinen Grund am Weg nutzen, kostenlos mitfahren lassen?
    **Antwort:** Nein, nicht allein deshalb, weil sie bei Ihnen einkehren: Gäste eines Gast- oder Schankbetriebs sind von den freien
    Fahrten für Besucher ausgenommen. Anders kann es sein, wenn die Beförderung im öffentlichen Interesse liegt (§ 3 Abs 5 Salzburger
    Güter- und Seilwegegesetz). -/
theorem frage_slbg_gast :
    befoerderungUnentgeltlich ⟨2026, 6, 1⟩ .nein .ja .ja .nein = .nein ∧
    befoerderungUnentgeltlich ⟨2026, 6, 1⟩ .nein .ja .ja .ja = .ja := by
  decide

end AustrianLawLean.Fragen.SbgGSG
