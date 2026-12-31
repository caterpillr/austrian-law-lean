import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oö. Gleichbehandlungsgesetz 2021: Fristen für Ansprüche (§ 19), Hemmung, Antrag an die Gleichbehandlungskommission (§ 24), Hemmung nach § 8a

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, in Kraft am 31. 12. 2026 (Gesetzesnummer 20001159). Quellen (RIS, Landesnormen, CC BY 4.0): § 19 (LOO40027081, seit
19. 6. 2026; davor die Fassungen vom 7. 6. bis 18. 6. 2026 und von 1. 8. 2021 bis 6. 6. 2026), § 24 (LOO40025345, Fassung mit Abs 6 nach
LGBl. Nr. 79/2024), § 8a (LOO40025344, seit 1. 10. 2024).

## Geltungsbeginn

Die Fristen des § 19 gelten in der Fassung seit dem 19. 6. 2026 (LOO40027081). Davor galten die Fassung vom 7. 6. bis 18. 6. 2026
 und die von 2021 bis 6. 6. 2026; ihr Unterschied zu den Fristen hier ist offen und nicht gerechnet. Die
Funktionen prüfen das Datum nicht (außer `endeAb`) und sind für Vorgänge davor nicht zu verwenden. Die Hemmung durch die Beschwerde
in Angelegenheiten der Entgelttransparenz (Abs 7 zweiter Satz) gibt es erst in der Fassung vom 7. 6. 2026. Die Verjährung nach § 19 Abs 2
und 5 verweist auf das ABGB (drei Jahre), ohne den Beginn zu nennen.

## Lesarten und Annahmen

* **Zählweise.** Monate und Jahre werden vom Tag nach der Kenntnis, dem Zugang oder der Entstehung des Anspruchs an gezählt; das Ende
  ist der Tag mit derselben Zahl im Zielmonat (`Datum.plusMonate`, Klemmregel am Monatsende), Tage in `Datum.plusTage` (Annahme:
  ‚ab dem Tag‘ zählt der Tag der Kenntnis nicht).
* **Verschiebung an freien Tagen.** Für gerichtliche Fristen ist offen, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb gilt
  (`rechtzeitigAvgOderArt5`); für Anträge an Dienstbehörden und an die Gleichbehandlungskommission gilt die offene Regel des
  Verwaltungsverfahrens (`rechtzeitigMitOderOhneVerschiebung`). Das Gesetz nennt keine Regel.
* **Hemmung nach § 19 Abs 7.** Der Antrag auf ein Schlichtungsverfahren oder auf Prüfung bei der Gleichstellungskommission hemmt die
  Fristen des Abs 1 bis 5; die Beschwerde in Angelegenheiten der Entgelttransparenz, wenn die Dienstgeberin oder der Dienstgeber
  unterrichtet wird, auch. Ein Ende der Hemmung ist nicht geregelt: Ist sie eingetreten, bleibt eine Handlung nach dem rechnerischen
  Ende `offen` (`rechtzeitigMitHemmung`), wenn die Hemmung nicht ausgeschlossen ist.
* **Klage nach der Geltendmachung (§ 19 Abs 1 Satz 3).** Nach dem Einlangen der Aufforderung beim Dienstgeber kann binnen „weiterer
  drei Monate“ geklagt werden, wenn binnen drei Monaten keine Äußerung zukommt oder der Anspruch in dieser Zeit abgelehnt wird. Lesart:
  Die weiteren drei Monate beginnen mit der Ablehnung, spätestens mit dem Ablauf der drei Monate (`klageBeginn`). Gegenlesart: Sie
  beginnen erst nach den vollen drei Monaten, das Ende liegt dann sechs Monate nach dem Einlangen. Zwischen beiden Enden ist das
  Ergebnis `offen` (`rechtzeitigKlage`).
* **Verjährung (§ 19 Abs 2, Abs 5).** Die dreijährige Frist des ABGB hat keinen Beginn im Gesetz; der Beginn ist eine Eingabe.

## Befunde

