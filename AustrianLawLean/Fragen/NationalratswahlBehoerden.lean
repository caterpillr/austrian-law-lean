import AustrianLawLean.NRWO.Beisitzer
import AustrianLawLean.NRWO.Beschluesse
import AustrianLawLean.NRWO.Vorbereitung
import AustrianLawLean.NRWO.Wahlhandlung
import AustrianLawLean.NRWO.Wiederholung

/-!
# Fragen: Nationalratswahl, Wahlbehörden, Auszählung und Wiederholung

Alltagsfragen an die Module zu den Wahlbehörden, zur Auszählung und zur Wiederholungswahl nach der Nationalrats-Wahlordnung 1992
in Österreich. Die Antworten gelten im Modell (siehe Dateikopf der Module) für die heutige Fassung. Keine Rechtsauskunft.
Siehe README.
-/

namespace AustrianLawLean.Fragen.NationalratswahlBehoerden

open NRWO.Beisitzer in
open NRWO.Wahlbehoerden in
/-- **Frage:** Wie werden Sie in Österreich Beisitzer in einer Wahlbehörde bei der Nationalratswahl? **Antwort:** Eine Partei,
    die bei der Wahl antreten will, schlägt Sie vor. Sie müssen das Wahlrecht zum Nationalrat haben. Der Vorschlag muss bis zum
    zehnten Tag nach dem Stichtag eingebracht sein. Wohnen Sie mit Hauptwohnsitz in der Gemeinde, in der die Behörde ihren
    Sitz hat, müssen Sie das Ehrenamt annehmen, wenn Sie wahlberechtigt sind. -/
theorem nrw_frage_beisitzer (s : Nat) :
    vorschlagbar true = true ∧ vorschlagbar false = false ∧ vorschlagRechtzeitig true s (s + 10) = some true ∧
    vorschlagRechtzeitig true s (s + 11) = some false ∧ annahmepflicht true true = some true :=
  ⟨rfl, rfl, (vorschlagsfrist_grenze s).1, (vorschlagsfrist_grenze s).2.1, rfl⟩

open NRWO.Beschluesse in
/-- **Frage:** Bekommen Sie in Österreich Geld, wenn Sie bei der Nationalratswahl in einer Wahlbehörde sitzen? **Antwort:**
    Ja, wenn Sie Ihre Tätigkeit am Wahltag, am ersten oder am vierten Tag danach in vollem Umfang ausüben. In einem Wahllokal
    sind es 33, 66 oder 100 Euro, je nachdem, ob es bis drei Stunden, bis sechs Stunden oder länger geöffnet ist. Die Beträge
    ändern sich mit dem Verbraucherpreisindex, wenn dieser um mehr als zehn Prozent gegenüber Jänner 2024 steigt oder fällt.
    Über Grund und Höhe können Sie bis drei Monate nach dem Wahltag einen Feststellungsantrag stellen. -/
theorem nrw_frage_entschaedigung (w : Nat) (h : BPraesWG.Briefwahl.inkrafttreten ≤ w) :
    entschaedigung w (.oertlich 180) 0 true = some 3300 ∧ entschaedigung w (.oertlich 360) 0 true = some 6600 ∧
    entschaedigung w (.oertlich 361) 0 true = some 10000 ∧ entschaedigung w (.oertlich 600) 2 true = none :=
  have g := nrwo_entschaedigung_grenzen w h
  ⟨g.1, g.2.1, g.2.2.1, g.2.2.2.2.2⟩

open NRWO.Wahlhandlung in
/-- **Frage:** Darf vor dem Wahllokal am Wahltag einer Nationalratswahl in Österreich geworben werden? **Antwort:** Nicht in
    der Verbotszone und nicht im Gebäude des Wahllokals. Dort sind am Wahltag jede Wahlwerbung, jede Ansammlung und das
    Tragen von Waffen verboten, ausgenommen Dienstwaffen von Sicherheitsorganen im Dienst. Wie weit die Zone reicht, bestimmt
    die Gemeindewahlbehörde, in Wien der Magistrat. Außerhalb der Zone regelt diese Bestimmung nichts. -/
