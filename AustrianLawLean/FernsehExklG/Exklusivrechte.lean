import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Fernseh-Exklusivrechtegesetz: Frei empfangbare Übertragung, Kurzberichterstattung und Bereitstellung (§§ 1, 3, 4, 5, 8, 12 FernsehExklG)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 29. Dezember 2026 (Gesetzesnummer 20001413), CC BY 4.0. Dokumentnummern der zitierten
Bestimmungen: § 1 (`NOR40119606`), § 3 (`NOR40254988`), § 4 (`NOR40019564`), § 5 (`NOR40119608`), § 8 (`NOR40119615`),
§ 12 (`NOR40254989`). Die Verordnung nach § 4 (Liste der Ereignisse) ist nicht abgerufen und nicht modelliert: welche Ereignisse
erfasst sind, muss der Aufrufer selbst prüfen; keine Funktion nimmt die Liste als Eingabe.

Zitate (Wortlaut der geltenden Fassung):

* **§ 1 Abs 2:** „[…] findet § 3 keine Anwendung, sofern die zu Grunde liegenden Vereinbarungen nicht nach dem In-Kraft-Treten
  dieses Bundesgesetzes verlängert werden.“
* **§ 3 Abs 1 Satz 1:** „[…] von mindestens 70 vH der zur Entrichtung des ORF-Beitrags verpflichteten oder der von der
  Entrichtung befreiten Personen (§§ 3 bis 6 des ORF-Beitrags-Gesetzes 2024, BGBl. I Nr. 112/2023) entsprechend der in der
  Verordnung festgesetzten Weise […] verfolgt werden kann.“
* **§ 3 Abs 1 Satz 2:** „Als zeitversetzt im Sinne dieses Absatzes gilt ein Zeitraum von höchstens 24 Stunden, gerechnet ab dem
  Beginn eines Ereignisses bis zum Beginn der Sendung.“
* **§ 4 Abs 1 (Eingang):** „In die Verordnung sind nur solche Ereignisse aufzunehmen, auf die mindestens zwei der folgenden
  Voraussetzungen zutreffen:“
* **§ 5 Abs 3 Z 4:** „[…] beträgt mangels anderer Vereinbarung höchstens 90 Sekunden;“ Der Satz davor: „Die zulässige Dauer der
  Kurzberichterstattung bemisst sich nach der Länge der Zeit, die notwendig ist, um den nachrichtenmäßigen Informationsgehalt des
  Ereignisses zu vermitteln“.
* **§ 5 Abs 3 Z 6:** „[…] darf jedenfalls nicht vor Beginn der Sendung durch den im Sinne des Abs. 1 verpflichteten
  Fernsehveranstalter erfolgen;“
* **§ 5 Abs 5:** „Die Bereitstellung ist längstens für die Dauer von sieben Tagen nach der Ausstrahlung zulässig.“
* **§ 8 Abs 1 (Eingang):** „[…] mit Geldstrafe in der Höhe von 36 000 Euro bis zu 58 000 Euro zu bestrafen, wer […]“
* **§ 12 Abs 1:** „Dieses Bundesgesetz tritt am 1. August 2001 in Kraft.“

## Geltungsbeginn

Das Gesetz gilt in der Fassung von BGBl. I Nr. 50/2010 für §§ 1, 3, 5 bis 11 seit 1. 10. 2010 (§ 12 Abs 2); § 3 in der Fassung
BGBl. I Nr. 84/2013 seit 1. 1. 2014 (§ 12 Abs 3) und § 3 Abs 1 in der Fassung BGBl. I Nr. 112/2023 seit 1. 1. 2024 (§ 12 Abs 4).
Die Funktionen unten rechnen mit der geltenden Fassung. Die frühere Fassung von § 3 (vor 1. 1. 2024, Verweis auf die frühere
Rundfunkgebühr) ist nicht gerechnet: `reichweiteAusreichend` rechnet ohne Datum mit der geltenden Fassung,
`reichweiteAusreichendAm` gibt für frühere Ereignisse `none`, weil das Modell die damalige Personengruppe nicht kennt. Die Verpflichtung gilt nach § 1 Abs 2 nur für
Rechte, die nach dem Inkrafttreten am 1. 8. 2001 erworben oder verlängert wurden (`paragraph3Anwendbar`).

## Rechtsprechung

