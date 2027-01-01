import AustrianLawLean.Foerdertransparenz.Fristen

/-!
# Steiermärkisches Förderungstransparenzgesetz – StFTG 2025: Leistungsmitteilung, Vollständigkeit, Förderungsbericht und Löschung

Fassung: Gesetzesnummer 20001891, RIS, geltende Fassung am 1. Jänner 2027; § 2 (`LST40034576`), § 3 (`LST40034577`), § 10 (`LST40034584`), § 12 (`LST40034586`), § 13 (`LST40034587`), § 15 (`LST40034589`), § 17 (`LST40034591`). Der Text wurde am 1. Januar 2027 vollständig gelesen; Vorfassungen nicht (§ 16a nennt eine Fassung LGBl. Nr. 68/2025). Die Fristenbausteine (Ende, Jahrestag, Verschiebung nach § 33 Abs 2 AVG, Vollständigkeit am 1. März) stehen im gemeinsamen Modul `Foerdertransparenz.Fristen`.

Wortlaut, auf den sich die Sätze stützen:
* § 12 Abs 1: „unverzüglich, oder wenn dies unzumutbar ist, spätestens innerhalb von 14 Tagen ab der Gewährung bzw. ab Aus- oder Rückzahlung der Förderung“.
* § 12 Abs 4 (und § 10 Abs 3): „bis spätestens 1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“.
* § 13 Abs 3: „für eine Dauer von maximal zehn Jahren“.
* § 13 Abs 4 Z 1 bis 5: Förderungen, die nur als Summe je Programm im Bericht stehen (Gesundheitsdaten, Fortkommen, geringes Einkommen, Geheimhaltung,
  Zahlung nicht an den Begünstigten).
* § 15 Abs 8: „zehn Jahre nach der Beendigung der vollständigen Abwicklung der Förderung zu löschen“.
* § 17 Abs 1: „Dieses Gesetz tritt mit 28. August 2025 in Kraft.“
* § 17 Abs 2: Pflichten für Leistungen nach § 2 Abs 1 Z 1 und 2 „jedenfalls ab 28. Februar 2026“, für Z 3 „jedenfalls ab 28. August 2026“.

## Geltungsbeginn

In Kraft seit 28. August 2025 (§ 17 Abs 1). Die Pflichten gelten nach § 17 Abs 2 „jedenfalls“ von 28. Februar 2026 bzw. 28. August 2026 an,
das heißt spätestens von da an. Was zwischen dem Inkrafttreten und diesen Tagen gilt, sagt der Text nicht.

## Annahmen

* **Ereignistag nicht mitgezählt** (wie im gemeinsamen Modul): die 14-Tage-Frist endet am Tag `ereignis + 14`.
* **Verschiebung offen** (gemeinsames Modul): Das Gesetz sagt nicht, ob ein Fristende auf einen freien Tag rückt. Fällt das Ende auf einen
  Samstag, Sonntag oder Feiertag, ist es zwischen beiden Tagen `offen`.
* **Gewährung oder Auszahlung (Lesart).** Die Meldung knüpft an die Gewährung „bzw. ab Aus- oder Rückzahlung“. Das Modell rechnet mit einem
  Ereignistag; fallen beide auseinander, ist das Ergebnis nur gesichert, wenn beide Tage dasselbe geben.
* **Unverzüglichkeit.** `unverzueglich = nein` (zumutbar, aber nicht erfolgt) ist nicht darstellbar: das gemeinsame Modul gibt dann `offen`;
  die Unzumutbarkeit ist eine eigene Eingabe.
* **Zeit zwischen Inkrafttreten und „jedenfalls“-Datum (Lesart).** Das Modell antwortet dort `offen`, weil „jedenfalls ab“ einen spätesten
  Zeitpunkt nennt, nicht den frühesten.
* **Vollständigkeit ab 2025 (Lesart).** Der Text nennt kein erstes Kalenderjahr. Für 2025 (das erste Jahr, in dem das Gesetz gilt)
  ist die Pflicht `offen`, für frühere Jahre gibt es keine Erklärung, ab 2026 ist sie verlangt.
* **Löschung nach Jahren:** wie im gemeinsamen Modul; Am Jahrestag selbst ist die Pflicht `offen`, an freien Tagen bis zum nächsten Werktag.

## Rechtsprechung

