import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Steiermärkisches Landes-Gleichbehandlungsgesetz 2023: Fristen (§ 27), Hemmung durch den Antrag an die Kommission, Gutachten (§ 40), Schlichtung (§ 45), Ausschreibung (§ 24)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20001756). Quellen (RIS, Landesnormen, CC BY 4.0): § 27 (LST40036345, seit
22. 7. 2026; davor die Fassung von 1. 6. 2023 bis 21. 7. 2026), § 40 (LST40036351, seit 22. 7. 2026; davor die Fassung von 2023), § 45
(LST40030758, seit 1. 6. 2023), § 24 (LST40030737, seit 1. 6. 2023). Die Novelle LGBl. Nr. 70/2026 (§ 58a Abs 2) ändert § 27 Abs 1, 2, 3, 6,
7, 8 und 9, nicht aber Abs 4 und 5; § 40 Abs 6, 7, 8 und 10 ändert sie nach dem Wortlaut von § 58a nicht.

## Geltungsbeginn

Die Fristen des § 27 Abs 1, 2, 3, 6 und 9 gelten in der Fassung vom 22. 7. 2026 (`fassungAb27`); die Funktion `bewerberFrist` gibt
für Vorgänge davor `none`. Die Fassung von 2023 ist nicht gerechnet. Der Unterschied, den der Abruf zeigt: § 27 Abs 3 nannte für Beamtinnen und Beamte
acht Monate (Antrag bei der Dienstbehörde) statt sechs, und die Hemmung des Abs 9 erfasste nur die Absätze 1, 3 und 4 statt 1 bis 6.
Die Funktion `endeNachHemmung` rechnet die Hemmung mit der Fassung von 2026 (Abs 1 bis 6). Die Fristen des § 27 Abs 4 und 5, des
§ 40 und des § 45 gelten seit 1. 6. 2023 (§ 58). Die Funktionen für § 27 Abs 4 und 5 rechnen ohne Fassungsprüfung.

## Lesarten und Annahmen

* **Zählweise.** Monate und Jahre werden vom Tag der Zustellung, des Zugangs oder der Kenntnis an gezählt; das Ende ist der Tag mit
  derselben Zahl im Zielmonat (`Datum.plusMonate`), Tage in `Datum.plusTage` (Annahme: ‚ab Ablauf des Tages‘ zählt der Auslösetag nicht).
* **Zustellung statt Kenntnis.** § 27 Abs 1, 3 und 5 knüpfen an die Zustellung der Ablehnung, § 27 Abs 4 an den Zugang der Kündigung.
  Die Funktionen nehmen den jeweiligen Tag als Eingabe.
* **Hemmung nach § 27 Abs 9.** Der Antrag an die Gleichbehandlungskommission hemmt die Fristen des Abs 1 bis 6; die Hemmung endet mit
  der Mitteilung nach § 40 Abs 10 an die Antragstellerin oder den Antragsteller. Der Text sagt nicht, wie die Restdauer läuft. Die Lesart:
  Die Zeit von der Antragstellung bis zum Lauf der Frist zählt nicht; ab der Mitteilung läuft der Rest weiter (`endeNachHemmung`).
  Dies ist die übliche Wirkung einer Hemmung, hier als Lesart gesetzt.
* **Verschiebung an freien Tagen.** Die gerichtlichen Fristen sind offen zwischen § 33 Abs 2 AVG und Art 5 EuFrÜb
  (`rechtzeitigAvgOderArt5`); die Fristen für Anträge bei der Dienstbehörde und der Kommission nach der offenen Verwaltungsregel.

## Befunde

* **Die Hemmung hat hier ein bestimmtes Ende; in Salzburg und Oberösterreich fehlt es.** Nach § 27 Abs 9 endet die Hemmung mit der Mitteilung
  nach § 40 Abs 10, und die Mitteilung kommt mit einer Frist von acht Wochen nach dem Gutachten. Das Ende der Hemmung ist also ein
  Datum, das die Dienstgeberin oder der Dienstgeber bestimmt; vor der Mitteilung ist die Frist offen (`endeNachHemmung`).
* **Die Frist für den Antrag an die Gleichbehandlungskommission ist sechs Monate bei Diskriminierung, drei Jahre bei Belästigung.** § 40
  Abs 6 unterscheidet, § 27 Abs 6 setzt für Belästigung eine Dreijahresfrist für die Klage. Die Antragsfrist und die Klagefrist sind verschieden.
* **Die Ausschreibung ist nach § 24 Abs 1 binnen 14 Kalendertagen ab Kundmachung zu verlangen.** Gerechnet ist der 14. Kalendertag;
  ob sich das Ende an einem freien Tag verschiebt, sagt das Wort „Kalendertage“ allein nicht und bleibt offen.