Abfrage im RIS nach dem Titel (Vwgh, Lvwg, Vfgh): keine Rechtssätze. Keine Rechtsprechungssätze in diesem Modul.

## Befunde

* Eine Übertragung, die 69 von 100 Personen erreicht, genügt der 70-vH-Schwelle des § 3 Abs 1 nicht; bei 70 von 100 genügt sie. Das gilt
  nur für die Schwelle selbst, ohne die Verordnung und ohne § 3 Abs 5 (Nachweis eines Versuchs).
* Der Kurzbericht ist ohne Vereinbarung auf höchstens 90 Sekunden beschränkt; das ist eine Obergrenze. Die notwendige Dauer
  (§ 5 Abs 3 Z 4 Satz 1) ist eine Wertung und nicht entschieden. Haben die Veranstalter etwas vereinbart, setzt das Gesetz keine
  Grenze (`none`).
* Die Bereitstellung nach § 5 Abs 5 liegt bis 168 Stunden in der Frist, bis 216 Stunden ist sie offen (Zählweise), danach
  nicht mehr. Dass die Sendung unverändert und im Abrufdienst bereitgestellt wird, ist vorausgesetzt.

## Nicht modelliert

* § 2 und § 4: die Verordnung über Ereignisse von erheblicher gesellschaftlicher Bedeutung, ihr Erlass und die Liste selbst. Der
  Satz des § 4 Abs 1 mit den vier Voraussetzungen ist als `zweiVoraussetzungenErfuellt` modelliert, aber die Verordnung wird nicht abgerufen.
* § 3 Abs 1 Satz 2 und § 4 Abs 2: ob zeitversetzt überhaupt gesendet werden darf (Verordnung), ist nicht geprüft. `istNochZeitversetzt`
  prüft nur die 24-Stunden-Grenze.
* § 4 Abs 2 (Festlegung der Ausstrahlungsweise) und Abs 3 (Anhörung, Fristen für Stellungnahmen und Erlassung).
* Allgemeines Verwaltungsstrafrecht zu § 8 (§ 20, § 45 Abs 1 und § 31 VStG): nicht geprüft; ein Betrag unter dem Rahmen ist
  damit nicht ausgeschlossen.
* § 3 Abs 4: ‚frei zugänglich‘ (keine zusätzlichen Zahlungen, Ausnahmen für Rundfunkgebühr, ORF-Programmentgelt und
  Kabelgebühren) ist nicht geprüft; die Personenzahlen der Reichweite sind Eingaben, die diesen Begriff schon voraussetzen.
* § 3 Abs 5 (Nachweis eines zumutbaren Versuchs, der die Pflicht als erfüllt gelten lässt): nicht modelliert. Das Ergebnis
  `reichweiteAusreichend` sagt nur, ob die Schwelle erreicht ist, nicht, ob die Pflicht erfüllt ist.
* § 3 Abs 2 und 3: Listen anderer Mitgliedstaaten und Vertragsparteien (Richtlinie 2010/13/EU, Art 14); § 3 Abs 5 bis 9: gütliche
  Einigung, Entscheidung der Regulierungsbehörde, Schadenersatz und Bindungswirkung des Gerichts.
* § 5 Abs 1, 4, 6 bis 10 und § 6: Anspruch auf Kurzberichterstattung und Zugang zum Signal, Kostenersatz, Vermittler, Verfahren vor
  der KommAustria (§ 7). Nur die Obergrenze der Dauer und die Frist der Bereitstellung sind modelliert.
* § 5 Abs 3 Z 1 bis 3, 5 und 7 (nachrichtenmäßig, nur in Nachrichtensendungen, Auswahl des Inhalts, tägliche Verbreitung bei mehr als
  einem Tag, Kennzeichnung und Quelle) und § 5 Abs 3 Z 6 (nicht vor Beginn der Sendung): nicht modelliert.
* § 8 Abs 1 Z 1 bis 5 (welche Verstöße unter die Geldstrafe fallen) ist nicht modelliert; der Rahmen gilt für die Summe.
* § 8 Abs 2 bis 5: Zuweisung der Strafgelder, mündliche Verhandlung, Verfahren nach dem AMD-G und § 37 ORF-G.
* § 9 bis § 11: Verweisungen und Umsetzungshinweise (nicht rechtswirksam für die Rechnung).
* Lesart zu § 5 Abs 5: Ob der Tag der Ausstrahlung mitzählt und ob die sieben Tage ab Ende oder Beginn der Ausstrahlung laufen;
  das Modell zählt Stunden ab dem Beginn, mit 168 bis 216 Stunden als Spanne (Kalendertage nach dem Ende
  einer Sendung über Mitternacht reichen über 192 Stunden hinaus).