Suche im RIS nach ‚Steiermärkisches Förderungstransparenzgesetz – StFTG‘ (Vwgh, Lvwg, Vfgh) ohne Treffer. Zu diesem Gesetz gibt es bei Stand
1. Januar 2027 keine Entscheidung im Modell.

## Befunde

* Die Leistungsmitteilung ist in der Steiermark spätestens ab 28. Februar 2026 (Z 1 und 2) bzw. ab 28. August 2026 (Z 3) zu erfüllen
  (`jedenfalls ab`). Zwischen Inkrafttreten und diesem Tag stellt das Modell „offen“ fest, nicht „nein“.
* Der Förderungsbericht nennt Empfänger nur, wenn keine der fünf Ausnahmen des § 13 Abs 4 zutrifft und keine Entschädigung vorliegt; sonst gibt er nur die Summe je Programm an bzw. gar nichts (Entschädigung).

## Spannungen

Keine belegten Spannungen.

## Nicht modelliert

* § 2 Abs 2 (Gesellschafterzuschüsse, Krankenanstaltenfinanzierung, Zahlungen nach dem Finanz-Verfassungsgesetz): Ausnahmen vom Geltungsbereich,
  nur als Eingabe genannt, wo sie eine Mitteilung ausschließen würden (in `ausgenommen` zusammengefasst).
* § 3 (Förderungsarten, Zuordnung in der Reihenfolge der Aufzählung, öffentliche Mittel): Begriffe; die Zuordnung ist Eingabe.
* § 4 bis § 9 (Begriffe, leistungsdefinierende und leistende Stellen, Abfrageberechtigte, vom Land verschiedene Rechtsträger): Zuständigkeit.
* § 10 Abs 1 und 2 (Abfrage und Erfassung der Leistungsangebote): Pflicht ohne Frist außer „ehestmöglich“.
* § 11 und § 15 Abs 1 bis 7 (Datenabfrage, Datenkategorien, besondere Kategorien, Sicherheit, Übermittlung an Dritte): keine Frist.
* § 12 Abs 3 (Richtigstellung „bis zum Ablauf des Monats“ an das Finanzministerium): nicht modelliert; welcher Monat gemeint ist, ist offen.
* § 12 Abs 2 (Übermittlung nach § 25 TDBG 2012 sinngemäß): Verfahren, keine Frist im Modell.
* § 13 Abs 1 und 2 (Förderungsbericht jährlich, Kalenderjahr): Jahresbericht ohne Fristtag im Text.
* § 14 (Förderungscontrolling): Berechtigung ohne Frist.
* § 16 (Verweise auf das TDBG 2012 in der Fassung BGBl. I Nr. 169/2023) und § 16a (Personenbezeichnungen): keine Frist.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 2, 3, 10, 12, 13, 15, 17 StmkFTG | `zeitlichePflicht`, `mitteilungRechtzeitigStmk`, `vollstaendigkeitStmk`, `namensnennungImBericht`

namespace AustrianLawLean.StmkFTG.Fristen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende)
open AustrianLawLean.Foerdertransparenz.Fristen

/-- Die Arten des § 2 Abs 1 (Geltungsbereich des Gesetzes). -/
inductive Geltungsbereich where
  /-- § 2 Abs 1 Z 1: Förderungen im Rahmen der Privatwirtschaftsverwaltung des Landes. -/
  | privatwirtschaft
  /-- § 2 Abs 1 Z 2: Förderungen im Rahmen der landesgesetzlich bestimmten Hoheitsverwaltung. -/
  | hoheitlich
  /-- § 2 Abs 1 Z 3: Förderungen im Auftrag des Landes, abgewickelt von Rechtsträgern unter der Kontrolle des Rechnungshofes. -/
  | rechnungshofRechtstraeger
  deriving DecidableEq, Repr

/-- Inkrafttreten (§ 17 Abs 1).

@key 20001891/p17/abs1 -/
def inKrafttreten : Datum := ⟨2025, 8, 28⟩

/-- Spätester Beginn der Pflichten nach § 17 Abs 2 („jedenfalls ab“). -/
def spaetestensAb : Geltungsbereich → Datum
  | .privatwirtschaft => ⟨2026, 2, 28⟩
  | .hoheitlich => ⟨2026, 2, 28⟩
  | .rechnungshofRechtstraeger => ⟨2026, 8, 28⟩