## Rechtsprechung

Abgefragt am 31. 12. 2026 im RIS: Justiz und Landesverwaltungsgerichte mit dem Titel des Gesetzes als Wortfolge, keine Treffer. Andere Schreibweisen und Abkürzungen,
Verwaltungsgerichtshof und Verfassungsgerichtshof sind nicht abgefragt. Zu den Lesarten dieses Moduls steht daher keine Entscheidung dafür oder dagegen.

## Nicht modelliert

* Die Beweislastumkehr des § 27 Abs 7 und die Bindung an das Gutachten (Abs 8): keine Fristen.
* Die Benachrichtigung über die Erstellung des Gutachtens nach § 40 Abs 7 (zwei Wochen): nicht gerechnet.
* Die Verjährung von drei Jahren für Ansprüche wegen Diskriminierung außerhalb des Dienstrechts (§ 32 Abs 3), die Auskunft der oder des
  Gleichbehandlungsbeauftragten binnen zwei Monaten (§ 44 Abs 1 Z 15) und die Einkommensberichte der Gemeinden bis zum 7. Juni
  (§ 51a, erstmalig nach § 57b Abs 2).
* Die Pflicht zur Umsetzung nach § 40 Abs 9 und die Berichtspflicht nach § 40 Abs 11 (Bericht nach § 51): nicht gerechnet.
* Die Frist des § 45 Abs 1 (zwei Wochen, Schlichtung bei Informationsrechten nach der Richtlinie 2019/1152) ist gerechnet (`schlichtungFrist`);
  die Hemmung nach § 45 Abs 4 ist nicht gerechnet.
* Ohne Mitteilung nach § 40 Abs 10 (etwa bei einem abgelehnten Gutachten nach § 40 Abs 7) gibt es kein Hemmungsende: `endeNachHemmung`
  ist dann nicht anzuwenden, und die Frist bleibt offen.
-/

-- Modultabelle: § 27 Abs 1 bis 9, § 24 Abs 1, § 40 Abs 6 bis 10, § 45 Abs 1 Steiermärkisches Landes-Gleichbehandlungsgesetz 2023 | `endeNachHemmung`, `rechtzeitigMitHemmung`, `bewerberFrist`, `gutachtenAntragFrist`, `umsetzungFrist`

namespace AustrianLawLean.StmkLGlBG.Fristen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Beginn der Fassung von § 27 Abs 1, 2, 3, 6 bis 9 (LGBl. Nr. 70/2026, § 58a Abs 2). -/
def fassungAb27 : Datum := ⟨2026, 7, 22⟩

/-- Sechs Monate ab Zustellung der Ablehnung (§ 27 Abs 1: Bewerberinnen und Bewerber nach § 17, Vertragsbedienstete nach § 21). `stichtag`
ist der Tag der Zustellung; er entscheidet über die Fassung. Vor der Fassung vom 22. 7. 2026 nicht gerechnet (`none`). -/
def bewerberFrist (stichtag : Datum) : Option Datum :=
  if Datum.le fassungAb27 stichtag then some (stichtag.plusMonate 6) else none

/-- Drei Jahre nach dem Auslöser (§ 27 Abs 2 mit § 1486 ABGB, für Vertragsbedienstete nach § 18; § 27 Abs 6 für Belästigung). Bei
Belästigung beginnt die Frist mit deren Beendigung (§ 27 Abs 6); für § 18 nennt § 27 Abs 2 keinen Beginn, der Auslöser ist eine Eingabe. -/
def dreiJahre (ausloeser : Datum) : Datum := ausloeser.plusJahre 3

/-- Sechs Monate nach § 27 Abs 3 (Fassung seit 22. 7. 2026): Ansprüche nach §§ 19, 20 und 22 (Vertragsbedienstete bei Gericht, Beamtinnen und
Beamte mit Antrag) und der Beamtinnen und Beamten nach § 21, ab Zustellung der Ablehnung. Zustellungen vor dem 22. 7. 2026: `none`. -/
def leistungFrist (zustellung : Datum) : Option Datum :=
  if Datum.le fassungAb27 zustellung then some (zustellung.plusMonate 6) else none

/-- Sechs Monate für den Ersatzantrag provisorischer Beamtinnen und Beamter ab Kenntnis der Kündigung (§ 27 Abs 5 Satz 2 und 3). -/
def provisorischErsatz6Monate (kenntnis : Datum) : Datum := kenntnis.plusMonate 6

/-- Vierzehn Tage ab Zugang der Kündigung für die gerichtliche Anfechtung und die Feststellungsklage (§ 27 Abs 4 Satz 1). Gilt seit 1. 6. 2023. -/
def anfechtung14Tage (zugang : Datum) : Datum := zugang.plusTage 14

