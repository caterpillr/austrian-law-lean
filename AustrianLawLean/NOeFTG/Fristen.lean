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
  bzw. ab Aus- oder Rückzahlung der Förderung elektronisch an den Bundesminister für Finanzen […] zu erfolgen.“
* § 12 Abs 4 und § 11 Abs 3: „bis spätestens 1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“ die
  Vollständigkeit bestätigen.
* § 17 Abs 2: „Personenbezogene Daten, die aufgrund dieses Gesetzes verarbeitet werden, sind – sofern keine rechtliche Verpflichtung
  dem entgegensteht – sieben Jahre nach der Beendigung der vollständigen Abwicklung der Förderung zu löschen.“
* § 18 Abs 5: „Eine Veröffentlichung personenbezogener Daten gemäß Abs. 4 ist nach Ablauf von drei Jahren zu löschen.“

## Geltungsbeginn

Die Fassung gilt ab dem 17. März 2026 (RIS, siehe Kopf). Für Tage davor antworten `leistungsmitteilungPflicht` und `mitteilungRechtzeitigNOe`
nicht mit einem Ergebnis, das die Fassung trägt: Der Beginn der Pflicht nach § 20 Abs 2 (28. Februar 2026 für Z 1 und 2) liegt vor dem
Inkrafttreten und gibt `offen`; vor dem Pflichtbeginn `nein`. Löschfristen (§ 17 Abs 2, § 18 Abs 2, 3 und 5) hängen am Ende der
Abwicklung oder an der Veröffentlichung, nicht am Inkrafttreten; für Vorgänge vor dem Inkrafttreten gibt es keine Vorgängerfassung im RIS
nachzulesen (die Fassung ist neu, `LNO40086015` bis `LNO40086024` seit 17. 3. 2026).

## Geltungsbereich der Sätze

* Die Leistungsmitteilung betrifft die Förderungen nach § 4 Abs 1. Die Kategorien des § 4 Abs 5 (Z 1 Privatwirtschaftsverwaltung,
  Z 2 landesgesetzlich bestimmte Hoheitsverwaltung, Z 3 Rechtsträger unter der Kontrolle des Rechnungshofes) entscheiden über den
  Beginn der Pflicht (§ 20 Abs 2). Ob eine Leistung in eine Kategorie fällt, ist eine Tatfrage; das Modell nimmt sie als Eingabe.
* Die Meldefrist (§ 12 Abs 1) und die Vollständigkeitserklärung (§ 12 Abs 4, § 11 Abs 3) gelten nur, wo die Pflicht gilt.

## Annahmen

* Inkrafttreten am 17. März 2026 nach RIS (siehe oben). Für Tage vor diesem Tag, aber nach dem Pflichtbeginn, antwortet das Modell
  `offen`: Der Wortlaut lässt die Pflicht vor dem Inkrafttreten beginnen, das Gesetz selbst gilt dann noch nicht.
* Löschung nach Jahren als Jahrestag (Datum.plusJahre); siehe `AustrianLawLean.Foerdertransparenz.Fristen`.
* Der Beginn der Drei-Jahres-Frist des § 18 Abs 5 ist der Tag der Veröffentlichung: Der Wortlaut nennt keinen anderen.

## Nicht modelliert

* § 4 (Begriffe, Förderarten), § 5 (Leistungsempfängerin), § 6 (Leistungsverpflichtete), § 7 (leistungsdefinierende Stellen), § 8 bis
  § 10 (leistende Stellen, Abfrageberechtigte, Rechtsträger): Zuständigkeiten und Begriffe, keine Frist.
* § 11 Abs 1 und 2 (Leistungsangebote): Abfrage vor Erlassung eines Programms und Erfassung „ehestmöglich“ (keine Zahl).
* § 12 Abs 2 und 3: Datensätze nach dem TDBG 2012 (Bundesrecht, nicht geprüft); die Richtigstellung „bis zum Ablauf des Monats“ (eine
  Monatsfrist, nicht gerechnet).
* § 13 (Transparenzportalabfrage vor Gewährung): keine Frist, nur „vor Gewährung“.
* § 14 und § 15 (Förderbericht, Gemeindeförderbericht): jährlich, ab 2026; der Wortlaut nennt keinen Termin für die Veröffentlichung.
* § 16 (Verarbeitung besonderer Daten, Datenkategorien), § 17 Abs 1 (Berichtigung „unverzüglich“), § 18 Abs 1 bis 4 (Kategorien,
  Protokoll-Abweichung, Veröffentlichung im Internet als Befugnis).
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

/-- Besteht am Tag `t` die Pflicht zur Leistungsmitteilung für die Kategorie `g` (§ 20 Abs 2 mit § 20 Abs 1)? `nein` vor dem Beginn;
    `offen` zwischen dem Beginn und dem Inkrafttreten (der Wortlaut beginnt die Pflicht vor dem Inkrafttreten; ob sie davor gilt, ist nicht
    geregelt); sonst `ja`. Die Tatfrage, ob eine Förderung in die Kategorie fällt, ist nicht hier. -/
def leistungsmitteilungPflicht (g : Geltungsbereich) (t : Datum) : Wertung :=
  if t.toTag < (pflichtBeginn g).toTag then .nein
  else if t.toTag < inKrafttreten.toTag then .offen
  else .ja

/-- Rechtzeitigkeit der Leistungsmitteilung nach § 12 Abs 1 (14 Tage ab Gewährung bzw. Aus- oder Rückzahlung; unverzüglich ist das
    Maß, 14 Tage die äußerste Grenze). Siehe `mitteilungRechtzeitig` im gemeinsamen Modul. -/
