import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Straßengesetz 1991: Rückübereignung (§ 38)

Fassung: RIS, Landesrecht Oberösterreich, Stichtag 24. Dezember 2026 (CC BY 4.0), Gesetzesnummer 10000313. Geltendes Dokument: § 38 `LOO40024705`
(gültig ab 1. 2. 2024, LGBl. Nr. 13/2024).
Zitate (RIS, Landesrecht Oberösterreich, Gesetzesnummer 10000313):
* **§ 38 Abs 1:** „Wird der Gegenstand der Enteignung ganz oder zum Teil nicht für den Enteignungszweck verwendet, so kann der Enteignete die bescheidmäßige Rückübereignung des Gegenstandes der Enteignung bzw. dessen Teiles nach Ablauf von sechs Jahren ab Rechtskraft des Enteignungsbescheides bei der Behörde beantragen.“
* **§ 38 Abs 2:** „Der Anspruch auf Rückübereignung ist vererblich und veräußerlich; er erlischt, wenn er nicht binnen eines Jahres ab nachweislicher Aufforderung durch die Straßenverwaltung bei der Behörde geltend gemacht wird, spätestens jedoch zehn Jahre nach Rechtskraft des Enteignungsbescheides.“
* **§ 38 Abs 3:** „Macht die Straßenverwaltung glaubhaft, daß sie an der bislang nicht entsprechenden Verwendung des Gegenstandes der Enteignung kein Verschulden trifft und die entsprechende Verwendung unmittelbar bevorsteht oder zumindest in absehbarer Zeit erfolgen wird, so hat die Behörde der Straßenverwaltung eine angemessene Ausführungsfrist zu bestimmen und das Rückübereignungsverfahren einstweilen auszusetzen. Bei Einhaltung der gesetzten Frist ist der Antrag auf Rückübereignung abzuweisen.“
* **§ 38 Abs 5:** „Bis zum Erlöschen des Rückübereignungsanspruches ist die Veräußerung des Gegenstandes der Enteignung durch die Straßenverwaltung unzulässig, es sei denn, der Berechtigte hätte auf seinen Rückübereignungsanspruch schriftlich verzichtet. Eine entgegen dieser Bestimmung vorgenommene Veräußerung ist rechtsunwirksam.“
* **§ 38 Abs 6:** „Bei der Bestimmung der Höhe dieses Rückersatzes sind wertvermindernde und werterhöhende Maßnahmen am Gegenstand der Enteignung zu berücksichtigen; der zu leistende Betrag darf die dem Enteigneten geleistete Entschädigungssumme jedoch nicht übersteigen.“

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

VwGH-Rechtssätze, RIS-Normsuche vom 24. 12. 2026 (`LStG OÖ 1991 §38`): 1 Treffer (Ro 2014/05/0086, ECLI:AT:VWGH:2016:RO2014050086.J01). Er nennt das Enteignungsverfahren im Zusammenhang mit der Oö. Bauordnung und
sagt nichts zu den Fristen der Rückübereignung. Zur Frage der frühen Aufforderung ist damit kein Rechtssatz gefunden. VfGH nicht abgefragt.
* **OGH RS0118137** (`ECLI:AT:OGH0002:2003:RS0118137`, 3 Ob 310/02p, Entscheidungstext gelesen; Abs 6 in der Fassung LGBl. Nr. 82/1997):
  Die Wertänderung beim Rückersatz ist nicht in einem noch anhängigen Verfahren zur Neufestsetzung der Enteignungsentschädigung zu
  berücksichtigen; sie »bezieht sich ja auf nach der Enteignung eingetretene Umstände«. Die damals zugelassene gerichtliche
  Festsetzung des Rückersatzes (Abs 7) steht im geltenden Wortlaut nicht; das Modell rechnet sie nicht.

## Fristende an freien Tagen

Die Jahres- und die Zehnjahresfrist des § 38 Abs 2 sind Erklärungsfristen (der Antrag muss bei der Behörde geltend gemacht sein) und materiellrechtlich, weil der Anspruch mit ihnen erlischt. Nach VwGH 95/18/0786 gilt für materiellrechtliche Fristen nicht § 33 Abs 2 AVG, wohl aber Art 5
EuFrÜb (`Grundlagen.Fristende`, `Regel.zivilrecht`); keine Entscheidung zu diesem Gesetz. `offen` bleiben der Karfreitag und der
24. Dezember.

