import AustrianLawLean.Foerdertransparenz.Fristen

/-!
# NÖ Fördertransparenzgesetz 2025 (NÖ FTG 2025): Mitteilungs-, Vollständigkeits-, Lösch- und Stichtagsfristen

Fassung: RIS, geltende Fassung am 30. Dezember 2026, StF: LGBl. Nr. 19/2026. Das RIS führt die Fassung ab 17. März 2026;
das Datum der Kundmachung im LGBl. ist im Volltext nicht nachgelesen. Modelliert wird der 17. März 2026 als Tag des
Inkrafttretens (§ 20 Abs 1: „mit Ablauf des Tages seiner Kundmachung“). Dokumentnummern: § 11 `LNO40086015`, § 12 `LNO40086016`,
§ 17 `LNO40086021`, § 18 `LNO40086022`, § 20 `LNO40086024`.

Wortlaut, auf den sich die Sätze stützen:
* § 20 Abs 2: „Die Verpflichtungen zur Vornahme von Leistungsmitteilungen betreffend Leistungen gemäß § 4 Abs. 5 Z 1 und 2 sind ab
  28. Februar 2026 und jene gemäß § 4 Abs. 5 Z 3 sind ab 28. August 2026 zu erfüllen.“
* § 12 Abs 1: „Die Mitteilung hat unverzüglich oder, wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen ab der Gewährung
  bzw. ab Aus- oder Rückzahlung der Förderung elektronisch an den Bundesminister für Finanzen […] zu erfolgen.“ Ausgenommen sind
  „Entschädigungen gemäß § 4 Abs. 1 Z 6“ und Daten, die „gemäß § 23 Abs. 1 Z 3 TDBG 2012“ übermittelt werden.
* § 12 Abs 4 und § 11 Abs 3: „bis spätestens 1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“ die
  Vollständigkeit bestätigen.
* § 17 Abs 2: „Personenbezogene Daten, die aufgrund dieses Gesetzes verarbeitet werden, sind – sofern keine rechtliche Verpflichtung
  dem entgegensteht – sieben Jahre nach der Beendigung der vollständigen Abwicklung der Förderung zu löschen.“
* § 18 Abs 2: „spätestens nach Ablauf von sieben Jahren“ (ohne Ausnahme für rechtliche Verpflichtungen).
* § 18 Abs 3: „Protokolldaten sind drei Jahre lang aufzubewahren.“ Satz 2: Abweichung, „in jenem Ausmaß … als der […] Datenbestand
  zulässigerweise früher gelöscht oder länger aufbewahrt wird“.
* § 18 Abs 5: „Eine Veröffentlichung personenbezogener Daten gemäß Abs. 4 ist nach Ablauf von drei Jahren zu löschen.“

## Geltungsbeginn

Die Fassung gilt ab dem 17. März 2026 (RIS, siehe Kopf). Für Tage davor antworten `leistungsmitteilungPflicht` und
`mitteilungRechtzeitigNOe` nicht mit einem Ergebnis, das die Fassung trägt: Der Beginn der Pflicht nach § 20 Abs 2 (28. Februar 2026 für Z 1
und 2) liegt vor dem Inkrafttreten und gibt `offen`; vor dem Pflichtbeginn `nein`. Löschfristen (§ 17 Abs 2, § 18 Abs 2, 3 und 5) hängen am
Ende der Abwicklung oder an der Veröffentlichung, nicht am Inkrafttreten. Die Vollständigkeitserklärung für ein Jahr vor 2026 ist nicht
gerechnet (`none`).

## Geltungsbereich der Sätze

* Die Leistungsmitteilung betrifft die Förderungen nach § 4 Abs 1. Die Kategorien des § 4 Abs 5 (Z 1 Privatwirtschaftsverwaltung,
  Z 2 landesgesetzlich bestimmte Hoheitsverwaltung, Z 3 Rechtsträger unter der Kontrolle des Rechnungshofes) entscheiden über den Beginn
  der Pflicht (§ 20 Abs 2). Ob eine Leistung in eine Kategorie fällt, ist eine Tatfrage; das Modell nimmt sie als Eingabe.
* Die Ausnahmen des § 12 Abs 1 (Entschädigungen; Übermittlung nach § 23 Abs 1 Z 3 TDBG 2012) gehen als eine Eingabe `ausgenommen` ein.

## Rechtsprechung