* Lesart zu § 3 Abs 1 Satz 2: Die 24 Stunden laufen vom Beginn des Ereignisses bis zum Beginn der Sendung; eine Sendung, die später
  als 24 Stunden nach dem Beginn beginnt, ist nicht mehr zeitversetzt.

## Stellen ohne Rechenregel

§ 1 Abs 1 (Geltungsbereich: nur Veranstalter unter österreichischer Rechtshoheit, hier vorausgesetzt), § 7 (Regulierungsbehörde), § 10 (Vollziehung).

-/

-- Modultabelle: §§ 1, 3, 4, 5 und 8 FernsehExklG | `reichweite_monoton`, `istNochZeitversetzt`, `kurzberichtObergrenze`, `bereitstellungFrist`, `paragraph3Anwendbar`, `geldstrafeImRahmen`, `zweiVoraussetzungenErfuellt`

namespace AustrianLawLean.FernsehExklG

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen (Datum)

/-- Die vier Voraussetzungen des § 4 Abs 1 (Z 1 bis 4) für eine Aufnahme in die Verordnung. Die ersten drei sind Wertungen
(‚breite Beachtung‘, ‚Identität‘, ‚besondere nationale Bedeutung oder breite Beachtung‘), die vierte ist eine Tatsache. Sie sind
Eingaben, Voreinstellung nur `offen`. -/
structure Kriterien where
  /-- § 4 Abs 1 Z 1: bereits bisher in der österreichischen Bevölkerung breite Beachtung. -/
  breiteBeachtung : Wertung := .offen
  /-- § 4 Abs 1 Z 2: Ausdruck der kulturellen, künstlerischen oder sozialen Identität Österreichs. -/
  identitaet : Wertung := .offen
  /-- § 4 Abs 1 Z 3: Sportveranstaltung von besonderer nationaler Bedeutung oder internationale Bedeutung mit breiter Beachtung. -/
  sportOderInternational : Wertung := .offen
  /-- § 4 Abs 1 Z 4: bereits in der Vergangenheit im frei zugänglichen Fernsehen ausgestrahlt (Tatsache). -/
  frueherAusgestrahlt : Bool

/-- Zählt die Voraussetzungen, die `ja` sind, und die, die nicht `nein` sind. -/
def zaehleJa (ws : List Wertung) : Nat := (ws.filter (fun w => w == .ja)).length

def zaehleNichtNein (ws : List Wertung) : Nat := (ws.filter (fun w => w != .nein)).length

/-- § 4 Abs 1 Eingang: „mindestens zwei der folgenden Voraussetzungen“. Zwei oder mehr `ja` ergeben `ja`; zwei oder mehr
Voraussetzungen, die `ja` oder `offen` sind, ergeben `offen`; sonst `nein`. Die Verordnung selbst ist nicht modelliert: dies ist die
Prüfung, ob ein Ereignis die Voraussetzung für die Aufnahme erfüllt. -/
def zweiVoraussetzungenErfuellt (k : Kriterien) : Wertung :=
  let ws := [k.breiteBeachtung, k.identitaet, k.sportOderInternational, ofBool k.frueherAusgestrahlt]
  if 2 ≤ zaehleJa ws then .ja
  else if 2 ≤ zaehleNichtNein ws then .offen
  else .nein

/-- Beispiel: zwei Voraussetzungen eindeutig erfüllt, eine nicht: `ja` (§ 4 Abs 1). -/
def beispielErheblichJa : Kriterien :=
  { breiteBeachtung := .ja, identitaet := .ja, sportOderInternational := .nein, frueherAusgestrahlt := false }

/-- Beispiel: nur eine Voraussetzung eindeutig erfüllt, die anderen ausgeschlossen: `nein`. -/
def beispielErheblichNein : Kriterien :=
  { breiteBeachtung := .ja, identitaet := .nein, sportOderInternational := .nein, frueherAusgestrahlt := false }

/-- Beispiel: nur eine Voraussetzung sicher, die übrigen offen: `offen`. -/
def beispielErheblichOffen : Kriterien :=
  { breiteBeachtung := .ja, frueherAusgestrahlt := false }

