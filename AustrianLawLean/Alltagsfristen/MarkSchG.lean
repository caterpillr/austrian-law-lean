import AustrianLawLean.Alltagsfristen.Uebersicht
import AustrianLawLean.MarkSchG.Schutzdauer
import AustrianLawLean.MarkSchG.Widerspruch
import AustrianLawLean.MarkSchG.Verfahren
import AustrianLawLean.MarkSchG.Durchsetzung
import AustrianLawLean.MarkSchG.Herkunftsverfahren

/-!
# Fristen aus dem Markenschutzgesetz für die Übersicht (§§ 19, 29a, 37, 40, 55, 68a, 68b MSchG, § 24 PAG, §§ 139, 141, 154 PatG)

Die Zeilen der Fristen-Seite zur Nachfrist bei der Markenerneuerung und zur Widerspruchsfrist. Dauer und Grenzen kommen aus `MarkSchG.Schutzdauer.zahlung`. Ob das
Ende der Schutzdauer auf einen Werktag rückt, ist dort offen. Die Widerspruchsfrist kommt aus `MarkSchG.Widerspruch.widerspruchsfrist`,
die Fristen für Rekurs und Berufung aus `MarkSchG.Verfahren.rechtsmittelRechtzeitig`, die Einsprüche gegen Anträge zu Herkunftsangaben aus
`MarkSchG.Herkunftsverfahren`. Gegenschrift und Äußerung haben keine Zeile: Die Frist setzt
das Patentamt.

Keine Rechtsauskunft. Siehe README.
-/
-- Modultabelle: Übersichtsseite Fristen: Nachfrist von sechs Monaten zur Markenerneuerung (§ 24 PAG), drei Monate für den Widerspruch (§ 29a MSchG), zwei Monate für Rekurs und Berufung (§§ 139, 141 PatG), drei Jahre für Geld aus Markenverletzung (§ 154 PatG), drei und zwei Monate für den Einspruch gegen Anträge zu Herkunftsangaben (§§ 68a, 68b MSchG), zwei Monate für den Rekurs gegen die Entscheidung (§ 68a Abs 7) | `markschg_nachfrist_sechs_monate`, `markschg_widerspruch_drei_monate`, `markschg_rekurs_und_berufung_zwei_monate`, `markschg_geld_drei_jahre`, `markschg_einspruch_herkunftsantrag`, `markschg_rekurs_herkunftsantrag`

namespace AustrianLawLean.Alltagsfristen.MarkSchG

open AustrianLawLean.Alltagsfristen.Uebersicht (Dauer Beginn Frei)

/-- Die Zeilen dieses Gesetzes. -/
inductive Zeile where
  /-- Nachfrist zur Erneuerung mit Zuschlag (§ 24 Abs 2 PAG). -/
  | markeNachfrist
  /-- Widerspruch gegen eine eingetragene Marke (§ 29a Abs 1 MSchG). -/
  | markeWiderspruch
  /-- Rekurs gegen einen Beschluss der Rechtsabteilung, etwa im Widerspruch (§ 37 MSchG, § 139 Z 2 PatG). -/
  | markeRekurs
  /-- Berufung gegen eine Endentscheidung der Nichtigkeitsabteilung (§ 40 MSchG, § 141 Abs 2 Z 2 PatG). -/
  | markeBerufung
  /-- Einspruch beim Patentamt gegen einen Antrag auf eine geografische Angabe oder Ursprungsbezeichnung (§ 68a Abs 1 MSchG). -/
  | herkunftEinspruch
  /-- Einspruch beim Patentamt gegen einen im Amtsblatt der EU veröffentlichten Antrag (§ 68b Abs 1 MSchG). -/
  | herkunftUnionsEinspruch
  /-- Rekurs gegen die Entscheidung des Patentamts über den Herkunftsantrag (§ 68a Abs 7 MSchG). -/
  | herkunftRekurs
  /-- Entgelt, Schadenersatz, Gewinn oder Rechnungslegung wegen Markenverletzung (§ 55 MSchG, § 154 PatG). -/
  | markeGeld
  deriving DecidableEq, Repr

def dauer : Zeile → Dauer
  | .markeNachfrist => .monate 6
  | .markeWiderspruch => .monate 3
  | .markeRekurs | .markeBerufung => .monate 2
  | .markeGeld => .jahre 3
  | .herkunftEinspruch => .monate 3
  | .herkunftUnionsEinspruch => .monate 2
  | .herkunftRekurs => .monate 2

def beginn : Zeile → Beginn
  | .markeNachfrist => .eintrittEreignis
  | .markeWiderspruch => .bekanntgabe
  | .markeRekurs | .markeBerufung => .zustellung
  | .markeGeld => .kenntnisSchaden
  | .herkunftEinspruch => .anschlag
  | .herkunftRekurs => .behoerdlicheEntscheidung
  | .herkunftUnionsEinspruch => .bekanntwerden

def frei : Zeile → Frei
  | .markeNachfrist => .offen
  | .markeWiderspruch => .offen
  | .markeRekurs => .ohneHeiligabend
  | .markeBerufung => .ruht
  | .markeGeld => .ohneHeiligabend
  | .herkunftRekurs => .ohneHeiligabend
  | .herkunftEinspruch | .herkunftUnionsEinspruch => .offen

