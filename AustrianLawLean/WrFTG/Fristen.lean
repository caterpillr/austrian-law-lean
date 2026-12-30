import AustrianLawLean.Foerdertransparenz.Fristen

/-!
# Wiener Fördertransparenzgesetz: Mitteilungs-, Vollständigkeits-, Lösch- und Veröffentlichungsfristen

Fassung: RIS, geltende Fassung am 30. Dezember 2026. Die Vorschriften des 2. bis 5. Abschnitts (§§ 4 bis 19) stehen in der
Fassung LGBl. Nr. 53/2025 vom 18. November 2025 (§ 3: „entfällt; LGBl. Nr. 53/2025 vom 18. November 2025“; § 19 Abs 1: Inkrafttreten
mit dem der Kundmachung folgenden Tag, also 19. November 2025). Dokumentnummern: § 5 `LWI40017711`, § 14 `LWI40017801`,
§ 15 `LWI40017802`, § 17 `LWI40017804`, § 19 `LWI40017794`.

Wortlaut, auf den sich die Sätze stützen:
* § 15 Abs 1: „Die Mitteilung hat unverzüglich oder wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen ab der Gewährung bzw.
  ab Aus- oder Rückzahlung der Förderung elektronisch an den Bundesminister für Finanzen […] zu erfolgen.“
* § 14 Abs 3 und § 15 Abs 4: „bis spätestens 1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“
  die Vollständigkeit bestätigen.
* § 17 Abs 8: „[…] sind […] spätestens 10 Jahre nach der Beendigung der vollständigen Abwicklung der Förderung zu löschen“, sofern
  keine rechtliche Verpflichtung dem entgegensteht und eine selektive frühere Löschung gemäß Abs 4 Z 4 nicht stattfindet.
* § 5 Abs 3: Veröffentlichung „für eine Dauer von maximal zehn Jahren“.
* § 19 Abs 2: „§ 4 ist ausschließlich auf nach Inkrafttreten dieses Gesetzes beschlossene Förderprogramme anzuwenden.“

## Geltungsbeginn

Die Fassung gilt ab dem 19. November 2025. Für Ereignisse davor antwortet `mitteilungPflicht` und `mitteilungRechtzeitigWien` mit `offen`
(siehe Annahmen): Das RIS kennt für § 15 keine frühere Fassung. Die Löschfristen des § 17 Abs 8 und die Höchstdauer des § 5 Abs 3 hängen am
Ende der Abwicklung bzw. an der Veröffentlichung, nicht am Inkrafttreten.

## Annahmen

* Inkrafttreten am 19. November 2025 (§ 19 Abs 1 mit dem LGBl.-Datum der Fassung). Für Ereignisse vor diesem Tag antwortet das Modell
  `offen`: Das RIS kennt für § 15 keine frühere Fassung, ob ein früheres Gesetz eine Pflicht hatte, ist nicht geprüft.
* Ein Fristende auf einem freien Tag ist offen zwischen dem rechnerischen und dem nächsten Werktag (siehe
  `AustrianLawLean.Foerdertransparenz.Fristen`).
* Löschung und Höchstdauer nach Jahren als Jahrestag. Der Beginn der Zehn-Jahres-Frist des § 5 Abs 3 ist der Tag der Veröffentlichung.

## Nicht modelliert

* § 2 (Begriffe), § 6 (Auswertungen ohne Personenbezug), § 7 bis § 13 (Förderungsarten, Leistungsempfänger, leistungsdefinierende und
  leistende Stellen, Rechtsträger): Begriffe und Zuständigkeiten, keine Frist.
* § 4 Abs 1 bis 3 und 4 (Förderrichtlinien, Mindestinhalte, Veröffentlichung): der Inhalt der Richtlinie ist keine Rechnung; nur der
  Stichtag des Abs 2 ist modelliert (`richtlinienPflicht`).
* § 5 Abs 1, 2, 4 und 5 (Förderbericht, Inhalte, Ausnahmen für personenbezogene Veröffentlichung, Rückzahlungen): der Bericht ist
  jährlich ohne Termin im Wortlaut; die Ausnahmen in Abs 4 sind Tatfragen.
* § 14 Abs 1 und 2 (Leistungsangebote), § 15 Abs 2 und 3 (Datensätze; Richtigstellung „bis zum Ablauf des Monats“, eine Monatsfrist,
  nicht gerechnet), § 16 (Abfrage vor Gewährung, keine Frist), § 17 Abs 1 bis 7 und 9 (Verarbeitung, Schutzmaßnahmen, Zwecke).
* § 19 Abs 3 (Förderbericht für das Kalenderjahr 2022 „spätestens im Jahr 2023“): eine einmalige Frist, die vor dem Stand dieses Textes
  abgelaufen ist; ohne Wirkung für heute.
* § 18 (Verweise auf Bundesrecht in der dort genannten Fassung): nur als Grundlage, nicht geprüft.

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.WrFTG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Foerdertransparenz.Fristen

/-- Inkrafttreten der Fassung vom 18. November 2025 (§ 19 Abs 1: der folgende Tag der Kundmachung). -/
def inKrafttreten : Datum := ⟨2025, 11, 19⟩