example : zweiVoraussetzungenErfuellt beispielErheblichJa = .ja := by decide
example : zweiVoraussetzungenErfuellt beispielErheblichNein = .nein := by decide
example : zweiVoraussetzungenErfuellt beispielErheblichOffen = .offen := by decide

/-- Reichweite nach § 3 Abs 1 Satz 1: mindestens 70 vH der Personen, die den ORF-Beitrag zahlen oder davon befreit sind.
`erreicht` und `gesamt` sind Personenzahlen (Eingaben, ganze Zahlen). Äquivalent zu `erreicht / gesamt ≥ 7/10`, als
Kreuzmultiplikation `70 · gesamt ≤ 100 · erreicht`. `none` bei unmöglichen Eingaben (keine Personen oder mehr Erreichte als
Personen). Gilt für Ereignisse ab 1. 1. 2024 (siehe Geltungsbeginn). -/
def reichweiteAusreichend (erreicht gesamt : Nat) : Option Bool :=
  if gesamt = 0 || erreicht > gesamt then none
  else some (decide (70 * gesamt ≤ 100 * erreicht))

/-- Reichweite nach § 3 Abs 1 für ein Ereignis an einem Tag (Geltungsbeginn: Fassung BGBl. I Nr. 112/2023, seit 1. 1. 2024).
Für ein Ereignis vor dem 1. 1. 2024 ist `none` (offen): das Modell kennt die frühere Personengruppe nicht. Ein ungültiges Datum
ist ebenfalls `none`. -/
def reichweiteAusreichendAm (ereignis : Datum) (erreicht gesamt : Nat) : Option Bool :=
  if Datum.gueltig ereignis then
    (if Datum.lt ereignis ⟨2024, 1, 1⟩ then none else reichweiteAusreichend erreicht gesamt)
  else none

example : reichweiteAusreichendAm ⟨2024, 1, 1⟩ 70 100 = some true := by decide
example : reichweiteAusreichendAm ⟨2023, 12, 31⟩ 70 100 = none := by decide
example : reichweiteAusreichendAm ⟨2024, 2, 30⟩ 70 100 = none := by decide

example : reichweiteAusreichend 70 100 = some true := by decide
example : reichweiteAusreichend 69 100 = some false := by decide
example : reichweiteAusreichend 7 10 = some true := by decide
example : reichweiteAusreichend 0 0 = none := by decide
example : reichweiteAusreichend 5 4 = none := by decide

/-- Nicht-Leerheit der Schwelle für große Zahlen: 700 von 1 000 genügt, 699 von 1 000 nicht. -/
example : reichweiteAusreichend 700 1000 = some true ∧ reichweiteAusreichend 699 1000 = some false := by decide

/-- § 3 Abs 1 Satz 1: Reicht die Zahl der Erreichten aus, so reicht auch jede größere Zahl bis zur Gesamtzahl. -/
theorem reichweite_monoton (a b g : Nat) (hab : a ≤ b) (hbg : b ≤ g)
    (h : reichweiteAusreichend a g = some true) : reichweiteAusreichend b g = some true := by
  unfold reichweiteAusreichend at h ⊢
  split at h
  · cases h
  · rename_i hg
    simp only [Bool.or_eq_true, decide_eq_true_eq, not_or] at hg
    simp only [Option.some.injEq, decide_eq_true_eq] at h
    rw [ite_eq_right (by simp only [Bool.or_eq_true, decide_eq_true_eq, not_or]; omega)]
    simp only [Option.some.injEq, decide_eq_true_eq]
    omega

example : reichweiteAusreichend 90 100 = some true :=
  reichweite_monoton 70 90 100 (by decide) (by decide) (by decide)

/-- § 3 Abs 1 Satz 2: Als zeitversetzt gilt eine Sendung, die höchstens 24 Stunden nach dem Beginn des Ereignisses beginnt. `true`
heißt nur ‚noch zeitversetzt im Sinn des Gesetzes‘, nicht „zulässig“: ob zeitversetzt gesendet werden darf, legt die Verordnung
fest. -/
def istNochZeitversetzt (minutenBisSendung : Nat) : Bool := decide (minutenBisSendung ≤ 24 * 60)

example : istNochZeitversetzt (24 * 60) = true := by decide
example : istNochZeitversetzt (24 * 60 + 1) = false := by decide

