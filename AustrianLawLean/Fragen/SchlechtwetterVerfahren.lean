import AustrianLawLean.BSchEG.Beitragspflicht
import AustrianLawLean.BSchEG.Entsendung

/-!
# Fragen: Schlechtwetterentschädigung bei Fassadenbetrieben, Rückerstattung, Versicherung und Entsendung

Beispielfragen an `BSchEG/Geltung.lean`, `BSchEG/Rueckerstattung.lean`, `BSchEG/Beitragspflicht.lean` und `BSchEG/Entsendung.lean`.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.SchlechtwetterVerfahren

open Grundlagen (Datum)
open AustrianLawLean.BSchEG

/-- **Frage:** Unser Metallbaubetrieb hat eine Gewerbeberechtigung Metalltechnik und montiert im Dezember 2026 Fassadenelemente aus
    Holz. Gilt für diese Arbeit die Schlechtwetterentschädigung?
    **Antwort:** Ja. Betriebe mit Gewerbeberechtigung Metalltechnik sind zwar ausgenommen (§ 1 Abs 6 Satz 1 BSchEG).
    Für das Montieren von Holzelementen gilt das Gesetz aber wieder (§ 1 Abs 7). Das setzt voraus, dass Sie keine auftragsbezogene
    Ergänzungsarbeit an einer hinterlüfteten Fassade machen. -/
theorem frage_holz : Geltung.arbeitErfasst ⟨2026, 12, 9⟩ true false .sonstige .holzelemente = some .ja := by decide

/-- **Frage:** Ein Betrieb mit Gewerbeberechtigung Metalltechnik errichtet eine hinterlüftete Fassade mit Natursteinplatten von genau 2 cm Stärke und 0,5 m² Fläche. Gilt die Entschädigung?
    **Antwort:** Offen. Ein Betrieb mit Gewerbeberechtigung Metalltechnik ist grundsätzlich ausgenommen. Bei
    Naturstein gilt das Gesetz wieder, wenn die Platten mehr als 2 cm stark sind (§ 1 Abs 7 BSchEG). Die Gesetzesmaterialien lassen
    Messabweichungen bis 0,1 cm zu und messen ohne Trägerplatte und Kleber. Bei genau 2 cm kommt es deshalb auf die Messung an. -/
theorem frage_stein_zwei_cm : Geltung.arbeitErfasst ⟨2026, 12, 9⟩ true false .sonstige (.fassadeStein 200 5000) = some .offen := by decide

/-- **Frage:** Ein Dachdeckerbetrieb ohne Metalltechnik ergänzt im Auftrag eine bestehende hinterlüftete Fassade. Bekommen seine
    Arbeiter dafür Schlechtwetterentschädigung nach dem Gesetz?
    **Antwort:** Offen. Das Gesetz nimmt auftragsbezogene Ergänzungsarbeiten an solchen Fassaden aus und nennt dabei keine
    Betriebe (§ 1 Abs 6 Satz 3 BSchEG). Die Gesetzesmaterialien sprechen aber klar dafür, dass nur Metalltechnikbetriebe gemeint
    sind. Dann bekommen Ihre Arbeiter die Entschädigung. -/
theorem frage_ergaenzung : Geltung.arbeitErfasst ⟨2026, 12, 9⟩ false true .dachdecker .sonstige = some .offen := by decide

/-- **Frage:** Die Kasse verlangt Einsicht in unsere Schichtbücher und wir verweigern sie. Bekommen wir die Entschädigung trotzdem
    ersetzt?
    **Antwort:** Nein. Wer der Kasse Einsicht und Auskunft verweigert, verliert den Anspruch auf Rückerstattung (§ 10 Abs 3
    Satz 2 BSchEG). Angenommen ist: Der Antrag betrifft Dezember 2026 und Sie haben selbst ausgezahlt. -/
theorem frage_einsicht_schlechtwetter :
    Rueckerstattung.antragPruefen ⟨2026, 12, 31⟩ { Rueckerstattung.musterAntrag with einsichtVerweigert := true } =
      some .anspruchVerloren := by decide

/-- **Frage:** Die Kasse hat uns 1 000 Euro erstattet und stellt dann fest, dass Angaben für 200 Euro nicht stimmen. Kann sie mehr
    als diese 200 Euro zurückfordern?
    **Antwort:** Offen. Das Gesetz spricht von „der bereits erstatteten Beträge“ (§ 11 Abs 1 BSchEG) und sagt nicht, wie
    viel. Die Gerichte haben das zu einer früheren Fassung auf den unrichtigen Teil beschränkt, der sich aus den Unterlagen errechnen
    lässt (VwGH 95/08/0007). Fehlen die Unterlagen, kann die Kasse nach dieser Entscheidung alles zurückfordern. -/
theorem frage_rueckforderung :
    Rueckerstattung.rueckforderung ⟨2026, 12, 31⟩ Rueckerstattung.musterNachpruefung = some ⟨20000, 100000⟩ ∧
    Rueckerstattung.rueckforderungRechtssatz Rueckerstattung.musterNachpruefung = some 20000 := by decide