/-- Besteht für eine Förderung, die am Tag `ereignis` gewährt oder ausgezahlt wurde, die Pflicht zur Leistungsmitteilung nach § 15?
    `offen` vor dem Inkrafttreten (keine frühere Fassung von § 15 im RIS; siehe Kopf), sonst `ja`. Die Tatfrage, ob die Förderung in den
    Geltungsbereich des § 7 fällt, ist nicht hier. -/
def mitteilungPflicht (ereignis : Datum) : Wertung :=
  if ereignis.toTag < inKrafttreten.toTag then .offen else .ja

/-- Rechtzeitigkeit der Leistungsmitteilung nach § 15 Abs 1 (14 Tage; unverzüglich ist das Maß). Vor dem Inkrafttreten `offen`. -/
def mitteilungRechtzeitigWien (ereignis meldung : Datum) (unverzueglich : Wertung) : Wertung :=
  if ereignis.toTag < inKrafttreten.toTag then .offen
  else mitteilungRechtzeitig ereignis meldung unverzueglich

/-- Vollständigkeitserklärung für das Kalenderjahr `jahr`: § 15 Abs 4 (Mitteilungen) und § 14 Abs 3 (Leistungsangebote), beide bis 1. März
    des Folgejahres. -/
def vollstaendigkeitWien (jahr : Nat) : Ende :=
  vollstaendigkeitEnde jahr

/-- Höchstfrist „spätestens 10 Jahre nach der Beendigung der vollständigen Abwicklung“ (§ 17 Abs 8): `ja`, wenn die Frist überschritten ist
    und keine Ausnahme gilt; `nein`, solange sie nicht überschritten ist. `ausnahme` fasst zusammen: eine rechtliche Verpflichtung, die dem
    entgegensteht, oder eine selektive frühere Löschung nach Abs 4 Z 4, die schon erfolgt ist. -/
def hoechstfristDaten (beendet heute : Datum) (ausnahme : Wertung) : Wertung :=
  hoechstfristUeberschritten beendet heute 10 ausnahme

/-- Die Höchstdauer der Veröffentlichung „für eine Dauer von maximal zehn Jahren“ (§ 5 Abs 3): `ja`, solange sie nicht überschritten ist. -/
def veroeffentlichungHoechstdauer (veroeffentlicht heute : Datum) : Wertung :=
  hoechstdauerEingehalten veroeffentlicht heute 10

/-- Gilt § 4 (Förderrichtlinien) für ein Förderprogramm, das am Tag `beschlossen` beschlossen wurde (§ 19 Abs 2)? `ja` am oder nach dem
    Inkrafttreten, `nein` davor. Annahme: „nach Inkrafttreten“ schließt den Tag des Inkrafttretens ein. -/
def richtlinienPflicht (beschlossen : Datum) : Wertung :=
  if beschlossen.toTag < inKrafttreten.toTag then .nein else .ja

/-! ## Beispiele und Gegenbeispiele -/

/-- Vor dem 19. November 2025 ist die Pflicht `offen`, ab dem 19. November `ja`. -/
example : mitteilungPflicht ⟨2025, 11, 18⟩ = .offen := by decide +kernel
example : mitteilungPflicht ⟨2025, 11, 19⟩ = .ja := by decide +kernel

/-- Gewährung am Dienstag, 1. September 2026: am 16. September verspätet, am 15. September rechtzeitig, wenn unverzüglich. -/
example : mitteilungRechtzeitigWien ⟨2026, 9, 1⟩ ⟨2026, 9, 16⟩ .offen = .nein := by decide +kernel
example : mitteilungRechtzeitigWien ⟨2026, 9, 1⟩ ⟨2026, 9, 15⟩ .ja = .ja := by decide +kernel
example : mitteilungRechtzeitigWien ⟨2025, 11, 18⟩ ⟨2025, 11, 25⟩ .ja = .offen := by decide +kernel

/-- Die Vollständigkeitserklärung für 2026 ist bis 1. März 2027 (ein Montag) abzugeben. -/
example : vollstaendigkeitWien 2026 = Ende.am (AVG.Fristen.tagNr 2027 3 1) := by decide +kernel

/-- Löschung spätestens zehn Jahre nach dem 1. Juni 2026: am 1. Juni 2036 noch nicht überschritten, am 2. Juni 2036 überschritten (ohne Ausnahme). -/
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2036, 6, 1⟩ .nein = .nein := by decide +kernel
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2036, 6, 2⟩ .nein = .ja := by decide +kernel
example : hoechstfristDaten ⟨2026, 6, 1⟩ ⟨2036, 6, 2⟩ .ja = .nein := by decide +kernel

/-- Die Veröffentlichung am 1. Juni 2026 darf höchstens bis 1. Juni 2036 dauern. -/
example : veroeffentlichungHoechstdauer ⟨2026, 6, 1⟩ ⟨2036, 6, 1⟩ = .ja := by decide +kernel
example : veroeffentlichungHoechstdauer ⟨2026, 6, 1⟩ ⟨2036, 6, 2⟩ = .nein := by decide +kernel

/-- Ein Förderprogramm, das am 18. November 2025 beschlossen wurde, fällt nicht unter § 4; eines vom 19. November 2025 an schon. -/
example : richtlinienPflicht ⟨2025, 11, 18⟩ = .nein := by decide +kernel
example : richtlinienPflicht ⟨2025, 11, 19⟩ = .ja := by decide +kernel

end AustrianLawLean.WrFTG.Fristen