Wortsuche im RIS am 30. Dezember 2026 (‚NÖ FTG 2025‘ und ‚Fördertransparenz‘ beim VwGH und LVwG, ‚NÖ FTG 2025‘ beim VfGH): keine Treffer. Die Lesarten dieses Moduls sind solche des Modells.

## Annahmen

* Inkrafttreten am 17. März 2026 nach RIS (siehe oben).
* Zählweise: Für Zeiträume in Jahren ist die Zeit vom Jahrestag bis zum nächsten Werktag `offen`
  (siehe `AustrianLawLean.Foerdertransparenz.Fristen`).
* Die drei Jahre des § 18 Abs 5 laufen ab der Veröffentlichung; der Wortlaut nennt keinen Fristbeginn.
* Vor dem 28. Februar bzw. 28. August 2026 besteht nach der Lesart des § 20 Abs 2 keine Pflicht (`nein`).
* Vorausgesetzt ist eine Förderung nach § 4; die Ausschlüsse des § 4 Abs 6 sind nicht geprüft.
* § 18 Abs 2 spricht von den Daten ‚nach Abs. 3‘; `hoechstfristDaten` meint diese Daten.
* Der Beginn der sieben Jahre des § 18 Abs 2 ist nicht genannt; der Aufrufer gibt ihn an (in der Regel wie § 17 Abs 2: Ende der Abwicklung).
* Der Beginn der drei Jahre des § 18 Abs 3 (Protokolldaten) ist nicht genannt; der Aufrufer gibt ihn an (Entstehen des Protokolls).

## Nicht modelliert

* § 4 (Begriffe, Förderarten), § 5 (Leistungsempfängerin), § 6 (Leistungsverpflichtete), § 7 (leistungsdefinierende Stellen), § 8 bis
  § 10 (leistende Stellen, Abfrageberechtigte, Rechtsträger): Zuständigkeiten und Begriffe, keine Frist.
* § 11 Abs 1 und 2 (Leistungsangebote): Abfrage vor Erlassung eines Programms und Erfassung „ehestmöglich“ (keine Zahl).
* § 12 Abs 2 und 3: Datensätze nach dem TDBG 2012 (Bundesrecht, nicht geprüft); die Richtigstellung „bis zum Ablauf des Monats“ (eine
  Monatsfrist, nicht gerechnet).
* § 13 (Transparenzportalabfrage vor Gewährung): keine Frist, nur „vor Gewährung“.
* § 14 und § 15 (Förderbericht, Gemeindeförderbericht): jährlich, ab 2026; der Wortlaut nennt keinen Termin für die Veröffentlichung.
* § 16 (Verarbeitung besonderer Daten, Datenkategorien), § 17 Abs 1 (Berichtigung „unverzüglich“), § 18 Abs 1 und 4 (Kategorien,
  Veröffentlichung im Internet als Befugnis); die Abweichung des § 18 Abs 3 Satz 2 „länger aufbewahrt“ ist keine Ausnahme von der Pflicht.
* § 19 (Verweise auf Bundesrecht in der dort genannten Fassung): nur als Grundlage, nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.NOeFTG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Foerdertransparenz.Fristen

/-- Die Kategorien des § 4 Abs 5 (Geltungsbereich der Leistungsmitteilung). -/
inductive Geltungsbereich where
  /-- § 4 Abs 5 Z 1: Förderungen im Bereich der Privatwirtschaftsverwaltung des Landes. -/
  | privatwirtschaft
  /-- § 4 Abs 5 Z 2: Förderungen im Bereich der landesgesetzlich bestimmten Hoheitsverwaltung. -/
  | hoheitlich
  /-- § 4 Abs 5 Z 3: Förderungen aus Landesmitteln, abgewickelt von Rechtsträgern unter der Kontrolle des Rechnungshofes. -/
  | rechnungshofRechtstraeger
  deriving DecidableEq, Repr

/-- Inkrafttreten (§ 20 Abs 1; RIS-Fassung ab diesem Tag, siehe Kopf). -/
def inKrafttreten : Datum := ⟨2026, 3, 17⟩

/-- Beginn der Pflicht zur Leistungsmitteilung nach § 20 Abs 2 je Kategorie. -/
def pflichtBeginn : Geltungsbereich → Datum
  | .privatwirtschaft => ⟨2026, 2, 28⟩
  | .hoheitlich => ⟨2026, 2, 28⟩
  | .rechnungshofRechtstraeger => ⟨2026, 8, 28⟩