/-- Zeitlicher Teil der Pflicht: `nein` vor dem Inkrafttreten (Tage vor 2000 eingeschlossen, das Gesetz ist 2025 neu eingeführt), `offen` bis zum spätestens genannten Tag (Annahme oben), sonst `ja`.

@key 20001891/p17@LST40034591/abs2 -/
def zeitlichePflicht (g : Geltungsbereich) (t : Datum) : Wertung :=
  if t.jahr < 2000 then .nein
  else if t.toTag < inKrafttreten.toTag then .nein
  else if t.toTag < (spaetestensAb g).toTag then .offen
  else .ja

/-- Pflicht zur Leistungsmitteilung nach § 12 Abs 1: der zeitliche Teil und keine Ausnahme `ausgenommen` (Entschädigung nach § 3 Abs 1 Z 6
    oder Übermittlung nach § 23 Abs 1 Z 3 TDBG 2012, § 12 Abs 1; ebenso die vom Gesetz nicht erfassten Zahlungen des § 2 Abs 2:
    Gesellschafterzuschüsse, Krankenanstaltenfinanzierung, Zahlungen nach dem Finanz-Verfassungsgesetz 1948).

@key 20001891/p12@LST40034586/abs1/satz1 -/
def leistungsmitteilungPflicht (g : Geltungsbereich) (t : Datum) (ausgenommen : Wertung) : Wertung :=
  Wertung.und (zeitlichePflicht g t) (Wertung.nicht ausgenommen)

/-- Rechtzeitigkeit der Leistungsmitteilung nach § 12 Abs 1: `none`, wenn keine Pflicht besteht; `offen`, wenn die Pflicht offen ist;
    sonst die Rechtzeitigkeit des gemeinsamen Moduls (14 Tage ab dem Ereignis, Verschiebung offen).

@key 20001891/p12@LST40034586/abs1/satz2 -/
def mitteilungRechtzeitigStmk (g : Geltungsbereich) (ereignis meldung : Datum) (ausgenommen unverzueglich : Wertung) : Option Wertung :=
  match leistungsmitteilungPflicht g ereignis ausgenommen with
  | .nein => none
  | .offen => some .offen
  | .ja => some (mitteilungRechtzeitig ereignis meldung unverzueglich)

/-- Vollständigkeitserklärung für das Kalenderjahr `jahr` (§ 12 Abs 4 für die Mitteilungen, § 10 Abs 3 für die Leistungsangebote): „bis spätestens
    1. März eines jeden Kalenderjahres für das jeweils vorangegangene Kalenderjahr“. Für Jahre vor 2025 `none` (Annahme oben). Für 2025 ist die
    Pflicht `offen`: ob Leistungen nach § 2 Abs 1 Z 3 darunter fallen, die erst ab 28. August 2026 gelten, ist nicht geregelt.

@key 20001891/p12@LST40034586/abs4
@key 20001891/p10@LST40034584/abs3 -/
def vollstaendigkeitStmk (jahr : Nat) : Option (Wertung × Ende) :=
  if jahr < 2025 then none
  else if jahr = 2025 then some (.offen, vollstaendigkeitEnde jahr)
  else some (.ja, vollstaendigkeitEnde jahr)

/-- Höchstdauer der Veröffentlichung im Förderungsbericht: „für eine Dauer von maximal zehn Jahren“ (§ 13 Abs 3).

@key 20001891/p13@LST40034587/abs3 -/
def berichtDauerEingehalten (veroeffentlicht heute : Datum) : Wertung :=
  if veroeffentlicht.lt inKrafttreten then .offen else hoechstdauerEingehalten veroeffentlicht heute 10

/-- Eine der fünf Ausnahmen des § 13 Abs 4 (Z 1 bis Z 5) liegt vor: Daten nach Art 9 und 10 DSGVO (etwa Gesundheitsdaten), Fortkommen, geringes Einkommen oder Integrität, Geheimhaltung,
    Zahlung nicht an den Begünstigten. Jede Eingabe ist eine Wertung; `ja` bei einer von ihnen. -/
def berichtsausnahme (z1 z2 z3 z4 z5 : Wertung) : Wertung :=
  Wertung.oder z1 (Wertung.oder z2 (Wertung.oder z3 (Wertung.oder z4 z5)))