* **Die Frist des § 19 Abs 1 läuft vom Tag der schriftlichen Kenntnis, nicht vom Tag der Ablehnung.** Bewerberinnen und Bewerber,
  vertraglich Bedienstete und Lehrlinge haben drei Monate beim Dienstgeber (Satz 1); die Kenntnis muss schriftlich sein (Satz 2).
  Eine nur mündliche Kenntnis setzt die Frist nach dem Wortlaut nicht in Gang; die Rechnung nimmt nur die schriftliche Kenntnis.
* **Die Anfechtung einer Kündigung hat 14 Tage ab Zugang und ist in der Hemmung mitgenannt.** Abs 7 erfasst die Fristen des Abs 1 bis 5,
  also auch Abs 1 Satz 4; die Hemmung gilt für sie, ohne dass ihr Ende genannt wird.
* **Die Kommission hat für das Gutachten sechs Monate, die Benachrichtigung nach Abs 5 zwei Wochen.** Die Höchstfrist ist keine
  Ausschlussfrist für den Antrag: Der Antrag an die Kommission ist nur binnen drei Monaten ab Kenntnis zulässig (§ 24 Abs 4).

## Rechtsprechung

Abgefragt am 31. 12. 2026 im RIS: Justiz und Landesverwaltungsgerichte mit dem Titel des Gesetzes als Wortfolge, keine Treffer. Andere Schreibweisen und Abkürzungen,
Verwaltungsgerichtshof und Verfassungsgerichtshof sind nicht abgefragt. Zu den Lesarten dieses Moduls steht daher keine Entscheidung dafür oder dagegen.

## Nicht modelliert

* Die Hemmung der Verjährung bei Urlaub und Arbeitsfreistellung (§ 8a Abs 8) ist als eigene Funktion nur mit dem Ende des Urlaubs gerechnet, nicht
  mit dem Verfahren.
* Die Hemmung des Abs 7 erfasst die Kommissionsfrist des § 24 Abs 4
  nicht; die Funktion `rechtzeitigMitHemmung` ignoriert deshalb die Hemmung für `kommissionDreiMonate`.
* Die drei Monate des § 19 Abs 4 Satz 2 für den Ersatzanspruch provisorischer Beamter (ab Kenntnis der Beendigung) sind nicht als
  eigene Funktion gerechnet; sie folgen dem Muster der Abs 1 und 3.
* Die Ansprüche nach § 8b (Mindestlohn) und § 8c (Entgelttransparenz): sie verweisen in § 8b und § 8c Abs 6 auf die Fristen des § 19; hier nicht gerechnet.
* Die Frist des § 24 Abs 8 (zwei Monate für die Umsetzung eines Vorschlags) hat keine Rechtsfolge außer dem Bericht an den Landtag; sie ist gerechnet, aber nicht als Ausschluss gewertet.
* Der Unterschied der Fassungen vom 7. 6. 2026 und von 2021 (siehe Geltungsbeginn): offen, nicht gerechnet.

-/

-- Modultabelle: § 19 Abs 1 bis 5 und 7, § 8a Abs 8, § 24 Abs 4 bis 6 und 8 Oö. Gleichbehandlungsgesetz 2021 | `endeVon`, `rechtzeitigMitHemmung`, `rechtzeitigKlage`, `hemmungUrlaubEnde`, `gutachtenFrist`

namespace AustrianLawLean.OoeGlBG.Fristen

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.Grundlagen.Fristende

/-- Die Fristen des § 19 und § 24 Oö. Gleichbehandlungsgesetz 2021, die im Modell vorkommen. -/
inductive Frist where
  /-- § 19 Abs 1 Satz 1: drei Monate beim Dienstgeber, ab Kenntnis der Ablehnung oder der Beendigung (schriftlich). -/
  | dienstgeberDreiMonate
  /-- § 19 Abs 2: Ansprüche nach §§ 11 bis 13 und 16, dreijährige Verjährung (Beginn als Eingabe). -/
  | diskriminierungDreiJahre
  /-- § 19 Abs 1 Satz 4: Anfechtung einer Kündigung oder Auflösung eines Probedienstverhältnisses, 14 Tage ab Zugang, bei Gericht. -/
  | anfechtung14Tage
  /-- § 19 Abs 3: Anspruch nach § 15 (Beamtinnen und Beamte, beruflicher Aufstieg), drei Monate, Antrag bei der Dienstbehörde. -/
  | beamtenDreiMonate
  /-- § 19 Abs 4 Satz 1: Antrag auf Erklärung der Rechtsunwirksamkeit bei provisorischen Beamten, 14 Tage bei der Dienstbehörde. -/
  | provisorischAntrag14Tage
  /-- § 19 Abs 5 erster Satz: Ansprüche nach § 18 (Belästigung), drei Jahre gerichtlich oder mit Antrag. -/
  | belaestigungDreiJahre
  /-- § 19 Abs 5 letzter Satz: Ansprüche von Beamtinnen und Beamten gegen die belästigende Person, drei Monate gerichtlich. -/
  | belaestigerDreiMonate
  /-- § 24 Abs 4: Antrag an die Gleichbehandlungskommission, drei Monate ab Kenntnis. -/
  | kommissionDreiMonate
  deriving DecidableEq, Repr

