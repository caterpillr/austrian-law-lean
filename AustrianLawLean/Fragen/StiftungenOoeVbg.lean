import AustrianLawLean.OoeSFG.Fristen
import AustrianLawLean.VbgSFG.Fristen

/-!
# Fragen: Stiftungen in Oberösterreich und Vorarlberg

Beispielfragen zu `OoeSFG/Fristen.lean` (Oö. Stiftungs- und Fondsgesetz) und `VbgSFG/Fristen.lean` (Stiftungs- und Fondsgesetz Vorarlberg).
Die Antworten gelten im Modell; die Zählweise und die Verschiebung auf einen Werktag sind dort als Annahmen genannt. Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StiftungenOoeVbg

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- **Frage:** Ich bin in Oberösterreich am 15. März 2027 zum Stiftungskurator bestellt worden. Kann ich die Stiftungssatzung noch am 15. September 2027 vorlegen?
    **Antwort:** Ja. In Oberösterreich hat der Kurator sechs Monate Zeit (§ 6 Abs 4 Z 3 Oö. Stiftungs- und Fondsgesetz). Am 16. September 2027 ist es zu spät. -/
theorem frage_ooe_kurator :
    AustrianLawLean.OoeSFG.Fristen.rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 15⟩ = .ja ∧
    AustrianLawLean.OoeSFG.Fristen.rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 9, 16⟩ = .nein := by
  decide +kernel

/-- **Frage:** In Oberösterreich wurde ein Stiftungskommissär bestellt, weil die Stiftungsorgane fehlen. Muss er einen Vorschlag für die neuen Organe innerhalb von acht Wochen machen?
    **Antwort:** Ja, nach § 14 Abs 2 des Oö. Stiftungs- und Fondsgesetzes für den Fall des § 14 Abs 1 Z 1. Nach einer Bestellung am 1. März 2027 endet die Frist am 26. April 2027, am 27. April ist es zu spät.
    Bei pflichtwidrigem Verhalten der Organe (§ 14 Abs 1 Z 2) setzt das Gesetz keine solche Frist.
    Der 26. April 2027 ist ein Montag und kein Feiertag, deshalb stellt sich die Frage der Verschiebung hier nicht. -/
theorem frage_ooe_kommissaer :
    AustrianLawLean.OoeSFG.Fristen.rechtzeitig (.kommissaerVorschlag true) ⟨2027, 3, 1⟩ ⟨2027, 4, 26⟩ = .ja ∧
    AustrianLawLean.OoeSFG.Fristen.rechtzeitig (.kommissaerVorschlag true) ⟨2027, 3, 1⟩ ⟨2027, 4, 27⟩ = .nein := by
  decide +kernel

/-- **Frage:** Die Erträge meiner Stiftung in Oberösterreich reichen nicht mehr, das Vermögen reicht noch etwa 15 Jahre. Muss die Behörde sie in einen
    Stiftungsfonds umwandeln?
    **Antwort:** Offen. Das Gesetz verlangt, dass der Zweck noch „mindestens 15 bis 20 Jahre“ erfüllt werden kann, und sagt nicht, welche Zahl gilt
    (§ 17 Abs 1 Oö. Stiftungs- und Fondsgesetz). Bei 20 Jahren muss umgewandelt werden, bei 14 Jahren nicht, jeweils wenn der Stifterwille nichts anderes will. -/
theorem frage_ooe_umwandlung :
    AustrianLawLean.OoeSFG.Fristen.umwandlungPflicht false .nein 15 = .offen ∧
    AustrianLawLean.OoeSFG.Fristen.umwandlungPflicht false .nein 20 = .ja ∧
    AustrianLawLean.OoeSFG.Fristen.umwandlungPflicht false .nein 14 = .nein ∧
    AustrianLawLean.OoeSFG.Fristen.umwandlungPflicht true .nein 20 = .nein ∧
    AustrianLawLean.OoeSFG.Fristen.umwandlungPflicht false .ja 20 = .nein := by
  decide +kernel

/-- **Frage:** Ich bin in Vorarlberg am 15. März 2027 zum Stiftungskurator bestellt worden. Ist eine Vorlage der Stiftungssatzung am 15. Juni 2027 noch rechtzeitig?
    **Antwort:** Ja. In Vorarlberg hat der Kurator drei Monate (§ 8 Abs 2 lit b Stiftungs- und Fondsgesetz). Am 16. Juni 2027 wäre es zu spät, in Oberösterreich
    (sechs Monate) noch nicht. -/
theorem frage_vbg_kurator :
    AustrianLawLean.VbgSFG.Fristen.rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 15⟩ = .ja ∧
    AustrianLawLean.VbgSFG.Fristen.rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 16⟩ = .nein ∧
    AustrianLawLean.OoeSFG.Fristen.rechtzeitig .kuratorSatzung ⟨2027, 3, 15⟩ ⟨2027, 6, 16⟩ = .ja := by
  decide +kernel

/-- **Frage:** Meine Stiftung in Vorarlberg legt den Rechnungsabschluss für 2027 am 30. Juni 2028 vor. Reicht das?
    **Antwort:** Ja, die Unterlagen sind bis 30. Juni fällig (§ 11 Abs 2 Stiftungs- und Fondsgesetz). Am 1. Juli 2028 wäre es zu spät. -/
theorem frage_vbg_abschluss :
    AustrianLawLean.VbgSFG.Fristen.abschlussRechtzeitig 2027 ⟨2028, 6, 30⟩ = .ja ∧
    AustrianLawLean.VbgSFG.Fristen.abschlussRechtzeitig 2027 ⟨2028, 7, 1⟩ = .nein := by
  decide +kernel

/-- **Frage:** Eine Stiftung in Vorarlberg hat bei der Errichtung 49.999 Euro Vermögen. Kann die Behörde sie genehmigen?
    **Antwort:** Nein, nicht nach § 5 Abs 1 lit c: Das Vermögen muss „mindestens 50.000 Euro“ betragen. Bei genau 50.000 Euro ist diese Voraussetzung erfüllt;
    ob das Vermögen zur dauernden Erfüllung hinreicht, ist eine eigene Frage. -/
theorem frage_vbg_vermoegen :
    AustrianLawLean.VbgSFG.Fristen.vermoegenGrenze (some 4999900) = .nein ∧
    AustrianLawLean.VbgSFG.Fristen.vermoegenGrenze (some 5000000) = .ja := by
  decide +kernel

end AustrianLawLean.Fragen.StiftungenOoeVbg