/-- **Frage:** Mein Kollektivvertrag gibt mir für die ausgefallenen Stunden 120 Euro, das Gesetz 96 Euro. Bekomme ich beides, also
    216 Euro?
    **Antwort:** Nein. Was Sie aus dem Kollektivvertrag bekommen, wird auf den Anspruch nach dem Gesetz angerechnet
    (§ 5 Abs 3 Satz 1 BSchEG). Sie bekommen also 120 Euro, nicht 216 Euro. -/
theorem frage_kollektivvertrag : Rueckerstattung.gesamtAnspruch 9600 12000 = 12000 := by decide

/-- **Frage:** Wir sind ein Spenglerbetrieb nach § 40 Abs 52 BUAG und haben den Antrag am 1. Oktober 2026 gestellt. Ist für Zeiten
    im Jahr 2027 noch der Schlechtwetterbeitrag zu zahlen?
    **Antwort:** Nein. Ihr Betrieb gehört ab 2027 nicht mehr zur Bauarbeiter-Urlaubs- und Abfertigungskasse, wenn Sie
    die Voraussetzungen des § 40 Abs 52 BUAG erfüllen. Dann entfällt auch der Schlechtwetterbeitrag (§ 19 Abs 19 BSchEG). -/
theorem frage_spengler :
    Beitragspflicht.beitragspflichtig ⟨2027, 1, 9⟩
      { Beitragspflicht.musterFall with
        beschaeftigung := .betrieb .spengler,
        metalltechnik := some .sonstige,
        nach40Abs52 := .ja,
        buag := Rueckerstattung.buagGiltNoch .ja (some ⟨2026, 10, 1⟩) 2027 } = some .nein := by decide

/-- **Frage:** Ich habe wegen Regens weniger verdient. Muss ich für die Krankenversicherung trotzdem den Beitrag vom vollen Lohn
    selbst bezahlen?
    **Antwort:** Nein. Versichert sind Sie in der Krankenversicherung weiter mit dem vollen Lohn (§ 7 Abs 1 BSchEG).
    Den Beitrag für den fehlenden Teil zahlt aber Ihr Arbeitgeber allein (§ 7 Abs 2). Bei 1 000 Euro vollem Lohn und 880 Euro
    Verdienst zahlen Sie Ihren Anteil nur von 880 Euro. -/
theorem frage_krankenversicherung :
    Beitragspflicht.kvDienstnehmer 387 Beitragspflicht.musterEntgelt = 387 * 88000 := by decide

/-- **Frage:** Ein Arbeitgeber mit Sitz im Ausland entsendet mich ohne gewöhnlichen Arbeitsort in Österreich für genau ein Jahr
    (1. Jänner bis 31. Dezember 2026). Gelten die Sonderbestimmungen über die Schlechtwetterentschädigung?
    **Antwort:** Nein. Die Sonderbestimmungen gelten erst, wenn die Entsendung länger als zwölf Monate dauert (§ 12a
    Abs 1 BSchEG). Angenommen ist, dass Sie niemanden ersetzen. -/
theorem frage_ein_jahr :
    Entsendung.abschnittGilt ⟨2026, 12, 1⟩ { Entsendung.musterFall with ende := ⟨2026, 12, 31⟩ } = some .nein := by decide

/-- **Frage:** Ich ersetze einen Kollegen, der seit 1. Jänner 2026 entsandt war, und bin selbst seit 1. Oktober 2026 da, bis März
    2027. Gelten die Sonderbestimmungen im Jänner 2027?
    **Antwort:** Ja. Die Zeit Ihres Vorgängers zählt mit (§ 12a Abs 1 Satz 3 BSchEG), zusammen sind es 15 Monate.
    Angenommen ist: Zwischen Ihnen liegt keine Lücke, der Arbeitgeber hat keine begründete Mitteilung vorgelegt, und Sie haben keinen
    gewöhnlichen Arbeitsort in Österreich. Mit einer solchen Mitteilung wären erst 18 Monate genug. -/
theorem frage_abloese :
    Entsendung.abschnittGilt ⟨2027, 1, 1⟩ { Entsendung.musterFall with beginn := ⟨2026, 10, 1⟩ } = some .ja := by decide

/-- **Frage:** Bei einer langfristigen Entsendung zahlt der Arbeitgeber für den Regentag 59 vH des Lohns. Reicht das?
    **Antwort:** Nein. Bei einer langfristigen Entsendung sind mindestens 60 vH des Lohns zu zahlen (§ 12b BSchEG). Angenommen
    ist, dass Ihre Entsendung nach dem 31. März 2021 begonnen hat. -/
theorem frage_59_vh : Entsendung.mindestens ⟨2026, 1, 1⟩ 10000 5900 = some false := by decide

end AustrianLawLean.Fragen.SchlechtwetterVerfahren