/-- Das rechnerische Ende einer Frist, wenn der Beginn der Tag `d` ist (Kenntnis, Zugang, Entstehung). Die Dauer steht in § 19 und § 24. -/
def endeVon : Frist → Datum → Datum
  | .dienstgeberDreiMonate, d => d.plusMonate 3
  | .diskriminierungDreiJahre, d => d.plusJahre 3
  | .anfechtung14Tage, d => d.plusTage 14
  | .beamtenDreiMonate, d => d.plusMonate 3
  | .provisorischAntrag14Tage, d => d.plusTage 14
  | .belaestigungDreiJahre, d => d.plusJahre 3
  | .belaestigerDreiMonate, d => d.plusMonate 3
  | .kommissionDreiMonate, d => d.plusMonate 3

/-- Die Verschiebungsregel je Frist: gerichtliche und privatrechtliche Fristen nach Art 5 EuFrÜb bzw. § 33 Abs 2 AVG (offen),
Anträge bei Verwaltungsbehörden und der Kommission nach der offenen Regel des Verwaltungsverfahrens. -/
def rechtzeitigOhneHemmung (f : Frist) (rechnerisch handlung : Datum) : Wertung :=
  match f with
  | .dienstgeberDreiMonate => rechtzeitigAvgOderArt5 rechnerisch handlung
  | .diskriminierungDreiJahre => rechtzeitigAvgOderArt5 rechnerisch handlung
  | .anfechtung14Tage => rechtzeitigAvgOderArt5 rechnerisch handlung
  | .beamtenDreiMonate => rechtzeitigMitOderOhneVerschiebung rechnerisch handlung
  | .provisorischAntrag14Tage => rechtzeitigMitOderOhneVerschiebung rechnerisch handlung
  | .belaestigungDreiJahre => rechtzeitigAvgOderArt5 rechnerisch handlung
  | .belaestigerDreiMonate => rechtzeitigAvgOderArt5 rechnerisch handlung
  | .kommissionDreiMonate => rechtzeitigMitOderOhneVerschiebung rechnerisch handlung

/-- Rechtzeitigkeit einer Handlung am Tag `handlung` bei der Frist `f` mit Beginn `beginn`, wenn die Hemmung des § 19 Abs 7 `hemmung` ist.
Ist die Handlung nach der gewöhnlichen Rechnung rechtzeitig, bleibt es dabei. Sonst: ohne Hemmung `nein`, mit Hemmung oder offener
Hemmung `offen` (das Ende der Hemmung ist nicht geregelt). -/
def rechtzeitigMitHemmung (f : Frist) (beginn handlung : Datum) (hemmung : Wertung) : Wertung :=
  let b := rechtzeitigOhneHemmung f (endeVon f beginn) handlung
  match f, b, hemmung with
  | .kommissionDreiMonate, _, _ => b
  | _, .ja, _ => .ja
  | _, _, .nein => b
  | _, _, _ => .offen

/-- Beginn der weiteren drei Monate für die Klage (§ 19 Abs 1 Satz 3, Lesart): die Ablehnung, wenn sie vor dem Ablauf der drei Monate
nach dem Einlangen der Aufforderung zukommt, sonst der Ablauf dieser drei Monate. -/
def klageBeginn (einlangen : Datum) (ablehnung : Option Datum) : Datum :=
  match ablehnung with
  | some a => if Datum.lt a (einlangen.plusMonate 3) then a else einlangen.plusMonate 3
  | none => einlangen.plusMonate 3