## Geltungsbeginn

`antrag` sagt `none` für eine Rechtskraft des Enteignungsbescheides vor dem 1. 2. 2024 (frühere Fassungen ab 1. 8. 1991, 24. 7. 1997 und
1. 7. 2008). Die Fassung 24. 7. 1997 bis 30. 6. 2008 (`LOO12008000`) ließ den Antrag schon nach **drei** statt sechs Jahren zu. Ob die
geltende Fassung für Enteignungen davor gilt, ist nicht geprüft. § 40 Abs 7 erstreckt § 38 auf Enteignungen und Grundeinlösen vor dem
1. 8. 1991 mit Fristbeginn an diesem Tag; diese Fälle rechnet das Modell nicht.

## Spannungen

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):
* **Aufforderung vor dem sechsten Jahr:** Abs 1 lässt den Antrag erst „nach Ablauf von sechs Jahren“ zu, Abs 2 lässt den Anspruch erlöschen, wenn er nicht „binnen eines Jahres ab nachweislicher Aufforderung“ geltend gemacht wird, und nennt keinen frühesten Zeitpunkt der Aufforderung. Fordert die Straßenverwaltung früh auf, endet die Jahresfrist vor dem ersten Antragstag (`fruehe_aufforderung_laeuft_vor_antragsrecht_ab`). Ob eine solche Aufforderung die Frist überhaupt auslöst, sagt das Gesetz nicht; `antrag` rechnet sie dann als `offen`.

## Befunde

* **Eine frühe Aufforderung kann den Anspruch vor dem ersten Antragstag erlöschen lassen (`fruehe_aufforderung_laeuft_vor_antragsrecht_ab`):** Liegt die Aufforderung höchstens fünf Jahre nach der Rechtskraft, liegt das Ende ihrer Jahresfrist nicht nach dem Ende der Sechsjahresfrist; zwischen dem sechsten und dem zehnten Jahr antwortet das Modell dort `offen`.
* **Zehn Jahre sind die äußerste Grenze (`nach_zehn_jahren_erloschen`).**

## Nicht modelliert

* @nicht-modelliert 10000313/p38/abs4: Rechte der Nebenberechtigten (drei Monate), in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 10000313/p38/abs7: Wirkung der Rechtskraft und Grundbuch, in diesem Paket nicht modelliert (mit Eingaben darstellbar, Folgearbeit)
* @nicht-modelliert 10000313/p38/abs1/satz2: Verweis auf das Enteignungsverfahren für die Entscheidung über den Antrag, nicht gerechnet
* @nicht-modelliert 10000313/p38/abs6/satz1: Spruchbestandteil des Rückübereignungsbescheides ohne eigene Voraussetzung oder Rechtsfolge zum Rechnen
* @nicht-modelliert 10000313/p38/abs6/satz6: Ratenzahlung bei unbilligen Härten; Härte und Raten sind Entscheidung im Einzelfall
* @nicht-modelliert 10000313/p38/abs6/satz7-8: Novellenvermerk des RIS (‚Anm‘), kein Normtext
* § 38 Abs 4 (Nebenberechtigte, drei Monate), Abs 7 (Wirkung der Rechtskraft).
* § 35 bis § 37 (Enteignung und Entschädigung), § 38a.
-/

-- Modultabelle: § 38 Oö. Straßengesetz 1991 (Rückübereignung: Sechs-, Ein- und Zehnjahresfrist, Veräußerungsverbot, Rückersatz) | `fruehe_aufforderung_laeuft_vor_antragsrecht_ab`, `nach_zehn_jahren_erloschen`

namespace AustrianLawLean.OoeStrG.Enteignung

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.Grundlagen.Fristende (Fristkalender Regel Ende)

/-- Ab diesem Tag gilt die modellierte Fassung (1. 2. 2024, siehe `## Geltungsbeginn`). -/
def giltAb : Datum := ⟨2024, 2, 1⟩