def mitteilungRechtzeitigNOe (ereignis meldung : Datum) (unverzueglich : Wertung) : Wertung :=
  mitteilungRechtzeitig ereignis meldung unverzueglich

/-- Vollständigkeitserklärung für das Kalenderjahr `jahr`: § 12 Abs 4 (Mitteilungen) und § 11 Abs 3 (Leistungsangebote), beide bis 1. März
    des Folgejahres. -/
def vollstaendigkeitNOe (jahr : Nat) : Ende :=
  vollstaendigkeitEnde jahr

/-- Löschung personenbezogener Daten nach § 17 Abs 2: sieben Jahre nach der Beendigung der vollständigen Abwicklung. `ausnahme` ist eine
    rechtliche Verpflichtung, die dem entgegensteht (Wertung). -/
def loeschungNachAbwicklung (beendet heute : Datum) (ausnahme : Wertung) : Wertung :=
  loeschpflichtFaellig beendet heute 7 ausnahme

/-- Höchstfrist nach § 18 Abs 2 („spätestens nach Ablauf von sieben Jahren“, Daten der Verantwortlichen nach § 18 Abs 1): `ja`, wenn die
    Frist überschritten und keine Ausnahme gilt. Früheres Löschen (§ 18 Abs 2 Satz 1, „sobald … nicht mehr benötigt“) wird nicht
    gerechnet. -/
def hoechstfristDaten (beendet heute : Datum) (ausnahme : Wertung) : Wertung :=
  hoechstfristUeberschritten beendet heute 7 ausnahme

/-- Aufbewahrung der Protokolldaten nach § 18 Abs 3: drei Jahre. `abweichung` ist die Eingabe „zulässigerweise früher gelöscht oder länger
    aufbewahrt“ (Satz 2). -/
def protokollAufbewahrung (gespeichert heute : Datum) (abweichung : Wertung) : Wertung :=
  aufbewahrungPflicht gespeichert heute 3 abweichung

/-- Löschung einer Veröffentlichung personenbezogener Daten nach § 18 Abs 5: drei Jahre nach der Veröffentlichung. -/
def loeschungVeroeffentlichung (veroeffentlicht heute : Datum) : Wertung :=
  loeschpflichtFaellig veroeffentlicht heute 3 .nein

/-! ## Beispiele und Gegenbeispiele -/

/-- Die Pflicht für Z 1 und Z 2 beginnt am 28. Februar 2026 und gilt ab dem Inkrafttreten (17. März 2026); für Z 3 erst am 28. August 2026. -/
example : leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 2, 27⟩ = .nein := by decide +kernel
example : leistungsmitteilungPflicht .hoheitlich ⟨2026, 3, 1⟩ = .offen := by decide +kernel
example : leistungsmitteilungPflicht .privatwirtschaft ⟨2026, 3, 17⟩ = .ja := by decide +kernel
example : leistungsmitteilungPflicht .rechnungshofRechtstraeger ⟨2026, 8, 27⟩ = .nein := by decide +kernel
example : leistungsmitteilungPflicht .rechnungshofRechtstraeger ⟨2026, 8, 28⟩ = .ja := by decide +kernel

/-- Eine Mitteilung am Dienstag, 15. September 2026, zum Ereignis am Dienstag, 1. September 2026: 14 Tage, Ende am 15. September (fest).
    Am 16. September ist sie verspätet, auch wenn die Unzumutbarkeit geltend gemacht wird. -/
example : mitteilungRechtzeitigNOe ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ .offen = .nein := by decide +kernel
example : mitteilungRechtzeitigNOe ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ .ja = .ja := by decide +kernel
example : mitteilungRechtzeitigNOe ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ .offen = .offen := by decide +kernel

/-- Die Vollständigkeitserklärung für 2026 ist bis 1. März 2027 abzugeben (ein Montag). -/
example : vollstaendigkeitNOe 2026 = Ende.am (AVG.Fristen.tagNr 2027 3 1) := by decide +kernel

/-- Löschung sieben Jahre nach der Abwicklung am 1. Juni 2026: am 31. Mai 2033 noch nicht, am 1. Juni 2033 ja (ohne Ausnahme). -/
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 5, 31⟩ .nein = .nein := by decide +kernel
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 6, 1⟩ .nein = .ja := by decide +kernel
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2033, 6, 1⟩ .ja = .nein := by decide +kernel

/-- Höchstfrist nach § 18 Abs 2: nach dem 1. Juni 2033 `ja`, am Jahrestag selbst noch nicht. -/
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2033, 6, 1⟩ .nein = .nein := by decide +kernel
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2033, 6, 2⟩ .nein = .ja := by decide +kernel

/-- Protokolldaten, die am 1. Juni 2026 entstanden: am 31. Mai 2029 noch aufzubewahren, am 1. Juni 2029 nicht mehr (ohne Abweichung). -/
example : protokollAufbewahrung ⟨2026, 6, 1⟩ ⟨2029, 5, 31⟩ .nein = .ja := by decide +kernel
example : protokollAufbewahrung ⟨2026, 6, 1⟩ ⟨2029, 6, 1⟩ .nein = .nein := by decide +kernel

/-- Veröffentlichung am 1. Juni 2026: Löschung am 1. Juni 2029 fällig. -/
example : loeschungVeroeffentlichung ⟨2026, 6, 1⟩ ⟨2029, 6, 1⟩ = .ja := by decide +kernel
example : loeschungVeroeffentlichung ⟨2026, 6, 1⟩ ⟨2029, 5, 31⟩ = .nein := by decide +kernel

end AustrianLawLean.NOeFTG.Fristen