/-- Rechtzeitigkeit der Klage nach der Geltendmachung beim Dienstgeber (§ 19 Abs 1 Satz 3): `ja` nach der früheren Lesart des Beginns,
`nein` erst, wenn auch die Gegenlesart (sechs Monate ab dem Einlangen) verstrichen ist und keine Hemmung nach Abs 7 in Betracht
kommt, sonst `offen`. -/
def rechtzeitigKlage (einlangen : Datum) (ablehnung : Option Datum) (handlung : Datum) (hemmung : Wertung) : Wertung :=
  if rechtzeitigAvgOderArt5 ((klageBeginn einlangen ablehnung).plusMonate 3) handlung == .ja then .ja
  else
    match rechtzeitigAvgOderArt5 (einlangen.plusMonate 6) handlung, hemmung with
    | .nein, .nein => .nein
    | _, _ => .offen

/-- Beginn der Fassung des § 19 (LOO40027081, 19. 6. 2026). Vor diesem Tag gibt `endeAb` kein Ende an (`none`), vorsichtshalber auch für die
Frist des § 24. -/
def fassungAb19 : Datum := ⟨2026, 6, 19⟩

/-- Das rechnerische Ende einer Frist, wenn der Vorgang am Tag `stichtag` liegt; vor der Fassung vom 19. 6. 2026 nicht gerechnet (`none`). -/
def endeAb (stichtag : Datum) (f : Frist) (beginn : Datum) : Option Datum :=
  if Datum.le fassungAb19 stichtag then some (endeVon f beginn) else none

/-- Ende der Hemmung der Verjährung bei Urlaub (§ 8a Abs 8): zwei Wochen nach dem Ende des Urlaubs oder der Arbeitsfreistellung. -/
def hemmungUrlaubEnde (urlaubEnde : Datum) : Datum := urlaubEnde.plusTage 14

/-- Frist für die Benachrichtigung der Beteiligten durch die Vorsitzende oder den Vorsitzenden (§ 24 Abs 5): zwei Wochen nach der Anhängigkeit. -/
def benachrichtigungFrist (anhaengig : Datum) : Datum := anhaengig.plusTage 14

/-- Gutachten der Kommission (§ 24 Abs 6): spätestens sechs Monate nach dem Einlangen des Antrags (Höchstfrist). -/
def gutachtenFrist (einlangen : Datum) : Datum := einlangen.plusMonate 6

/-- Umsetzung eines Vorschlags der Kommission (§ 24 Abs 8): zwei Monate, danach ist der Umstand in den Bericht aufzunehmen. -/
def nachkommenFrist (vorschlag : Datum) : Datum := vorschlag.plusMonate 2

/-! ## Beispiele und Grenzfälle -/

/-- Klage nach der Geltendmachung am 1. März 2027: ohne Äußerung beginnen die weiteren drei Monate am 1. Juni, bei Ablehnung am
15. April schon dann; eine Ablehnung nach Ablauf der drei Monate verschiebt den Beginn nicht. -/
example : klageBeginn ⟨2027, 3, 1⟩ none = ⟨2027, 6, 1⟩ := by decide +kernel
example : klageBeginn ⟨2027, 3, 1⟩ (some ⟨2027, 4, 15⟩) = ⟨2027, 4, 15⟩ := by decide +kernel
example : klageBeginn ⟨2027, 3, 1⟩ (some ⟨2027, 7, 1⟩) = ⟨2027, 6, 1⟩ := by decide +kernel
example : klageBeginn ⟨2027, 3, 1⟩ (some ⟨2027, 5, 15⟩) = ⟨2027, 5, 15⟩ := by decide +kernel
example : klageBeginn ⟨2027, 3, 1⟩ (some ⟨2027, 6, 15⟩) = ⟨2027, 6, 1⟩ := by decide +kernel
example : rechtzeitigKlage ⟨2027, 3, 1⟩ (some ⟨2027, 4, 15⟩) ⟨2027, 8, 15⟩ .nein = .offen := by decide +kernel
example : rechtzeitigKlage ⟨2027, 3, 1⟩ (some ⟨2027, 4, 15⟩) ⟨2027, 7, 15⟩ .nein = .ja := by decide +kernel
example : rechtzeitigKlage ⟨2027, 3, 1⟩ (some ⟨2027, 4, 15⟩) ⟨2027, 7, 16⟩ .nein = .offen := by decide +kernel
example : rechtzeitigKlage ⟨2027, 3, 1⟩ none ⟨2027, 9, 1⟩ .nein = .ja := by decide +kernel
example : rechtzeitigKlage ⟨2027, 3, 1⟩ none ⟨2027, 9, 2⟩ .nein = .nein := by decide +kernel
example : rechtzeitigKlage ⟨2027, 3, 1⟩ none ⟨2027, 9, 2⟩ .ja = .offen := by decide +kernel
example : rechtzeitigKlage ⟨2027, 3, 1⟩ (some ⟨2027, 4, 15⟩) ⟨2027, 9, 2⟩ .offen = .offen := by decide +kernel

