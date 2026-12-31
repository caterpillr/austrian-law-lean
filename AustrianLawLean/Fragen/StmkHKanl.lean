import AustrianLawLean.StmkHKanlG.Begriffe
import AustrianLawLean.StmkHKanlG.Ueberpruefung
import AustrianLawLean.StmkHKanlVO.Ueberpruefung

/-!
# Fragen: Heizungs- und Klimaanlagen in der Steiermark (StHKanlG 2021, StHKanlVO 2021)

Beispielfragen an die Module `StmkHKanlG.Begriffe`, `StmkHKanlG.Ueberpruefung` und `StmkHKanlVO.Ueberpruefung`. Die Antworten
gelten in der Fassung in Kraft am 31. Dezember 2026 und für Tage ab 8. Oktober 2021 (Gesetz) bzw. 16. Oktober 2021 (Verordnung).
Mehr zu den Lesarten steht in den Köpfen der Module. Die Antworten zur Überprüfung setzen voraus, dass keine Ausnahme nach § 10
Abs 3 StHKanlVO 2021 greift (etwa Raumheizgerät, Ausfallreserve oder höchstens 250 Stunden unter 1 MW, isolierte Lage, keine
zumutbare Messöffnung bei bestehender Anlage) und die Anlage in den Anwendungsbereich fällt (§ 1 Abs 2 und 3 StHKanlG 2021).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.Fragen.StmkHKanl

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.StmkHKanlG.Begriffe
open AustrianLawLean.StmkHKanlG.Ueberpruefung (inspektionspflicht verlaengerung mangelfristHoechstWochen erstpruefungRechtzeitig)
open AustrianLawLean.StmkHKanlVO.Ueberpruefung (Anlage Intervall einfach inspektionsIntervall)

/-- **Frage:** Muss ich meinen Gaskessel mit 20 kW in der Steiermark alle zwei Jahre prüfen lassen?
    **Antwort:** Nein. Die einfache Überprüfung ist für Gasfeuerungen unter 26 kW alle drei Jahre fällig (§ 11 Abs 1 Z 1
    StHKanlVO 2021). Die engere Regel für Gas geht der allgemeinen Regel für Feuerungen unter 50 kW (Z 2) vor; das ist eine Auslegung. Das gilt nicht für ausgenommene Anlagen, etwa Raumheizgeräte
    oder Ausfallreserven unter 1 MW (§ 10 Abs 3 StHKanlVO 2021). -/
theorem frage_gaskessel_drei_jahre :
    einfach ⟨2026, 1, 1⟩ .feuerung true 20 300 .fossilOderStandardisiert = some .dreiJahre := by
  decide

/-- **Frage:** Mein Holzpelletkessel in der Steiermark hat 40 kW. Muss ich ihn jedes Jahr prüfen lassen?
    **Antwort:** Nein. Bei einer Feuerung unter 50 kW mit standardisiertem Brennstoff ist die einfache Überprüfung alle zwei Jahre
    fällig (§ 11 Abs 1 Z 2 StHKanlVO 2021). Mit Stroh oder anderen nicht standardisierten biogenen Brennstoffen wäre es jährlich
    (Z 3). Das gilt nicht für ausgenommene Anlagen, etwa Raumheizgeräte
    oder Ausfallreserven unter 1 MW (§ 10 Abs 3 StHKanlVO 2021). -/
theorem frage_pelletkessel_zwei_jahre :
    einfach ⟨2026, 1, 1⟩ .feuerung false 40 300 .fossilOderStandardisiert = some .zweiJahre ∧
      einfach ⟨2026, 1, 1⟩ .feuerung false 40 300 .nichtStandardisiertBiogen = some .jaehrlich := by
  decide

/-- **Frage:** Meine Heizung in der Steiermark hat 80 kW Nennwärmeleistung, und ich habe keinen Bescheid über eine Ausnahme. Muss ich eine
Inspektion machen lassen, und wie oft? Die Anlage dient der Gebäudeheizung.
    **Antwort:** Ja. Heizungsanlagen zur Gebäudeheizung mit mehr als 70 kW sind der regelmäßigen Inspektion zu unterziehen (§ 24
    Abs 1 StHKanlG 2021). Sie ist alle fünf Jahre fällig (§ 13 Abs 1 StHKanlVO 2021). Eine Ausnahme gibt es nur mit Bescheid
    (§ 24 Abs 5). -/
theorem frage_inspektion_fuenf_jahre :
    inspektionspflicht ⟨2026, 1, 1⟩ true 80 false = .ja ∧
      inspektionsIntervall ⟨2026, 1, 1⟩ 80 = some .fuenfJahre := by
  decide

/-- **Frage:** In der Steiermark ergibt die Nachkontrolle an meinem Kessel unter 1 MW, dass Emissionsgrenzwerte und Abgasverluste
nicht durch Wartung oder Reparatur, sondern nur durch Erneuerung eingehalten werden können. Darf ich dafür mehr als zwei Jahre
Zeit haben?
    **Antwort:** Ja, wenn die Emissionsgrenzwerte um höchstens 100 % und die Abgasverluste um höchstens 20 % überschritten sind;
    dann höchstens fünf Jahre (§ 23 Abs 3 StHKanlG 2021). Sonst höchstens zwei Jahre. Vor der Nachkontrolle setzt die
    prüfberechtigte Person im Prüfprotokoll eine Frist von höchstens acht Wochen, außer bei Gefahr im Verzug (§ 23 Abs 1; bei
    mittelgroßen Anlagen mit verfehlten Grenzwerten gilt eine eigene Regel). Ob auch die fünf Jahre die Erneuerung
    voraussetzen, sagt der Wortlaut nicht klar. Sind die Mängel nach der Frist nicht behoben, verständigt die prüfberechtigte Person
    die Behörde; diese trägt die Behebung auf und legt bei fruchtlosem Ablauf die Anlage still (§ 23 Abs 4 und 5). -/
theorem frage_mangelfrist_fuenf_jahre :
    verlaengerung 500 true 80 10 = .fuenfJahre ∧
      verlaengerung 500 true 150 10 = .zweiJahre ∧
      verlaengerung 500 false 80 10 = .keine ∧
      mangelfristHoechstWochen false false = some 8 := by
  decide

/-- **Frage:** Ihr neuer Heizkessel für Gas, Öl oder Holz in der Steiermark ging am 1. März 2027 in Betrieb. Bis wann muss die erste Überprüfung sein?
    **Antwort:** Bis 29. März 2027, vier Wochen nach der Inbetriebnahme (§ 20 Abs 1 StHKanlG 2021). Am 30. März ist nicht sicher,
    ob Sie noch rechtzeitig sind, ab dem 31. März ist es zu spät. Fehlt die Überprüfung, erinnert Sie die Überwachungsstelle
    schriftlich. Legen Sie ihr den Nachweis nicht binnen acht Wochen vor, ordnet die Behörde die Überprüfung auf Ihre Kosten an
    (§ 31 Abs 2). Vereinbaren Sie den Termin gleich mit einer prüfberechtigten Person. -/
theorem frage_erstpruefung_frist :
    erstpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 29⟩ = .ja ∧
      erstpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 30⟩ = .offen ∧
      erstpruefungRechtzeitig ⟨2027, 3, 1⟩ ⟨2027, 3, 31⟩ = .nein := by
  decide +kernel

end AustrianLawLean.Fragen.StmkHKanl