/-- Werden Empfänger namentlich im Förderungsbericht genannt (§ 13 Abs 2 Z 1 bis 3)? `nein` für Entschädigungen, die nicht in den Bericht gehören
    (§ 13 Abs 1); `nein`, wenn eine Ausnahme des § 13 Abs 4 vorliegt; dann steht nur die Summe je Programm. Vorausgesetzt ist, dass das Gesetz nach § 2 gilt (nicht bei Zahlungen des § 2 Abs 2). Für Berichtsjahre vor 2026 `offen`: 2025 trat das Gesetz erst am 28. August in Kraft,
    davor galt es nicht (Lesart wie bei der Vollständigkeit).

@key 20001891/p13@LST40034587/abs4
@key 20001891/p13@LST40034587/abs2 -/
def namensnennungImBericht (berichtsjahr : Nat) (entschaedigung ausnahme : Wertung) : Wertung :=
  if berichtsjahr < 2026 then .offen else Wertung.und (Wertung.nicht entschaedigung) (Wertung.nicht ausnahme)

/-- Löschung personenbezogener Daten nach § 15 Abs 8: zehn Jahre nach der Beendigung der vollständigen Abwicklung; `ausnahme` ist eine rechtliche
    Verpflichtung oder ein anhängiges Verfahren (Eingabe). Für eine vor dem Inkrafttreten abgeschlossene Förderung `offen` (§ 15 Abs 8
    betrifft Daten, die nach diesem Gesetz verarbeitet werden; Lesart).

@key 20001891/p15@LST40034589/abs8 -/
def loeschungNachAbwicklung (beendet heute : Datum) (ausnahme : Wertung) : Wertung :=
  if beendet.lt inKrafttreten then .offen else loeschpflichtFaellig beendet heute 10 ausnahme

/-! ## Beispiele und Gegenbeispiele -/

/-- Vor dem Inkrafttreten (28. August 2025) nichts; danach bis zum 27. Februar 2026 offen, vom 28. Februar 2026 an verpflichtend. -/
example : zeitlichePflicht .privatwirtschaft ⟨2025, 8, 27⟩ = .nein := by decide +kernel
example : zeitlichePflicht .privatwirtschaft ⟨2025, 8, 28⟩ = .offen := by decide +kernel
example : zeitlichePflicht .hoheitlich ⟨2026, 2, 27⟩ = .offen := by decide +kernel
example : zeitlichePflicht .hoheitlich ⟨2026, 2, 28⟩ = .ja := by decide +kernel

/-- Für Z 3 gilt die spätere Frist: am 27. August 2026 noch offen, am 28. August 2026 verpflichtend. -/
example : zeitlichePflicht .rechnungshofRechtstraeger ⟨2026, 8, 27⟩ = .offen := by decide +kernel
example : zeitlichePflicht .rechnungshofRechtstraeger ⟨2026, 8, 28⟩ = .ja := by decide +kernel

/-- Eine Mitteilung am 16. März 2026 (Montag) zu einer Gewährung am 2. März 2026 ist rechtzeitig, am 17. März verspätet; eine Entschädigung nicht
    meldepflichtig. -/
example : mitteilungRechtzeitigStmk .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ .nein .ja = some .ja := by decide +kernel
example : mitteilungRechtzeitigStmk .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .nein .ja = some .nein := by decide +kernel
example : mitteilungRechtzeitigStmk .hoheitlich ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ .ja .ja = none := by decide +kernel
example : mitteilungRechtzeitigStmk .privatwirtschaft ⟨2025, 9, 1⟩ ⟨2025, 9, 15⟩ .nein .ja = some .offen := by decide +kernel

/-- Die Erklärung für 2025 ist am 1. März 2026 fällig, einem Sonntag: das Ende liegt zwischen diesem Tag und dem 2. März 2026. Für 2024 gibt es
    keine Erklärung nach diesem Gesetz. -/
example : vollstaendigkeitStmk 2025 = some (.offen, Ende.offen (AVG.Fristen.tagNr 2026 3 1) (AVG.Fristen.tagNr 2026 3 2)) := by decide +kernel
example : vollstaendigkeitStmk 2024 = none := by decide +kernel

/-- Der Förderungsbericht darf zehn Jahre veröffentlicht bleiben: bis 31. Mai 2036 ja, am 4. Juni 2036 nein. -/
example : berichtDauerEingehalten ⟨2026, 6, 1⟩ ⟨2036, 5, 31⟩ = .ja := by decide +kernel
example : berichtDauerEingehalten ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ = .nein := by decide +kernel

