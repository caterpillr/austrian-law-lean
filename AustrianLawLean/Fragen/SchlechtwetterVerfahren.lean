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
    **Antwort:** Ja. Betriebe mit Gewerbeberechtigung Metalltechnik sind ausgenommen (§ 1 Abs 6 Satz 1 BSchEG), aber Abs 7 holt das
    Montieren von Holzelementen zurück. Annahme: keine auftragsbezogene Ergänzungsarbeit an einer hinterlüfteten Fassade. -/
theorem frage_holz : Geltung.arbeitErfasst ⟨2026, 12, 9⟩ true false .sonstige .holzelemente = some .ja := by decide

/-- **Frage:** Ein Betrieb mit Gewerbeberechtigung Metalltechnik errichtet eine hinterlüftete Fassade mit Natursteinplatten von genau 2 cm Stärke und 0,5 m² Fläche. Gilt die Entschädigung?
    **Antwort:** Nein, im Modell für diese Arbeit. Abs 7 verlangt bei Naturstein eine Materialstärke, die 2 cm überschreitet. -/
theorem frage_stein_zwei_cm : Geltung.arbeitErfasst ⟨2026, 12, 9⟩ true false .sonstige (.fassadeStein 200 5000) = some .nein := by decide

/-- **Frage:** Ein Dachdeckerbetrieb ohne Metalltechnik ergänzt im Auftrag eine bestehende hinterlüftete Fassade. Bekommen seine
    Arbeiter dafür Schlechtwetterentschädigung nach dem Gesetz?
    **Antwort:** Nein. Bei auftragsbezogenen Ergänzungsarbeiten an vorgehängten hinterlüfteten Fassaden ist das Gesetz nicht
    anzuwenden (§ 1 Abs 6 Satz 3), auch bei BUAG-Betrieben. Annahme: Es ist eine solche Ergänzungsarbeit. -/
theorem frage_ergaenzung : Geltung.arbeitErfasst ⟨2026, 12, 9⟩ false true .dachdecker .sonstige = some .nein := by decide

/-- **Frage:** Die Kasse verlangt Einsicht in unsere Schichtbücher und wir verweigern sie. Bekommen wir die Entschädigung trotzdem
    ersetzt?
    **Antwort:** Nein. Wer der Pflicht zur Einsicht und Auskunft nicht nachkommt, verliert den Anspruch auf Rückerstattung (§ 10
    Abs 3 Satz 2). Annahme: Abrechnungszeitraum Dezember 2026, selbst ausgezahlt. -/
theorem frage_einsicht :
    Rueckerstattung.antragPruefen ⟨2026, 12, 31⟩ { Rueckerstattung.musterAntrag with einsichtVerweigert := true } =
      some .anspruchVerloren := by decide

/-- **Frage:** Die Kasse hat uns 1 000 Euro erstattet und stellt dann fest, dass Angaben für 200 Euro nicht stimmen. Kann sie mehr
    als diese 200 Euro zurückfordern?
    **Antwort:** Offen. Der Wortlaut spricht von Rückforderung „der bereits erstatteten Beträge“ (§ 11 Abs 1) und nennt den Umfang
    nicht. Die Rechtsprechung zur früheren Fassung beschränkt auf den errechenbaren unrichtigen Teil (95/08/0007). -/
theorem frage_rueckforderung :
    Rueckerstattung.rueckforderung ⟨2026, 12, 31⟩ Rueckerstattung.musterNachpruefung = some ⟨20000, 100000⟩ ∧
    Rueckerstattung.rueckforderungRechtssatz Rueckerstattung.musterNachpruefung = 20000 := by decide

/-- **Frage:** Mein Kollektivvertrag gibt mir für die ausgefallenen Stunden 120 Euro, das Gesetz 96 Euro. Bekomme ich beides, also
    216 Euro?
    **Antwort:** Nein. Der Anspruch aus dem Kollektivvertrag wird angerechnet (§ 5 Abs 3 Satz 1), es bleiben 120 Euro. Annahme
    (Lesart): Anrechnen heißt, dass der höhere Betrag gebührt. -/