/-- Sechs Monate ab Zugang der Kündigung oder Beendigung durch Zeitablauf (§ 27 Abs 4 Satz 2, Ansprüche nach § 23 Abs 3). -/
def sechsMonateKuendigung (zugang : Datum) : Datum := zugang.plusMonate 6

/-- Vierzehn Tage ab Zustellung für den Antrag bei provisorischen Beamtinnen und Beamten (§ 27 Abs 5 Satz 1). -/
def provisorischAntrag14Tage (zustellung : Datum) : Datum := zustellung.plusTage 14

/-- Das Ende einer Frist nach § 27 Abs 9. Die Frist läuft ab `beginn`. Der Antrag `antrag` hemmt sie; die Hemmung endet mit der Mitteilung
nach § 40 Abs 10 (`mitteilung`, die Dienstgeberin teilt die Umsetzung des Gutachtens mit). Liegt der Antrag vor dem Beginn, ist die Wirkung
nicht geregelt (`none`). Liegt er am oder vor dem rechnerischen Ende, läuft der Rest der Frist (`rechnerisch - antrag` Tage) ab der
Mitteilung weiter (Lesart: übliche Wirkung einer Hemmung). Nach dem Ende bleibt das rechnerische Ende. Ohne Mitteilung ist das Ende offen,
deshalb gibt es hier keinen Wert. Liegt der Antrag nach dem rechnerischen Ende, aber so, dass eine Verschiebung an freien Tagen die
Frist noch offen halten kann, gibt es ebenfalls keinen Wert (`none`). -/
def endeNachHemmung (beginn antrag mitteilung rechnerisch : Datum) : Option Datum :=
  if Datum.lt antrag beginn then none
  else if Datum.le antrag rechnerisch then some (mitteilung.plusTage (rechnerisch.toTag - antrag.toTag))
  else if rechtzeitigAvgOderArt5 rechnerisch antrag = .nein then some rechnerisch
  else none

/-- Rechtzeitigkeit einer Handlung am Tag `handlung` nach § 27 Abs 9, wenn die Hemmung eingetreten ist (`hemmung ja`): erst mit der
Mitteilung steht das Ende fest. Ohne Hemmung entscheidet das rechnerische Ende, nach der offenen Regel des Verfahrens (`offen`
zwischen § 33 Abs 2 AVG und Art 5 EuFrÜb, `rechtzeitigAvgOderArt5`). Ist die Hemmung offen, bleibt eine Handlung nach dem rechnerischen
Ende `offen`. -/
def rechtzeitigMitHemmung (rechnerisch handlung : Datum) (hemmung : Wertung) : Wertung :=
  match rechtzeitigAvgOderArt5 rechnerisch handlung, hemmung with
  | .ja, _ => .ja
  | b, .nein => b
  | _, _ => .offen

/-- Antrag auf das Gutachten nach § 40 Abs 6: sechs Monate ab Kenntnis bei Diskriminierung, drei Jahre ab Ende der Belästigung. -/
inductive Antragsart where
  /-- Verletzung des Gleichbehandlungs- oder Gleichstellungsgebots (§ 40 Abs 6 Satz 1): sechs Monate. -/
  | diskriminierung
  /-- Belästigung nach § 10: drei Jahre. -/
  | belaestigung
  deriving DecidableEq, Repr

/-- Die letzte Möglichkeit, das Gutachten zu beantragen (§ 40 Abs 6). -/
def gutachtenAntragFrist : Antragsart → Datum → Datum
  | .diskriminierung, kenntnis => kenntnis.plusMonate 6
  | .belaestigung, ende => ende.plusJahre 3

/-- Die Gleichbehandlungskommission übermittelt das Gutachten spätestens sechs Monate nach dem Einlangen des Antrags (§ 40 Abs 8, Höchstfrist). -/
def gutachtenFrist (einlangen : Datum) : Datum := einlangen.plusMonate 6

/-- Die Dienstgeberin oder der Dienstgeber teilt innerhalb von acht Wochen mit, ob die Vorschläge verwirklicht wurden (§ 40 Abs 10). -/
def umsetzungFrist (gutachten : Datum) : Datum := gutachten.plusTage 56

/-- Ein Schlichtungsgespräch der Gleichbehandlungsbeauftragten ist binnen zwei Wochen ab Antragstellung durchzuführen (§ 45 Abs 1). -/
def schlichtungFrist (antrag : Datum) : Datum := antrag.plusTage 14

/-- Die Wiederholung einer Ausschreibung ist binnen 14 Kalendertagen ab Kundmachung zu verlangen (§ 24 Abs 1). -/
def ausschreibungVerlangen (kundmachung : Datum) : Datum := kundmachung.plusTage 14

/-! ## Beispiele und Grenzfälle -/