/-- Eine Ausnahme nach § 13 Abs 4 nimmt die Namen aus dem Bericht; eine unklare Ausnahme lässt die Frage offen. -/
example : namensnennungImBericht 2026 .nein (berichtsausnahme .nein .nein .nein .nein .nein) = .ja := by decide +kernel
example : namensnennungImBericht 2026 .nein (berichtsausnahme .nein .nein .ja .nein .nein) = .nein := by decide +kernel
example : namensnennungImBericht 2026 .nein (berichtsausnahme .nein .nein .nein .nein .offen) = .offen := by decide +kernel
example : namensnennungImBericht 2026 .ja (berichtsausnahme .nein .nein .nein .nein .nein) = .nein := by decide +kernel

/-- Zehn Jahre nach dem 1. Juni 2026 ist der 1. Juni 2036 (Sonntag): am Tag selbst offen, nach Pfingstmontag, am 4. Juni, fällig. -/
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2036, 5, 31⟩ .nein = .nein := by decide +kernel
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2036, 6, 1⟩ .nein = .offen := by decide +kernel
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ .nein = .ja := by decide +kernel
example : loeschungNachAbwicklung ⟨2026, 6, 1⟩ ⟨2036, 6, 4⟩ .ja = .nein := by decide +kernel
example : loeschungNachAbwicklung ⟨2016, 6, 1⟩ ⟨2026, 6, 2⟩ .nein = .offen := by decide +kernel
example : berichtDauerEingehalten ⟨2024, 6, 1⟩ ⟨2025, 6, 1⟩ = .offen := by decide +kernel
example : namensnennungImBericht 2025 .nein (berichtsausnahme .nein .nein .nein .nein .nein) = .offen := by decide +kernel

/-- Die spätere „jedenfalls“-Frist gilt nur für Z 3; auch in der Privatwirtschaft wird die Pflicht ab dem 28. Februar 2026 sicher. -/
example : zeitlichePflicht .privatwirtschaft ⟨2026, 2, 27⟩ = .offen := by decide +kernel
example : zeitlichePflicht .privatwirtschaft ⟨2026, 2, 28⟩ = .ja := by decide +kernel
example : zeitlichePflicht .privatwirtschaft ⟨1999, 12, 31⟩ = .nein := by decide +kernel
example : vollstaendigkeitStmk 2026 = some (.ja, Ende.am (AVG.Fristen.tagNr 2027 3 1)) := by decide +kernel
example : berichtsausnahme .nein .ja .nein .nein .nein = .ja := by decide +kernel
example : berichtsausnahme .nein .nein .nein .ja .nein = .ja := by decide +kernel

/-! ## Zuordnung der übrigen Stellen

@nicht-modelliert 20001891/p10/abs1: Pflicht zur Abfrage der Leistungsangebote vor Erlassung eines Programms; keine Tagesfrist.
@nicht-modelliert 20001891/p10/abs2: Erfassung der Leistungsangebote „ehestmöglich“; keine Tagesfrist.
@nicht-modelliert 20001891/p13/abs1: jährlicher Förderungsbericht; kein Fristtag im Text.
@nicht-modelliert 20001891/p12/abs2: Verweis auf § 25 und §§ 28 bis 29 TDBG 2012 für die Mitteilungen; Verfahren, keine Frist.
@nicht-modelliert 20001891/p12/abs3: Richtigstellung „bis zum Ablauf des Monats“; welcher Monat gemeint ist, ist offen, nicht gerechnet.
@nicht-modelliert 20001891/p15/abs1: Datenkategorien der Abwicklung; keine Frist.
@nicht-modelliert 20001891/p15/abs2: Besondere Kategorien personenbezogener Daten; keine Frist.
@nicht-modelliert 20001891/p15/abs3: Strafbare Handlungen als Daten; keine Frist.
@nicht-modelliert 20001891/p15/abs4: Schutzmaßnahmen; keine Frist.
@nicht-modelliert 20001891/p15/abs5: Übermittlungen an das Finanzministerium für die Transparenzportalabfrage; keine Frist.
@nicht-modelliert 20001891/p15/abs6: Zwecke der Verarbeitung; keine Frist.
@nicht-modelliert 20001891/p15/abs7: Übermittlung an kofinanzierende Stellen; keine Frist.
@nicht-modelliert 20001891/p15/abs9: Verantwortlicher nach Art 4 Z 7 DSGVO; Zuständigkeit.
-/

end AustrianLawLean.StmkFTG.Fristen