theorem frage_kollektivvertrag : Rueckerstattung.gesamtAnspruch 9600 12000 = 12000 := by decide

/-- **Frage:** Wir sind ein Spenglerbetrieb nach § 40 Abs 52 BUAG und haben den Antrag am 1. Oktober 2026 gestellt. Ist für Zeiten
    im Jahr 2027 noch der Schlechtwetterbeitrag zu zahlen?
    **Antwort:** Nein. Die Einbeziehung endet mit dem Zuschlagszeitraum Dezember 2026, und ohne BUAG entfallen Rückerstattung und
    Beitragspflicht (§ 19 Abs 19 BSchEG). Annahme: Die Voraussetzungen des § 40 Abs 52 BUAG sind erfüllt. -/
theorem frage_spengler :
    Beitragspflicht.beitragspflichtig ⟨2027, 1, 9⟩
      { Beitragspflicht.musterFall with
        beschaeftigung := .betrieb .spengler,
        metalltechnik := some .sonstige,
        nach40Abs52 := .ja,
        buag := Rueckerstattung.buagGiltNoch .ja (some ⟨2026, 10, 1⟩) 2027 } = some .nein := by decide

/-- **Frage:** Ich habe wegen Regens weniger verdient. Muss ich für die Krankenversicherung trotzdem den Beitrag vom vollen Lohn
    selbst bezahlen?
    **Antwort:** Nein. Versichert ist man in der Krankenversicherung mit dem vollen Entgelt, den Beitrag auf den Differenzbetrag trägt
    aber der Arbeitgeber allein (§ 7 Abs 1 und 2). Beispiel: voll 1 000 Euro, erzielt 880 Euro, eigener Anteil nur von 880 Euro. -/
theorem frage_krankenversicherung :
    Beitragspflicht.kvDienstnehmer 387 Beitragspflicht.musterEntgelt = 387 * 88000 := by decide

/-- **Frage:** Ein Arbeitgeber mit Sitz im Ausland entsendet mich ohne gewöhnlichen Arbeitsort in Österreich für genau ein Jahr
    (1. Jänner bis 31. Dezember 2026). Gelten die Sonderbestimmungen über die Schlechtwetterentschädigung?
    **Antwort:** Nein. Erst wenn die Entsendung zwölf Monate überschreitet (§ 12a Abs 1). Annahme: keine Ersetzung eines anderen. -/
theorem frage_ein_jahr :
    Entsendung.abschnittGilt ⟨2026, 12, 1⟩ { Entsendung.musterFall with ende := ⟨2026, 12, 31⟩ } = some .nein := by decide

/-- **Frage:** Ich ersetze einen Kollegen, der seit 1. Jänner 2026 entsandt war, und bin selbst seit 1. Oktober 2026 da, bis März
    2027. Gelten die Sonderbestimmungen im Jänner 2027?
    **Antwort:** Ja. Seine Entsendungsdauer zählt mit (§ 12a Abs 1 Satz 3). Annahme: Die Kette ist lückenlos. -/
theorem frage_abloese :
    Entsendung.abschnittGilt ⟨2027, 1, 1⟩ { Entsendung.musterFall with beginn := ⟨2026, 10, 1⟩ } = some .ja := by decide

/-- **Frage:** Bei einer langfristigen Entsendung zahlt der Arbeitgeber für den Regentag 59 vH des Lohns. Reicht das?
    **Antwort:** Nein. Mindestens 60 vH (§ 12b). Annahme: Die Entsendung hat nach dem 31. März 2021 begonnen und der Abschnitt gilt. -/
theorem frage_59_vh : Entsendung.mindestens ⟨2026, 1, 1⟩ 10000 5900 = some false := by decide

end AustrianLawLean.Fragen.SchlechtwetterVerfahren