/-- Sechs Monate nach dem Ende der Schutzdauer: am letzten Tag mit Zuschlag, am Tag danach zu spät. Zwei Fälle: eine vor September 2018
    eingetragene Marke (Ende am Monatsletzten) und eine neue (Ende am Jahrestag der Anmeldung). -/
theorem markschg_nachfrist_sechs_monate :
    dauer .markeNachfrist = .monate 6 ∧
    AustrianLawLean.MarkSchG.Schutzdauer.zahlung (.handlung .keine) AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2027, 7, 31⟩ ⟨2028, 1, 31⟩ = .mitZuschlag ∧
    AustrianLawLean.MarkSchG.Schutzdauer.zahlung (.handlung .keine) AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2027, 7, 31⟩ ⟨2028, 2, 1⟩ = .zuSpaet ∧
    AustrianLawLean.MarkSchG.Schutzdauer.zahlung (.handlung .keine) AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2029, 3, 5⟩ ⟨2029, 9, 5⟩ = .mitZuschlag ∧
    AustrianLawLean.MarkSchG.Schutzdauer.zahlung (.handlung .keine) AustrianLawLean.Grundlagen.Fristende.argKalender
      ⟨2029, 3, 5⟩ ⟨2029, 9, 6⟩ = .zuSpaet := by decide +kernel

/-- Drei Monate ab der Veröffentlichung: am letzten Tag rechtzeitig, am Tag danach zu spät. -/
theorem markschg_widerspruch_drei_monate :
    dauer .markeWiderspruch = .monate 3 ∧
    AustrianLawLean.MarkSchG.Widerspruch.widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 20⟩ = .fristgerecht ∧
    AustrianLawLean.MarkSchG.Widerspruch.widerspruchsfrist ⟨2027, 1, 20⟩ ⟨2027, 4, 21⟩ = .verspaetet := by decide +kernel

/-- Zwei Monate ab der Zustellung: am letzten Tag rechtzeitig, am Tag danach beim Rekurs zu spät; bei der Berufung im Sommer offen. -/
theorem markschg_rekurs_und_berufung_zwei_monate :
    dauer .markeRekurs = .monate 2 ∧ dauer .markeBerufung = .monate 2 ∧
    AustrianLawLean.MarkSchG.Verfahren.rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 1, 4⟩ ⟨2027, 3, 4⟩ = .ja ∧
    AustrianLawLean.MarkSchG.Verfahren.rechtsmittelRechtzeitig .beschlussRechtsabteilung ⟨2027, 1, 4⟩ ⟨2027, 3, 5⟩ = .nein ∧
    AustrianLawLean.MarkSchG.Verfahren.rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2027, 7, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧
    AustrianLawLean.MarkSchG.Verfahren.rechtsmittelRechtzeitig .endentscheidungNichtigkeit ⟨2027, 7, 1⟩ ⟨2027, 9, 2⟩ = .offen := by
  decide +kernel

/-- Drei Jahre ab Kenntnis von Schaden und Verletzer: am letzten Tag rechtzeitig, am Tag danach zu spät. -/
theorem markschg_geld_drei_jahre :
    dauer .markeGeld = .jahre 3 ∧
    AustrianLawLean.MarkSchG.Durchsetzung.geldklageRechtzeitig AustrianLawLean.MarkSchG.Durchsetzung.markenfall .entgelt .dritter none false false
      ⟨2029, 3, 5⟩ = .ja ∧
    AustrianLawLean.MarkSchG.Durchsetzung.geldklageRechtzeitig AustrianLawLean.MarkSchG.Durchsetzung.markenfall .entgelt .dritter none false false
      ⟨2029, 3, 6⟩ = .nein := by decide +kernel

/-- Drei Monate ab der Veröffentlichung durch das Patentamt, zwei Monate ab der im Amtsblatt der EU: am letzten Tag rechtzeitig, am Tag
    danach zu spät. -/
theorem markschg_einspruch_herkunftsantrag :
    dauer .herkunftEinspruch = .monate 3 ∧ dauer .herkunftUnionsEinspruch = .monate 2 ∧
    AustrianLawLean.MarkSchG.Herkunftsverfahren.nationalerEinspruch ⟨2027, 1, 11⟩ ⟨2027, 4, 12⟩ .ja = .ja ∧
    AustrianLawLean.MarkSchG.Herkunftsverfahren.nationalerEinspruch ⟨2027, 1, 11⟩ ⟨2027, 4, 13⟩ .ja = .nein ∧
    AustrianLawLean.MarkSchG.Herkunftsverfahren.unionsEinspruch ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ .ja .ja = .ja ∧
    AustrianLawLean.MarkSchG.Herkunftsverfahren.unionsEinspruch ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ .ja .ja = .nein := by decide +kernel

/-- Zwei Monate ab der elektronischen Veröffentlichung der Entscheidung, gerechnet auf das Einbringen. -/
theorem markschg_rekurs_herkunftsantrag :
    dauer .herkunftRekurs = .monate 2 ∧
    AustrianLawLean.MarkSchG.Herkunftsverfahren.rekurs .ja .ja ⟨2027, 1, 11⟩ ⟨2027, 3, 11⟩ = .ja ∧
    AustrianLawLean.MarkSchG.Herkunftsverfahren.rekurs .ja .ja ⟨2027, 1, 11⟩ ⟨2027, 3, 12⟩ = .nein := by decide +kernel

end AustrianLawLean.Alltagsfristen.MarkSchG
