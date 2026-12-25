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
/-- **Frage:** Am Wahltag stehe ich mit Flugzetteln meiner Partei vor dem Wahllokal, innerhalb der Verbotszone. Darf
    ich sie verteilen?
    **Antwort:** Nein. In der Verbotszone ist am Wahltag jede Art der Wahlwerbung verboten; die Strafe reicht bis
    218 Euro (§ 45 EuWO). -/
theorem frage_verbotszone :
    verbotenNachP45 (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 6 10) true .wahlwerbung false =
      some true ∧
    strafrahmen (AVG.Fristen.tagNr 2029 6 10) .verbotszone false = some ⟨21800, 14⟩ := by decide

open EuWO.Wahlhandlung in
/-- **Frage:** Ich besitze weder einen Ausweis noch eine andere Bescheinigung meiner Identität, aber fast alle in der
    Wahlbehörde kennen mich. Darf ich bei der Europawahl trotzdem wählen?
    **Antwort:** Ja, wenn die Mehrheit der Mitglieder mich persönlich kennt und niemand Einspruch erhebt (§ 53 Abs 3
    EuWO; das gilt für Wähler ohne Wahlkarte). -/
theorem frage_ohne_ausweis :
    zulassung (AVG.Fristen.tagNr 2029 6 10) false false true false = some .ja := by decide

open EuWO.Stimmabgabe in
/-- **Frage:** Ich habe eine Wahlkarte, gehe damit ins Wahllokal und habe keinen Ausweis dabei, werde aber von den
    Leuten dort erkannt. Darf ich wählen?
    **Antwort:** Offen. § 56 Abs 1 EuWO verlangt neben der Wahlkarte eine Urkunde; ob die persönliche Bekanntheit wie
    in § 53 Abs 3 hilft, sagt der Text nicht. -/
theorem frage_wahlkarte_ohne_ausweis :
    wahlkartenZulassung (AVG.Fristen.tagNr 2029 6 10) true false true = some .offen := by decide

open EuWO.Stimmabgabe in
/-- **Frage:** Ich habe mich auf dem Stimmzettel verschrieben. Bekomme ich einen neuen?
    **Antwort:** Ja, auf Verlangen; die Ausgabe wird im Abstimmungsverzeichnis festgehalten (§ 54 Abs 4 und 5 EuWO). -/
theorem frage_neuer_stimmzettel :
    ausgabe (AVG.Fristen.tagNr 2029 6 10) false true true = some ⟨true, .ja⟩ := by decide

open EuWO.Wahlhandlung in
/-- **Frage:** Meine Partei will mich zehn Tage vor dem Wahltag als Wahlzeugin namhaft machen; ihr Wahlvorschlag ist
    veröffentlicht. Geht das noch?
    **Antwort:** Ja, der zehnte Tag vor dem Wahltag ist der letzte, sofern ich wahlberechtigt bin, der
    zustellungsbevollmächtigte Vertreter der Partei (oder eine bevollmächtigte Person) mich schriftlich bei der
    Bezirkswahlbehörde namhaft macht und für diese Behörde nicht schon zwei Wahlzeugen der Partei genannt sind
    (§ 47 Abs 1 EuWO). -/
theorem frage_wahlzeuge :
    zeugeNamhaft (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 5 31) 1 true true = some .zulaessig ∧
    zeugeNamhaft (AVG.Fristen.tagNr 2029 6 10) (AVG.Fristen.tagNr 2029 6 1) 1 true true = some .verspaetet := by
  decide

open EuWO.Wahlbehoerden in
/-- **Frage:** Ich sitze in der Sprengelwahlbehörde, und das Wahllokal ist acht Stunden offen. Wie hoch ist mein
    Entschädigungssatz?
    **Antwort:** Offen für den Betrag am Wahltag: Der Grundbetrag ist 100 Euro (§ 9 Abs 1 Z 3 EuWO), er wird aber ab
    2025 nach dem Verbraucherpreisindex angepasst, sobald dieser um mehr als 10 % von Jänner 2024 abweicht; kundgemachte
    Beträge sind nicht eingetragen. Unverändert bleibt er bei bis zu 10 %. -/
theorem frage_entschaedigung :
    entschaedigung (AVG.Fristen.tagNr 2029 6 10) (.oertlich 480) 0 true = some 10000 ∧
    angepasst 10000 1000 1100 = some 10000 ∧ angepasst 10000 1000 1101 = some 11010 := by decide

open EuWO.Wahlbehoerden in
/-- **Frage:** Die Bezirkswahlbehörde hat neun Beisitzer, anwesend sind der Vorsitzende und vier. Kann sie
    beschließen?
    **Antwort:** Nein. Nötig ist mindestens die Hälfte der bestellten Beisitzer, also fünf (§ 7 Abs 1 EuWO). -/
theorem frage_beschlussfaehig :
    beschlussfaehig (AVG.Fristen.tagNr 2029 6 10) .uebrige true 9 4 = some false := by decide

open EuWO.Wahlhandlung in
/-- **Frage:** Darf die Gemeinde die Wahllokale bis 18 Uhr offen halten?
    **Antwort:** Nein. Das Ende der Wahlzeit darf nicht später als auf 17 Uhr festgelegt werden (§ 39 Abs 2 EuWO). -/
theorem frage_wahlzeit :
    wahlzeitEndeZulaessig (AVG.Fristen.tagNr 2029 6 10) (18 * 60) = some false := by decide

end AustrianLawLean.Fragen.EuropawahlWahltag