/-- Zeitlicher Teil der Pflicht: `nein` vor dem Beginn; `offen` zwischen dem Beginn und dem Inkrafttreten (der Wortlaut beginnt die Pflicht
    vor dem Inkrafttreten; ob sie davor gilt, ist nicht geregelt); sonst `ja`. -/
def zeitlichePflicht (g : Geltungsbereich) (t : Datum) : Wertung :=
  if t.toTag < (pflichtBeginn g).toTag then .nein
  else if t.toTag < inKrafttreten.toTag then .offen
  else .ja

/-- Besteht am Tag `t` die Pflicht zur Leistungsmitteilung für die Kategorie `g` (§ 20 Abs 2 mit § 20 Abs 1)? Die Eingabe `ausgenommen` ist
    eine Entschädigung nach § 4 Abs 1 Z 6 oder eine Übermittlung nach § 23 Abs 1 Z 3 TDBG 2012 (der Aufrufer fasst sie zusammen): `ja` schließt
    die Pflicht aus (`nein`); `offen` bleibt `offen`, außer die Zeit schließt sie schon aus. -/
def leistungsmitteilungPflicht (g : Geltungsbereich) (t : Datum) (ausgenommen : Wertung) : Wertung :=
  match ausgenommen with
  | .ja => .nein
  | .nein => zeitlichePflicht g t
  | .offen => match zeitlichePflicht g t with
    | .nein => .nein
    | _ => .offen

/-- Rechtzeitigkeit der Leistungsmitteilung nach § 12 Abs 1 (14 Tage ab Gewährung bzw. Aus- oder Rückzahlung). `none`: keine Pflicht
    (`leistungsmitteilungPflicht` ist `nein`), also auch keine Verspätung. `offen`, wenn die Pflicht offen ist; sonst
    `mitteilungRechtzeitig` des gemeinsamen Moduls. -/
def mitteilungRechtzeitigNOe (g : Geltungsbereich) (ereignis meldung : Datum) (ausgenommen unverzueglich : Wertung) : Option Wertung :=
  match leistungsmitteilungPflicht g ereignis ausgenommen with
  | .nein => none
  | .offen => some .offen
  | .ja => some (mitteilungRechtzeitig ereignis meldung unverzueglich)

/-- Vollständigkeitserklärung für das Kalenderjahr `jahr`: § 12 Abs 4 (Mitteilungen) und § 11 Abs 3 (Leistungsangebote), beide bis 1. März
    des Folgejahres. Für Jahre vor 2026 gibt es keine Frist, die das Gesetz in Kraft gesetzt hat: `none`. -/
def vollstaendigkeitNOe (jahr : Nat) : Option Ende :=
  if jahr < 2026 then none else some (vollstaendigkeitEnde jahr)

/-- Löschung personenbezogener Daten nach § 17 Abs 2: sieben Jahre nach der Beendigung der vollständigen Abwicklung. `ausnahme` ist eine
    rechtliche Verpflichtung, die dem entgegensteht (Wertung). -/
def loeschungNachAbwicklung (beendet heute : Datum) (ausnahme : Wertung) : Wertung :=
  loeschpflichtFaellig beendet heute 7 ausnahme

/-- Höchstfrist nach § 18 Abs 2 („spätestens nach Ablauf von sieben Jahren“). Der Wortlaut kennt keine Ausnahme für rechtliche Verpflichtungen;
    `beginn` ist die Eingabe des Aufrufers (nicht genannt, siehe Kopf). Früheres Löschen („sobald … nicht mehr benötigt“) wird nicht gerechnet. -/
def hoechstfristDaten (beginn heute : Datum) : Wertung :=
  hoechstfristUeberschritten beginn heute 7 .nein

/-- Aufbewahrung der Protokolldaten nach § 18 Abs 3: drei Jahre (Beginn: Eingabe `gespeichert`). `frueherLoeschbar` ist der Satz „zulässigerweise
    früher gelöscht“; ein längeres Aufbewahren ist keine Abweichung von der Pflicht. -/
def protokollAufbewahrung (gespeichert heute : Datum) (frueherLoeschbar : Wertung) : Wertung :=
  aufbewahrungPflicht gespeichert heute 3 frueherLoeschbar

/-- Löschung einer Veröffentlichung personenbezogener Daten nach § 18 Abs 5: drei Jahre nach der Veröffentlichung. -/
def loeschungVeroeffentlichung (veroeffentlicht heute : Datum) : Wertung :=
  loeschpflichtFaellig veroeffentlicht heute 3 .nein

/-! ## Beispiele und Gegenbeispiele -/