/-- § 19 Abs 2: drei Jahre ab dem 1. 2. 2027. -/
example : endeVon .diskriminierungDreiJahre ⟨2027, 2, 1⟩ = ⟨2030, 2, 1⟩ := by decide +kernel

/-- Die Hemmung des § 19 Abs 7 gilt nicht für die Kommissionsfrist des § 24 Abs 4: am 16. 4. 2027 ist der Antrag nach dem 15. 4.
trotz `ja` bei der Hemmung `nein`. -/
example : rechtzeitigMitHemmung .kommissionDreiMonate ⟨2027, 1, 15⟩ ⟨2027, 4, 16⟩ .ja = .nein := by decide +kernel

/-- Kenntnis 15. 1. 2027: die drei Monate enden am 15. 4. 2027 (Donnerstag). -/
example : endeVon .dienstgeberDreiMonate ⟨2027, 1, 15⟩ = ⟨2027, 4, 15⟩ := by decide +kernel

/-- Klemmregel: Antrag an die Kommission, Beginn 31. 1. 2027: das Ende ist der 30. 4. 2027. -/
example : endeVon .kommissionDreiMonate ⟨2027, 1, 31⟩ = ⟨2027, 4, 30⟩ := by decide +kernel

/-- Zugang der Kündigung 15. 1. 2027: die Anfechtung endet am 29. 1. 2027. -/
example : endeVon .anfechtung14Tage ⟨2027, 1, 15⟩ = ⟨2027, 1, 29⟩ := by decide +kernel

/-- Hemmung: Anfechtung, Zugang 15. 1. 2027, Ende 29. 1. 2027 (Freitag). Am Samstag 30. 1. ist die Handlung ohne Hemmung `nein`,
mit eingetretener Hemmung `offen`, bei unsicherer Hemmung `offen`; am 29. 1. ist sie `ja`. -/
example : rechtzeitigMitHemmung .anfechtung14Tage ⟨2027, 1, 15⟩ ⟨2027, 1, 30⟩ .nein = .nein := by decide +kernel
example : rechtzeitigMitHemmung .anfechtung14Tage ⟨2027, 1, 15⟩ ⟨2027, 1, 30⟩ .ja = .offen := by decide +kernel
example : rechtzeitigMitHemmung .anfechtung14Tage ⟨2027, 1, 15⟩ ⟨2027, 1, 30⟩ .offen = .offen := by decide +kernel
example : rechtzeitigMitHemmung .anfechtung14Tage ⟨2027, 1, 15⟩ ⟨2027, 1, 29⟩ .nein = .ja := by decide +kernel

/-- Urlaub endet am 1. 9. 2027: die Verjährung ist bis zum 15. 9. 2027 gehemmt. -/
example : hemmungUrlaubEnde ⟨2027, 9, 1⟩ = ⟨2027, 9, 15⟩ := by decide +kernel

/-- Gutachten: Antrag am 1. 2. 2027, Höchstfrist 1. 8. 2027. -/
example : gutachtenFrist ⟨2027, 2, 1⟩ = ⟨2027, 8, 1⟩ := by decide +kernel

/-- Drei Jahre Verjährung ab dem 1. 2. 2027 (Beginn als Eingabe): 1. 2. 2030. -/
example : endeVon .belaestigungDreiJahre ⟨2027, 2, 1⟩ = ⟨2030, 2, 1⟩ := by decide +kernel

end AustrianLawLean.OoeGlBG.Fristen
