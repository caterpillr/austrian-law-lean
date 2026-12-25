import AustrianLawLean.EuWO.Wahlbehoerden
import AustrianLawLean.EuWO.Stimmabgabe

/-!
# Fragen: Europawahl, Wahltag

Beispielfragen an die Module zu den Wahlbehörden, zur Wahlhandlung und zur Stimmabgabe nach der Europawahlordnung.
Die Antworten gelten im Modell (siehe Dateikopf der Module) für die Fassung ab 1. Jänner 2024; das Datum der
nächsten Wahl ist hier nur ein Beispiel. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.EuropawahlWahltag

open AustrianLawLean.Grundlagen.Wertung

open EuWO.Wahlhandlung in
/-- **Frage:** Bei der Europawahl stehen Sie am Wahltag mit Flugzetteln Ihrer Partei in der Verbotszone rund um das
    Wahllokal. Dürfen Sie sie verteilen?
    **Antwort:** Nein. In der Verbotszone ist am Wahltag jede Wahlwerbung verboten. Die Strafe reicht bis 218 Euro. -/
theorem frage_verbotszone :
    verbotenNachP45 (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 6 10) true .wahlwerbung false =
      some true ∧
    strafrahmen (AVG.Fristen.tagNr 2029 6 10) .verbotszone false = some ⟨21800, 14⟩ := by decide

open EuWO.Wahlhandlung in
/-- **Frage:** Sie wollen bei der Europawahl ohne Wahlkarte wählen und haben weder Ausweis noch eine andere Bescheinigung,
    aber die Mehrheit der Wahlbehörde kennt Sie persönlich. Dürfen Sie wählen?
    **Antwort:** Ja, wenn niemand Einspruch erhebt. Bei einem Einspruch muss die Wahlbehörde entscheiden. -/
theorem frage_ohne_ausweis :
    zulassung (AVG.Fristen.tagNr 2029 6 10) false false true false = some .ja ∧
    zulassung (AVG.Fristen.tagNr 2029 6 10) false false true true = some .offen := by decide

open EuWO.Stimmabgabe in
/-- **Frage:** Sie kommen bei der Europawahl mit Wahlkarte, aber ohne Ausweis ins Wahllokal, wo man Sie kennt. Dürfen Sie
    wählen?
    **Antwort:** Offen. Das Gesetz verlangt neben der Wahlkarte eine Urkunde. Es sagt nicht, ob es hier genügt, dass man Sie
    persönlich kennt. -/
theorem frage_wahlkarte_ohne_ausweis :
    wahlkartenZulassung (AVG.Fristen.tagNr 2029 6 10) true false true = some .offen ∧
    wahlkartenZulassung (AVG.Fristen.tagNr 2029 6 10) true true false = some .ja ∧
    wahlkartenZulassung (AVG.Fristen.tagNr 2029 6 10) true false false = some .nein := by decide

open EuWO.Stimmabgabe in
/-- **Frage:** Sie haben sich bei der Europawahl im Wahllokal auf dem Stimmzettel verschrieben. Bekommen Sie einen neuen?
    **Antwort:** Ja, wenn Sie einen verlangen. Die Ausgabe wird im Abstimmungsverzeichnis festgehalten. -/
theorem frage_neuer_stimmzettel :
    ausgabe (AVG.Fristen.tagNr 2029 6 10) false true true = some ⟨true, .ja⟩ ∧
    ausgabe (AVG.Fristen.tagNr 2029 6 10) false true false = some ⟨false, .nein⟩ := by decide

open EuWO.Wahlhandlung in
/-- **Frage:** Ihre Partei mit veröffentlichtem Wahlvorschlag will Sie zehn Tage vor der Europawahl schriftlich bei der
    Bezirkswahlbehörde als Wahlzeugen melden, wo bisher eine Person gemeldet ist. Geht das noch, wenn Sie wahlberechtigt
    sind?
    **Antwort:** Ja, der zehnte Tag vor der Wahl ist der letzte mögliche. Sind dort schon zwei Wahlzeugen Ihrer Partei
    gemeldet, geht es nicht. -/
theorem frage_wahlzeuge :
    zeugeNamhaft (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 5 31) 1 true true = some .zulaessig ∧
    zeugeNamhaft (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 6 1) 1 true true = some .verspaetet ∧
    zeugeNamhaft (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 5 31) 2 true true = some .zuVieleZeugen := by
  decide

open EuWO.Wahlbehoerden in
/-- **Frage:** Sie sitzen bei der Europawahl acht Stunden lang in einer Sprengelwahlbehörde. Beträgt Ihre Entschädigung am
    Wahltag sicher 100 Euro?
    **Antwort:** Offen. Das Gesetz nennt 100 Euro. Dieser Betrag wird angepasst, wenn die Preise seit Jänner 2024 um mehr
    als 10 % gestiegen oder gefallen sind. -/
theorem frage_wahl_entschaedigung :
    entschaedigung (AVG.Fristen.tagNr 2029 6 10) (.oertlich 480) 0 true = some 10000 ∧
    angepasst 10000 1000 1100 = some 10000 ∧ angepasst 10000 1000 1101 = some 11010 ∧
    angepasst 10000 1000 899 = some 8990 := by decide

open EuWO.Wahlbehoerden in
/-- **Frage:** Ihre Bezirkswahlbehörde hat bei der Europawahl neun bestellte Beisitzer, anwesend sind der Vorsitzende und
    vier davon. Kann sie beschließen?
    **Antwort:** Nein. Nötig ist mindestens die Hälfte der bestellten Beisitzer, also fünf. -/
theorem frage_beschlussfaehig :
    beschlussfaehig (AVG.Fristen.tagNr 2029 6 10) .uebrige true 9 4 = some false ∧
    beschlussfaehig (AVG.Fristen.tagNr 2029 6 10) .uebrige true 9 5 = some true := by decide

open EuWO.Wahlhandlung in
/-- **Frage:** Sie organisieren in Ihrer Gemeinde die Europawahl. Darf die Wahlzeit erst um 18 Uhr enden?
    **Antwort:** Nein. Sie darf nicht später als 17 Uhr enden. -/
theorem frage_wahlzeit :
    wahlzeitEndeZulaessig (AVG.Fristen.tagNr 2029 6 10) (18 * 60) = some false ∧
    wahlzeitEndeZulaessig (AVG.Fristen.tagNr 2029 6 10) (17 * 60) = some true := by decide

end AustrianLawLean.Fragen.EuropawahlWahltag