/-- Die Pflicht für Z 1 und Z 2 beginnt am 28. Februar 2026 und gilt ab dem Inkrafttreten (17. März 2026); für Z 3 erst am 28. August 2026. -/
example : leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 2, 27⟩ .nein = .nein := by decide +kernel
example : leistungsmitteilungPflicht .hoheitlich ⟨2026, 3, 1⟩ .nein = .offen := by decide +kernel
example : leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 3, 17⟩ .nein = .ja := by decide +kernel
example : leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 3, 17⟩ .ja = .nein := by decide +kernel
example : leistungsmitteilungPflicht .rechnungshofRechtstraeger ⟨2026, 8, 27⟩ .nein = .nein := by decide +kernel
example : leistungsmitteilungPflicht .rechnungshofRechtstraeger ⟨2026, 8, 28⟩ .nein = .ja := by decide +kernel

/-- Ereignis am Dienstag, 1. September 2026: 14 Tage, Ende am 15. September. Ein Ereignis vor dem Inkrafttreten ist `offen`; für eine
    Entschädigung und für Z 3 vor dem 28. August 2026 gibt es keine Pflicht (`none`). -/
example : mitteilungRechtzeitigNOe .privatwirtschaft ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ .nein .offen = some .nein := by decide +kernel
example : mitteilungRechtzeitigNOe .privatwirtschaft ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ .nein .ja = some .ja := by decide +kernel
example : mitteilungRechtzeitigNOe .privatwirtschaft ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ .nein .offen = some .offen := by decide +kernel
example : mitteilungRechtzeitigNOe .privatwirtschaft ⟨2026, 3, 1⟩ ⟨2026, 3, 2⟩ .nein .ja = some .offen := by decide +kernel
example : mitteilungRechtzeitigNOe .privatwirtschaft ⟨2026, 9, 1⟩ ⟨2026, 10, 30⟩ .ja .ja = none := by decide +kernel
example : mitteilungRechtzeitigNOe .rechnungshofRechtstraeger ⟨2026, 4, 1⟩ ⟨2026, 5, 1⟩ .nein .ja = none := by decide +kernel

/-- Die Vollständigkeitserklärung für 2026 ist bis 1. März 2027 abzugeben (ein Montag); für 2025 gibt es keine Frist nach diesem Gesetz. -/
example : vollstaendigkeitNOe 2026 = some (Ende.am (AVG.Fristen.tagNr 2027 3 1)) := by decide +kernel
example : vollstaendigkeitNOe 2025 = none := by decide +kernel

/-- Löschung sieben Jahre nach dem 1. Juni 2026: am 31. Mai 2033 noch nicht, am 2. Juni 2033 ja (ohne Ausnahme). -/
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 5, 31⟩ .nein = .nein := by decide +kernel
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .nein = .ja := by decide +kernel
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .ja = .nein := by decide +kernel

/-- Höchstfrist nach § 18 Abs 2: am 2. Juni 2033 überschritten, am 31. Mai 2033 nicht. -/
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2033, 5, 31⟩ = .nein := by decide +kernel
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ = .ja := by decide +kernel

/-- Protokolldaten, die am 1. Juni 2026 entstanden: am 31. Mai 2029 noch aufzubewahren, am 1. Juni 2029 `offen`, am 2. Juni 2029 nicht mehr (ohne Abweichung). -/
example : protokollAufbewahrung ⟨2026, 6, 1⟩ ⟨2029, 5, 31⟩ .nein = .ja := by decide +kernel
example : protokollAufbewahrung ⟨2026, 6, 1⟩ ⟨2029, 6, 1⟩ .nein = .offen := by decide +kernel
example : protokollAufbewahrung ⟨2026, 6, 1⟩ ⟨2029, 6, 2⟩ .nein = .nein := by decide +kernel
example : protokollAufbewahrung ⟨2026, 6, 1⟩ ⟨2029, 5, 31⟩ .ja = .nein := by decide +kernel

/-- Veröffentlichung am 1. Juni 2026: Löschung am 2. Juni 2029 fällig (nach Ablauf von drei Jahren). -/
example : loeschungVeroeffentlichung ⟨2026, 6, 1⟩ ⟨2029, 6, 2⟩ = .ja := by decide +kernel
example : loeschungVeroeffentlichung ⟨2026, 6, 1⟩ ⟨2029, 5, 31⟩ = .nein := by decide +kernel

end AustrianLawLean.NOeFTG.Fristen