/-- Obergrenze der Kurzberichterstattung nach § 5 Abs 3 Z 4: „mangels anderer Vereinbarung höchstens 90 Sekunden“. Die zulässige
Dauer bemisst sich nach der notwendigen Zeit (Satz 1 derselben Ziffer); ob 90 Sekunden nötig sind, entscheidet das Modell nicht.
Ergebnis `some true`: die Obergrenze ist eingehalten, `some false`: sie ist überschritten. Mit einer anderen Vereinbarung setzt
das Gesetz keine Obergrenze (`none`); was vereinbart ist, prüft das Modell nicht. -/
def kurzberichtObergrenze (sekunden : Nat) (andereVereinbarung : Bool) : Option Bool :=
  if andereVereinbarung then none else some (decide (sekunden ≤ 90))

example : kurzberichtObergrenze 90 false = some true := by decide
example : kurzberichtObergrenze 91 false = some false := by decide
example : kurzberichtObergrenze 300 true = none := by decide

/-- Nicht-Leerheit der Obergrenze: Ein Kurzbericht, der mit weniger Sekunden die Grenze einhält, hält sie auch mit einer Verkürzung ein. -/
theorem kurzbericht_kuerzer_haelt_obergrenze (s t : Nat) (h : s ≤ t)
    (hT : kurzberichtObergrenze t false = some true) : kurzberichtObergrenze s false = some true := by
  simp only [kurzberichtObergrenze, Bool.false_eq_true, ite_false, decide_eq_true_eq, Option.some.injEq] at hT ⊢
  omega

/-- Bereitstellung nach § 5 Abs 5: die unveränderte Nachrichtensendung mit dem Kurzbericht darf im Abrufdienst „längstens für die
Dauer von sieben Tagen nach der Ausstrahlung“ bereitgestellt werden. Gezählt in Stunden ab dem Beginn der Ausstrahlung: bis 168
Stunden (sieben mal 24) liegt sie in der Frist (`ja`). Zählt man Kalendertage nach der Ausstrahlung, reicht die Frist je nach Uhrzeit
weiter, bei einer Sendung über Mitternacht auch über 192 Stunden hinaus; bis 216 Stunden bleibt es deshalb `offen`, danach `nein`.
Die Zählweise ist Lesart. `ja` betrifft nur die Frist: dass die Sendung unverändert im Abrufdienst steht, ist vorausgesetzt. -/
def bereitstellungFrist (stundenNachAusstrahlung : Nat) : Wertung :=
  if stundenNachAusstrahlung ≤ 7 * 24 then .ja
  else if stundenNachAusstrahlung ≤ 9 * 24 then .offen
  else .nein

example : bereitstellungFrist (7 * 24) = .ja := by decide
example : bereitstellungFrist (7 * 24 + 1) = .offen := by decide
example : bereitstellungFrist (9 * 24) = .offen := by decide
example : bereitstellungFrist (9 * 24 + 1) = .nein := by decide

/-- § 1 Abs 2: § 3 findet auf Rechte keine Anwendung, die vor dem Inkrafttreten (1. 8. 2001) erworben wurden, sofern die
Vereinbarung nicht nach dem Inkrafttreten verlängert wurde. Tatsachen als Eingaben. -/
def paragraph3Anwendbar (vorInkrafttreten verlaengertNachInkrafttreten : Bool) : Bool :=
  !vorInkrafttreten || verlaengertNachInkrafttreten

example : paragraph3Anwendbar false false = true := by decide
example : paragraph3Anwendbar true false = false := by decide
example : paragraph3Anwendbar true true = true := by decide

/-- Der Rahmen der Geldstrafe nach § 8 Abs 1: 36 000 Euro bis 58 000 Euro, in Cent. Der Rahmen gilt für die Regulierungsbehörde,
die Höhe innerhalb des Rahmens bestimmt sie selbst; das Modell prüft nur, ob ein Betrag im Rahmen liegt. -/
def geldstrafeImRahmen (cent : Nat) : Bool := decide (3600000 ≤ cent ∧ cent ≤ 5800000)

example : geldstrafeImRahmen 3600000 = true := by decide
example : geldstrafeImRahmen 5800000 = true := by decide
example : geldstrafeImRahmen 3599999 = false := by decide
example : geldstrafeImRahmen 5800001 = false := by decide

end AustrianLawLean.FernsehExklG