/-- Zustellung 15. 1. 2027 (Freitag): sechs Monate bis 15. 7. 2027 (Donnerstag). -/
example : bewerberFrist ⟨2027, 1, 15⟩ = some ⟨2027, 7, 15⟩ := by decide +kernel

/-- Vor der Fassung vom 22. 7. 2026 wird nichts gerechnet. -/
example : bewerberFrist ⟨2026, 7, 21⟩ = none := by decide +kernel

/-- Hemmung: Zustellung 15. 1. 2027 (Beginn 16. 1.), Antrag am 1. 3. 2027, Mitteilung nach § 40 Abs 10 am 1. 7. 2027, rechnerisches Ende
15. 7. 2027. Der Rest von 136 Tagen läuft ab dem 1. 7. 2027 weiter und endet am 14. 11. 2027. -/
example : endeNachHemmung ⟨2027, 1, 16⟩ ⟨2027, 3, 1⟩ ⟨2027, 7, 1⟩ ⟨2027, 7, 15⟩ = some ⟨2027, 11, 14⟩ := by decide +kernel

/-- Der Antrag nach dem Ende hemmt nichts: das rechnerische Ende bleibt. -/
example : endeNachHemmung ⟨2027, 1, 16⟩ ⟨2027, 8, 1⟩ ⟨2027, 9, 1⟩ ⟨2027, 7, 15⟩ = some ⟨2027, 7, 15⟩ := by decide +kernel

/-- Der Antrag am letzten Tag hemmt mit dem Rest 0: das Ende ist die Mitteilung selbst (kein Sprung gegenüber dem Tag davor). -/
example : endeNachHemmung ⟨2027, 1, 16⟩ ⟨2027, 7, 15⟩ ⟨2027, 8, 1⟩ ⟨2027, 7, 15⟩ = some ⟨2027, 8, 1⟩ := by decide +kernel

/-- Das rechnerische Ende Samstag 17. 7. 2027, Antrag am Montag 19. 7.: eine Verschiebung kann die Frist offen gehalten haben, also kein Wert. -/
example : endeNachHemmung ⟨2027, 1, 18⟩ ⟨2027, 7, 19⟩ ⟨2027, 9, 1⟩ ⟨2027, 7, 17⟩ = none := by decide +kernel

/-- § 27 Abs 3 und Abs 5 Satz 2: sechs Monate. -/
example : leistungFrist ⟨2027, 1, 15⟩ = some ⟨2027, 7, 15⟩ := by decide +kernel
example : leistungFrist ⟨2026, 7, 21⟩ = none := by decide +kernel
example : provisorischErsatz6Monate ⟨2027, 1, 15⟩ = ⟨2027, 7, 15⟩ := by decide +kernel

/-- Der Antrag vor dem Beginn der Frist: die Wirkung ist nicht geregelt. -/
example : endeNachHemmung ⟨2027, 1, 16⟩ ⟨2027, 1, 1⟩ ⟨2027, 2, 1⟩ ⟨2027, 7, 15⟩ = none := by decide +kernel

/-- Rechtzeitigkeit: am 15. 7. 2027 ist die Handlung ohne Hemmung `ja`; am 16. 7. 2027 ohne Hemmung `nein`, bei eingetretener Hemmung
`offen`. -/
example : rechtzeitigMitHemmung ⟨2027, 7, 15⟩ ⟨2027, 7, 15⟩ .nein = .ja := by decide +kernel
example : rechtzeitigMitHemmung ⟨2027, 7, 15⟩ ⟨2027, 7, 16⟩ .nein = .nein := by decide +kernel
example : rechtzeitigMitHemmung ⟨2027, 7, 15⟩ ⟨2027, 7, 16⟩ .ja = .offen := by decide +kernel

/-- Antrag wegen Belästigung: drei Jahre. Antrag wegen Diskriminierung am 1. 2. 2027: sechs Monate bis 1. 8. 2027. -/
example : gutachtenAntragFrist .belaestigung ⟨2027, 2, 1⟩ = ⟨2030, 2, 1⟩ := by decide +kernel
example : gutachtenAntragFrist .diskriminierung ⟨2027, 2, 1⟩ = ⟨2027, 8, 1⟩ := by decide +kernel

/-- Umsetzungsmitteilung: 8 Wochen = 56 Tage nach dem Gutachten am 1. 3. 2027 ist der 26. 4. 2027. -/
example : umsetzungFrist ⟨2027, 3, 1⟩ = ⟨2027, 4, 26⟩ := by decide +kernel

/-- Schlichtung: zwei Wochen ab Antrag am 1. 3. 2027 (15. 3. 2027). -/
example : schlichtungFrist ⟨2027, 3, 1⟩ = ⟨2027, 3, 15⟩ := by decide +kernel

end AustrianLawLean.StmkLGlBG.Fristen