/-- Ist `tag` innerhalb der Frist mit dem rechnerischen Ende `ende`? Materiellrechtliche Frist, vor deren Ablauf zu handeln ist
    (siehe `## Fristende an freien Tagen`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt nach Art 5 EuFrÜb auf den nächsten
    Werktag (VwGH 95/18/0786). `offen` bleiben der Karfreitag (Notifikation offen) und der 24. Dezember (§ 33 Abs 2 AVG nennt ihn, Art 5
    nicht). -/
def bisEnde (k : Fristkalender) (ende : Datum) (tag : Datum) : Wertung :=
  if tag.jahr < 2000 then .ja -- liegt vor jedem Fristende; `Datum.toTag` zählt erst ab 2000
  else (Ende.aus (Regel.zivilrecht.ende k ende.toTag).frueh (Regel.avg33.ende k ende.toTag).spaet).rechtzeitig tag.toTag

/-- Sind die sechs Jahre seit der Rechtskraft abgelaufen (§ 38 Abs 1)? Der Jahrestag selbst zählt noch zur Frist (Zählweise nach § 902
    Abs 2 ABGB, analog). -/
def sechsJahreAbgelaufen (rechtskraft tag : Datum) : Bool := (rechtskraft.plusJahre 6).lt tag

/-- Ergebnis eines Antrags auf Rückübereignung. -/
inductive Antrag where
  /-- Alle Fristen sind gewahrt und der Gegenstand wird nicht (ganz) zweckgemäß verwendet. -/
  | zulaessig
  /-- Die sechs Jahre sind noch nicht um. -/
  | verfrueht
  /-- Der Anspruch ist erloschen. -/
  | erloschen
  /-- Der Gegenstand wird für den Enteignungszweck verwendet. -/
  | keinAnspruch
  /-- Der Antrag ist abzuweisen: Die Ausführungsfrist des Abs 3 wurde eingehalten. -/
  | abzuweisen
  /-- Das Verfahren ist einstweilen ausgesetzt: Die Ausführungsfrist läuft (Abs 3 Satz 1). -/
  | ausgesetzt
  /-- Das Ergebnis steht nicht fest. -/
  | offen
  deriving DecidableEq, Repr

/-- Der Stand einer nach § 38 Abs 3 gesetzten Ausführungsfrist. -/
inductive Ausfuehrungsfrist where
  /-- Keine Frist gesetzt. -/
  | keine
  /-- Die Frist läuft; das Verfahren ist ausgesetzt. -/
  | laeuft
  /-- Die Frist wurde eingehalten. -/
  | eingehalten
  /-- Die Frist wurde versäumt. -/
  | versaeumt
  deriving DecidableEq, Repr

/-- **§ 38 Abs 1 bis 3**: Antrag am Tag `tag` bei Rechtskraft `rechtskraft`, mit dem Tag einer nachweislichen Aufforderung
    (`aufforderung`, `none`: keine), der Tatsache, ob der Gegenstand (ganz oder zum Teil) nicht zweckgemäß verwendet wird, und
    dem Stand einer nach Abs 3 gesetzten Ausführungsfrist (`frist`; solange sie läuft, ist das Verfahren auszusetzen). `none`, wenn die Rechtskraft vor dem Geltungsbeginn der Fassung liegt
    (siehe `## Geltungsbeginn`). Feststehend schlägt offen: Verwendung, Ausführungsfrist, sechs und zehn Jahre werden vor der
    Jahresfrist ausgewertet.
    **Lesart:** Eine laufende Ausführungsfrist gibt `ausgesetzt` auch dann, wenn die sechs Jahre noch nicht abgelaufen sind.
    @key 10000313/p38/abs1
    @key 10000313/p38/abs3/satz1
    @key 10000313/p38/abs3/satz2
    @key 10000313/p38/abs2 -/
def antrag (k : Fristkalender) (rechtskraft tag : Datum) (aufforderung : Option Datum) (nichtZweckgemaess : Bool) (frist : Ausfuehrungsfrist) :
    Option Antrag :=
  if rechtskraft.lt giltAb then none
  else some <|
    if !nichtZweckgemaess then .keinAnspruch
    else if frist == .eingehalten then .abzuweisen
    else if frist == .laeuft then .ausgesetzt
    else if bisEnde k (rechtskraft.plusJahre 10) tag == .nein then .erloschen
    else if !sechsJahreAbgelaufen rechtskraft tag then .verfrueht
    else match aufforderung with
      | none => if bisEnde k (rechtskraft.plusJahre 10) tag == .ja then .zulaessig else .offen
      | some a =>
        if (a.plusJahre 1).le (rechtskraft.plusJahre 6) then .offen
        else match Wertung.und (bisEnde k (a.plusJahre 1) tag) (bisEnde k (rechtskraft.plusJahre 10) tag) with
          | .ja => .zulaessig
          | .nein => .erloschen
          | .offen => .offen

/-- **§ 38 Abs 5 Satz 1 und 2**: Steht das Veräußerungsverbot der Straßenverwaltung nicht entgegen? Vor dem Erlöschen nur bei
    schriftlichem Verzicht des Berechtigten; sonst ist die Veräußerung rechtsunwirksam. Andere Unwirksamkeitsgründe prüft die
    Funktion nicht.
    @key 10000313/p38/abs5/satz1
    @key 10000313/p38/abs5/satz2 -/
def keinVeraeusserungsverbot (anspruchErloschen schriftlicherVerzicht : Bool) : Bool := anspruchErloschen || schriftlicherVerzicht

/-- **§ 38 Abs 5 Satz 3**: Volle Genugtuung der Straßenverwaltung nach diesem Satz: nur für einen gutgläubigen Erwerber, dem durch eine
    nach Satz 1 und 2 unwirksame Veräußerung ein Schaden entsteht. `false` sagt nichts über andere Anspruchsgrundlagen.
    @key 10000313/p38/abs5/satz3 -/
def genugtuungNachAbs5 (anspruchErloschen schriftlicherVerzicht gutglaeubig schaden : Bool) : Bool :=
  !keinVeraeusserungsverbot anspruchErloschen schriftlicherVerzicht && gutglaeubig && schaden

/-- **§ 38 Abs 6 Satz 2 bis 5**: Der Rückersatz: die nach den Wertminderungen und -erhöhungen durch Maßnahmen bereinigte Entschädigung
    (`bereinigtCent`), dazu die Werterhöhungen aus dem Wegfall von Rechten ehemaliger Nebenberechtigter (Satz 3) und die sonstigen
    Entschädigungen, die zum Ausgleich wegfallender Nachteile geleistet wurden (Satz 4), zusammen höchstens die dem Enteigneten
    geleistete Entschädigung (Satz 2). Gezogene Nutzungen und Zinsen sind keine Eingabe (Satz 5). Beträge in Cent.
    **Lesart:** Die Obergrenze gilt für den ganzen zu leistenden Betrag, also auch für die Posten der Sätze 3 und 4.
    @key 10000313/p38/abs6/satz2
    @key 10000313/p38/abs6/satz3
    @key 10000313/p38/abs6/satz4
    @key 10000313/p38/abs6/satz5 -/
def rueckersatzCent (entschaedigungCent bereinigtCent nebenrechteCent ausgleichCent : Nat) : Nat :=
  min (bereinigtCent + nebenrechteCent + ausgleichCent) entschaedigungCent

/-- **Frühe Aufforderung:** Wird höchstens fünf Jahre nach der Rechtskraft aufgefordert, ist ein Antrag nach Ablauf der sechs
    Jahre nicht mehr als `zulaessig` und auch nicht als `erloschen` beurteilbar (vorausgesetzt, die anderen Ausschlüsse liegen nicht vor). -/
theorem fruehe_aufforderung_laeuft_vor_antragsrecht_ab (k : Fristkalender) (rk tag a : Datum) (h0 : rk.lt giltAb = false)
    (h1 : (a.plusJahre 1).le (rk.plusJahre 6) = true) (h2 : sechsJahreAbgelaufen rk tag = true)
    (h3 : bisEnde k (rk.plusJahre 10) tag ≠ .nein) : antrag k rk tag (some a) true .keine = some .offen := by
  simp [antrag, h0, h1, h2, h3]

/-- **Nach zehn Jahren ist der Anspruch erloschen**, mit oder ohne Aufforderung (ab dem Tag nach dem spätesten möglichen Ende). -/
theorem nach_zehn_jahren_erloschen (k : Fristkalender) (rk tag : Datum) (auf : Option Datum) (h0 : rk.lt giltAb = false)
    (h : bisEnde k (rk.plusJahre 10) tag = .nein) : antrag k rk tag auf true .keine = some .erloschen := by
  simp [antrag, h0, h]

/-- **Veräußert die Straßenverwaltung vor dem Erlöschen ohne Verzicht, ist das unwirksam** (Entfaltung der Definition). -/
theorem veraeusserung_ohne_verzicht_unwirksam : keinVeraeusserungsverbot false false = false := rfl

/-- **Der Rückersatz übersteigt die Entschädigung nie.** -/
theorem rueckersatz_le (e b n a : Nat) : rueckersatzCent e b n a ≤ e := by simp [rueckersatzCent]; omega

/-- Kalender ohne Feiertage für die Beispiele. -/
def beispielKalender : Fristkalender := {}

example : antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2031, 3, 10⟩ none true .keine = some .verfrueht := by decide +kernel
example : antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2031, 3, 11⟩ none true .keine = some .zulaessig := by decide +kernel
example : antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2035, 3, 13⟩ none true .keine = some .erloschen := by decide +kernel
example : antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2031, 4, 1⟩ (some ⟨2026, 1, 1⟩) true .keine = some .offen := by decide +kernel
example : antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2032, 6, 1⟩ (some ⟨2031, 6, 1⟩) true .keine = some .zulaessig := by decide +kernel
example : antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2033, 6, 1⟩ (some ⟨2031, 6, 1⟩) true .keine = some .erloschen := by decide +kernel
example : antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2032, 1, 1⟩ none false .keine = some .keinAnspruch ∧
    antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2032, 1, 1⟩ none true .eingehalten = some .abzuweisen ∧
    antrag beispielKalender ⟨2024, 1, 31⟩ ⟨2032, 1, 1⟩ none true .keine = none := by decide +kernel
-- Zehn Jahre enden am Samstag, 10. 3. 2035: Montag, der 12., genügt, der Dienstag nicht (Art 5 EuFrÜb).
example : antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2035, 3, 12⟩ none true .keine = some .zulaessig := by decide +kernel
-- Werktag: das Ende selbst gilt noch, der Folgetag nicht. Heiliger Abend 2035 als Ende: am 25. offen.
example : antrag beispielKalender ⟨2025, 3, 8⟩ ⟨2035, 3, 8⟩ none true .keine = some .zulaessig ∧
    antrag beispielKalender ⟨2025, 3, 8⟩ ⟨2035, 3, 9⟩ none true .keine = some .erloschen ∧
    antrag beispielKalender ⟨2025, 12, 24⟩ ⟨2035, 12, 25⟩ none true .keine = some .offen := by decide +kernel
-- Karfreitag, 11. 4. 2036, als Ende der zehn Jahre: am Dienstag nach Ostern offen.
open AustrianLawLean.Grundlagen.Fristende in
example : antrag argKalender ⟨2026, 4, 11⟩ ⟨2036, 4, 15⟩ none true .keine = some .offen ∧
    antrag argKalender ⟨2026, 4, 11⟩ ⟨2036, 4, 16⟩ none true .keine = some .erloschen := by decide +kernel
example : antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2032, 1, 1⟩ none true .laeuft = some .ausgesetzt ∧
    antrag beispielKalender ⟨2025, 3, 10⟩ ⟨2032, 1, 1⟩ none true .versaeumt = some .zulaessig := by decide +kernel
example : keinVeraeusserungsverbot true false = true ∧ keinVeraeusserungsverbot false true = true ∧
    rueckersatzCent 1000 1500 0 0 = 1000 ∧ rueckersatzCent 1000 700 0 0 = 700 ∧ rueckersatzCent 1000 700 100 50 = 850 ∧
    rueckersatzCent 1000 700 300 100 = 1000 := by decide
example : genugtuungNachAbs5 false false true true = true ∧ genugtuungNachAbs5 false false false true = false ∧
    genugtuungNachAbs5 false false true false = false ∧ genugtuungNachAbs5 true false true true = false ∧
    genugtuungNachAbs5 false true true true = false := by decide

-- Ein Tag vor 2000 liegt vor jedem Fristende, das das Modul rechnet.
example : bisEnde beispielKalender ⟨2025, 1, 1⟩ ⟨1999, 12, 31⟩ = .ja := by decide +kernel

end AustrianLawLean.OoeStrG.Enteignung