theorem nrw_frage_verbotszone :
    verboten true true false .wahlwerbung = some true ∧ verboten true true false .ansammlung = some true ∧
    verboten true true true .waffeTragen = some false ∧ verboten true false false .wahlwerbung = none := by decide

open NRWO.Auszaehlung in
/-- **Frage:** Ab wann werden bei der Nationalratswahl in Österreich die Briefwahlstimmen ausgezählt? **Antwort:** Die
    Bezirkswahlbehörde beginnt am Tag nach der Wahl um 9 Uhr. Vorher darf sie nicht beginnen. -/
theorem nrw_frage_briefwahl (w : Nat) :
    briefwahlAuszaehlbar w w (23 * 60) = false ∧ briefwahlAuszaehlbar w (w + 1) (9 * 60 - 1) = false ∧
    briefwahlAuszaehlbar w (w + 1) (9 * 60) = true :=
  have g := auszaehlung_tag_danach_grenzen w
  ⟨g.1, g.2.1, g.2.2.1⟩

open NRWO.Auszaehlung in
/-- **Frage:** Dürfen Sie bei der Nationalratswahl in Österreich nach Wahlschluss im Wahllokal bleiben und beim Zählen
    zusehen? **Antwort:** Nein, nicht als gewöhnlicher Wähler. Bleiben dürfen Mitglieder der Wahlbehörde, Hilfskräfte,
    Vertrauenspersonen, Wahlzeugen und akkreditierte Personen. -/
theorem nrw_frage_zusehen :
    darfBleiben .waehler = false ∧ darfBleiben .wahlzeuge = true ∧ darfBleiben .vertrauensperson = true := by decide

open NRWO.Auszaehlung in
/-- **Frage:** Wann dürfen die Ergebnisse der Gemeinden bei der Nationalratswahl in Österreich veröffentlicht werden?
    **Antwort:** Am Wahltag nicht vor 17 Uhr. -/
theorem nrw_frage_veroeffentlichung (w : Nat) :
    veroeffentlichungZulaessig w w (17 * 60 - 1) = some false ∧ veroeffentlichungZulaessig w w (17 * 60) = some true :=
  ⟨(veroeffentlichung_grenze w).1, (veroeffentlichung_grenze w).2.1⟩

open NRWO.Wiederholung in
/-- **Frage:** Eine Nationalratswahl in Österreich wird wiederholt, und Sie sind erst seit der ersten Wahl 16 geworden. Dürfen
    Sie mitwählen? **Antwort:** Nein, wenn die alten Wählerverzeichnisse verwendet werden. Wahlberechtigt sind dann nur die,
    die schon im abgeschlossenen Verzeichnis der ersten Wahl standen. Sind neue Verzeichnisse zu erstellen, gilt diese Regel
    nicht. -/
theorem nrw_frage_wiederholung :
    wahlberechtigtWiederholung false false true = some false ∧ wahlberechtigtWiederholung false true false = some true ∧
    wahlberechtigtWiederholung true false true = none :=
  nrwo_keine_nachzuegler

open NRWO.Vorbereitung in
/-- **Frage:** Können Sie bei der Gemeinde nachfragen, ob in Österreich für Sie eine Wahlkarte ausgestellt wurde?
    **Antwort:** Ja, bis zum 29. Tag nach dem Wahltag, wenn Sie im Wählerverzeichnis stehen. Sie fragen mündlich oder
    schriftlich und müssen Ihre Identität glaubhaft machen. -/
theorem nrw_frage_wahlkarten_auskunft (w : Nat) :
    wahlkartenAuskunft w (w + 29) true true = some true ∧ wahlkartenAuskunft w (w + 30) true true = none :=
  have g := nrwo_wahlkarten_auskunft w
  ⟨g.1, g.2.1⟩

end AustrianLawLean.Fragen.NationalratswahlBehoerden
